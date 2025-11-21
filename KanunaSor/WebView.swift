//
//  WebView.swift
//  KanunaSor
//
//  Created for KanunaSor
//

import SwiftUI
import WebKit

class WebViewStore: ObservableObject {
    @Published var webView: WKWebView
    @Published var canGoBack = false
    @Published var canGoForward = false
    @Published var isLoading = false
    @Published var isOffline = false
    
    private let networkMonitor = NetworkMonitor()
    
    init() {
        let configuration = WKWebViewConfiguration()
        
        // Dosya seçme ve kaydetme için ayarlar
        configuration.preferences.javaScriptEnabled = true
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []
        
        // User content controller - dosya upload için
        let userContentController = WKUserContentController()
        configuration.userContentController = userContentController
        
        self.webView = WKWebView(frame: .zero, configuration: configuration)
        
        // Network monitoring
        networkMonitor.startMonitoring { [weak self] isConnected in
            DispatchQueue.main.async {
                self?.isOffline = !isConnected
                NotificationCenter.default.post(
                    name: NSNotification.Name("NetworkStatusChanged"),
                    object: nil,
                    userInfo: ["isConnected": isConnected]
                )
            }
        }
    }
    
    func loadURL(_ urlString: String) {
        guard let url = URL(string: urlString) else { return }
        let request = URLRequest(url: url)
        webView.load(request)
    }
    
    func reload() {
        webView.reload()
    }
    
    func goBack() {
        if webView.canGoBack {
            webView.goBack()
        }
    }
    
    func goForward() {
        if webView.canGoForward {
            webView.goForward()
        }
    }
}

struct WebView: UIViewRepresentable {
    let webView: WKWebView
    
    func makeUIView(context: Context) -> WKWebView {
        webView.navigationDelegate = context.coordinator
        webView.uiDelegate = context.coordinator
        
        // Geri butonu için gesture recognizer
        let swipeGesture = UISwipeGestureRecognizer(target: context.coordinator, action: #selector(Coordinator.handleSwipe(_:)))
        swipeGesture.direction = .right
        webView.addGestureRecognizer(swipeGesture)
        
        return webView
    }
    
    func updateUIView(_ uiView: WKWebView, context: Context) {
        // Update if needed
    }
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, WKNavigationDelegate, WKUIDelegate {
        var parent: WebView
        
        init(_ parent: WebView) {
            self.parent = parent
        }
        
        // Navigation delegate methods
        func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
            // Loading started
        }
        
        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            // Loading finished
        }
        
        func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
            // Loading failed
            print("Navigation error: \(error.localizedDescription)")
        }
        
        // File upload için
        func webView(_ webView: WKWebView, runOpenPanelWith parameters: WKOpenPanelParameters, initiatedByFrame frame: WKFrameInfo, completionHandler: @escaping ([URL]?) -> Void) {
            let documentPicker = UIDocumentPickerViewController(forOpeningContentTypes: [.image, .movie, .audio, .data, .text, .pdf, .zip], asCopy: true)
            documentPicker.delegate = self
            documentPicker.allowsMultipleSelection = parameters.allowsMultipleSelection
            
            // View controller'ı bul ve present et
            if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
               let rootViewController = windowScene.windows.first?.rootViewController {
                rootViewController.present(documentPicker, animated: true)
            }
            
            // Completion handler'ı sakla
            self.fileUploadCompletion = completionHandler
        }
        
        // File download için
        func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction, decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
            // Download işlemleri için
            if navigationAction.navigationType == .linkActivated,
               let url = navigationAction.request.url,
               url.scheme == "http" || url.scheme == "https" {
                // PDF, ZIP gibi dosyaları indir
                let fileExtension = url.pathExtension.lowercased()
                if ["pdf", "zip", "doc", "docx", "xls", "xlsx", "ppt", "pptx"].contains(fileExtension) {
                    downloadFile(from: url)
                    decisionHandler(.cancel)
                    return
                }
            }
            decisionHandler(.allow)
        }
        
        private var fileUploadCompletion: (([URL]?) -> Void)?
        
        @objc func handleSwipe(_ gesture: UISwipeGestureRecognizer) {
            if gesture.direction == .right && webView.canGoBack {
                webView.goBack()
            }
        }
        
        private func downloadFile(from url: URL) {
            let task = URLSession.shared.downloadTask(with: url) { localURL, response, error in
                guard let localURL = localURL else { return }
                
                let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask)[0]
                let destinationURL = documentsPath.appendingPathComponent(url.lastPathComponent)
                
                do {
                    try FileManager.default.removeItem(at: destinationURL)
                } catch {}
                
                do {
                    try FileManager.default.moveItem(at: localURL, to: destinationURL)
                    DispatchQueue.main.async {
                        // Dosya kaydedildi bildirimi
                        let alert = UIAlertController(title: "Dosya İndirildi", message: "Dosya başarıyla kaydedildi.", preferredStyle: .alert)
                        alert.addAction(UIAlertAction(title: "Tamam", style: .default))
                        if let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                           let rootViewController = windowScene.windows.first?.rootViewController {
                            rootViewController.present(alert, animated: true)
                        }
                    }
                } catch {
                    print("Error saving file: \(error)")
                }
            }
            task.resume()
        }
    }
}

// UIDocumentPickerViewControllerDelegate extension
extension WebView.Coordinator: UIDocumentPickerDelegate {
    func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
        fileUploadCompletion?(urls)
        fileUploadCompletion = nil
    }
    
    func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
        fileUploadCompletion?(nil)
        fileUploadCompletion = nil
    }
}

// Network monitoring
import Network

class NetworkMonitor {
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitor")
    private var isConnected = true
    
    func startMonitoring(completion: @escaping (Bool) -> Void) {
        monitor.pathUpdateHandler = { [weak self] path in
            let connected = path.status == .satisfied
            if self?.isConnected != connected {
                self?.isConnected = connected
                completion(connected)
            }
        }
        monitor.start(queue: queue)
    }
    
    func stopMonitoring() {
        monitor.cancel()
    }
}

