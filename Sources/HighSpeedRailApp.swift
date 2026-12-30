import SwiftUI
import WebKit

@main
struct HighSpeedRailApp: App {
    var body: some Scene {
        WindowGroup {
            RailwayWebView()
                .ignoresSafeArea()
                .preferredColorScheme(.light)
        }
    }
}

struct RailwayWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.allowsInlineMediaPlayback = true
        configuration.mediaTypesRequiringUserActionForPlayback = []

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.isOpaque = false
        webView.backgroundColor = .white
        webView.scrollView.backgroundColor = .white
        webView.allowsBackForwardNavigationGestures = true

        if let url = URL(string: "https://gaotie-njly.pages.dev/") {
            webView.load(URLRequest(url: url, cachePolicy: .useProtocolCachePolicy, timeoutInterval: 30))
        }
        return webView
    }

    func updateUIView(_ uiView: WKWebView, context: Context) {}
}
