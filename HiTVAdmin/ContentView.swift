import SwiftUI
import SafariServices
import LocalAuthentication

struct ContentView: View {
    @Environment(\.scenePhase) private var scenePhase
    @State private var unlocked = false
    @State private var browser = false
    @State private var error = ""
    var body: some View {
        ZStack {
            Color(red: 0.08, green: 0.16, blue: 0.24).ignoresSafeArea()
            VStack(spacing: 22) {
                Image(systemName: "checkmark.shield").font(.system(size: 72))
                Text("HiTV Admin").font(.largeTitle.bold()).foregroundColor(.white)
                Text("QUẢN LÝ BẢN QUYỀN").font(.caption).tracking(3)
                Button(unlocked ? "Mở trang quản trị" : "Mở khóa thiết bị") {
                    if unlocked { browser = true } else { authenticate() }
                }.buttonStyle(.borderedProminent).tint(Color(red: 0.72, green: 0.59, blue: 0.35)).controlSize(.large)
                if !error.isEmpty { Text(error).font(.footnote).foregroundColor(.white) }
                Text("Đăng nhập Google để quản trị thiết bị.").font(.footnote).foregroundColor(.white.opacity(0.7))
            }.foregroundColor(Color(red: 0.84, green: 0.72, blue: 0.49)).padding(28)
        }
        .fullScreenCover(isPresented: $browser) { AdminBrowser().ignoresSafeArea() }
        .onChange(of: scenePhase) { phase in
            if phase == .background { unlocked = false; browser = false }
        }
    }
    private func authenticate() {
        let context = LAContext()
        var authError: NSError?
        guard context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &authError) else {
            error = "Hãy thiết lập mật mã iPhone để bảo vệ ứng dụng."; return
        }
        context.evaluatePolicy(.deviceOwnerAuthentication, localizedReason: "Mở khóa HiTV Admin") { success, _ in
            DispatchQueue.main.async {
                unlocked = success
                error = success ? "" : "Không thể xác thực. Vui lòng thử lại."
                if success { browser = true }
            }
        }
    }
}

struct AdminBrowser: UIViewControllerRepresentable {
    func makeUIViewController(context: Context) -> SFSafariViewController {
        let url = URL(string: "https://script.google.com/macros/s/AKfycbwtHKeRaMqSQkbtjlSzKFmPAqzduxIrMEB4nlMmBh6hvQtms38ZCwkvz746o6NPIr71og/exec")!
        let controller = SFSafariViewController(url: url)
        controller.preferredBarTintColor = UIColor(red: 0.08, green: 0.16, blue: 0.24, alpha: 1)
        controller.preferredControlTintColor = UIColor(red: 0.84, green: 0.72, blue: 0.49, alpha: 1)
        controller.dismissButtonStyle = .close
        return controller
    }
    func updateUIViewController(_ controller: SFSafariViewController, context: Context) {}
}
