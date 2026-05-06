import SwiftUI

/// [스플래시 화면]
/// 앱이 실행될 때 가장 먼저 나타나는 로딩 화면입니다.
struct SplashView: View {
    var body: some View {
        ZStack {
            // 배경색: 앱의 메인 테마색 (짙은 차콜/네이비)
            Color(red: 0.05, green: 0.07, blue: 0.12)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                // 임시 로고 아이콘
                Image(systemName: "newspaper.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.white)
                
                // 앱 제목
                Text("If History Talk")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                // 앱 슬로건
                Text("역사 속 가십과 상상이 만나는 곳")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.7))
            }
        }
    }
}

struct SplashView_Previews: PreviewProvider {
    static var previews: some View {
        SplashView()
    }
}
