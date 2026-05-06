import SwiftUI
import FirebaseCore

// UIKit(Storyboard) 기반이므로 @main을 제거했습니다.
struct IfHistoryTalkApp: App {
    // 앱의 상태(스플래시 유무 등)를 관리할 변수
    @State private var isSplashScreenActive = true
    
    init() {
        // FirebaseApp.configure()
    }
    
    var body: some Scene {
        WindowGroup {
            if isSplashScreenActive {
                // 앱이 켜질 때 처음 보여줄 화면
                SplashView()
                    .onAppear {
                        // 2초 뒤에 메인 화면으로 전환
                        DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                            withAnimation {
                                isSplashScreenActive = false
                            }
                        }
                    }
            } else {
                // 로딩이 끝나면 보여줄 메인 화면
                MainFeedView()
            }
        }
    }
}
