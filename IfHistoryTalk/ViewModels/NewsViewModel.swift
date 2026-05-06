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
    
    /// 뉴스 데이터를 불러오는 함수입니다.
    func loadNews() async {
        isLoading = true
        // 여기에 데이터를 불러오는 로직이 들어갑니다.
        isLoading = false
    }
}
