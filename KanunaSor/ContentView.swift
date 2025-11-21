//
//  ContentView.swift
//  KanunaSor
//
//  Created for KanunaSor
//

import SwiftUI

struct ContentView: View {
    @StateObject private var webViewStore = WebViewStore()
    @State private var showOfflineAlert = false
    
    var body: some View {
        ZStack {
            WebView(webView: webViewStore.webView)
                .edgesIgnoringSafeArea(.all)
            
            // Offline durumu
            if webViewStore.isOffline {
                VStack {
                    Image(systemName: "wifi.slash")
                        .font(.system(size: 50))
                        .foregroundColor(.gray)
                    Text("İnternet bağlantısı yok")
                        .font(.headline)
                        .padding(.top)
                    Text("Lütfen internet bağlantınızı kontrol edin")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.top, 4)
                    Button("Yeniden Dene") {
                        webViewStore.reload()
                    }
                    .padding(.top, 20)
                    .buttonStyle(.borderedProminent)
                }
                .padding()
                .background(Color(.systemBackground))
            }
        }
        .onAppear {
            webViewStore.loadURL("https://kanunasor.com")
            setupNetworkMonitoring()
            setupDeepLinking()
        }
    }
    
    private func setupNetworkMonitoring() {
        // Network durumu izleme
        NotificationCenter.default.addObserver(
            forName: NSNotification.Name("NetworkStatusChanged"),
            object: nil,
            queue: .main
        ) { notification in
            if let isConnected = notification.userInfo?["isConnected"] as? Bool {
                webViewStore.isOffline = !isConnected
            }
        }
    }
    
    private func setupDeepLinking() {
        NotificationCenter.default.addObserver(
            forName: NSNotification.Name("DeepLink"),
            object: nil,
            queue: .main
        ) { notification in
            if let url = notification.userInfo?["url"] as? URL {
                webViewStore.loadURL(url.absoluteString)
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}

