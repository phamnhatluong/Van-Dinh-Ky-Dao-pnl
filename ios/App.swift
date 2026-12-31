import SwiftUI
import WebKit

@main
struct VanDinhKyDaoApp: App {
    var body: some Scene {
        WindowGroup {
            ZStack {
                Color(red: 15/255, green: 20/255, blue: 25/255).ignoresSafeArea()
                GameWebView()
            }
            .preferredColorScheme(.dark)
        }
    }
}

struct GameWebView: UIViewRepresentable {
    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        let view = WKWebView(frame: .zero, configuration: config)
        view.isOpaque = false
        view.backgroundColor = .clear
        view.scrollView.backgroundColor = .clear
        if let url = Bundle.main.url(forResource: "index", withExtension: "html") {
            view.loadFileURL(url, allowingReadAccessTo: url)
        }
        return view
    }
    func updateUIView(_ view: WKWebView, context: Context) {}
}
