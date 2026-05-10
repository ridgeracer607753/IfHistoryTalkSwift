import Foundation
import SwiftUI
import Combine

/// [뉴스 피드 뷰모델]
/// @MainActor: UI 업데이트를 위해 메인 쓰레드에서 동작하도록 설정합니다.
@MainActor
class NewsViewModel: ObservableObject {
    // @Published: 이 데이터들이 변경되면 화면이 자동으로 새로고침됩니다.
    @Published var newsPosts: [NewsPost] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String? = nil
    
    /// 뉴스 데이터를 불러오는 함수입니다.
    func loadNews() async {
        print("🔄 [NewsViewModel] 뉴스 로드 시작...")
        isLoading = true
        errorMessage = nil
        
        do {
            let fetchedNews = try await FirebaseService.shared.fetchNews()
            if fetchedNews.isEmpty {
                print("ℹ️ [NewsViewModel] 가져온 뉴스가 없습니다.")
            }
            self.newsPosts = fetchedNews
            print("📈 [NewsViewModel] \(newsPosts.count)개의 뉴스 로드됨")
        } catch {
            self.errorMessage = error.localizedDescription
            print("⚠️ [NewsViewModel] 로드 중 에러: \(error.localizedDescription)")
        }
        
        isLoading = false
    }
}
