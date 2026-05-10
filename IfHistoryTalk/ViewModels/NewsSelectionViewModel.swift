import Foundation
import SwiftUI
import Combine

/// [상세 뉴스 선택 뷰모델]
/// 선택한 시대의 뉴스 목록을 관리하고, 읽음 상태에 따른 새 뉴스 해금 로직을 처리합니다.
@MainActor
class NewsSelectionViewModel: ObservableObject {
    let era: Era
    
    @Published var dynamicNewsList: [HistoryTopic]
    @Published var topicsData: [HistoryTopic: (posts: [BoardPost], revealedTitle: String, date: String?)] = [:]
    
    private let repository: HistoryRepository
    private let progressManager: NewsProgressManager
    private let hapticManager: HapticManager
    
    init(era: Era, 
         repository: HistoryRepository = HistoryContentProvider.shared,
         progressManager: NewsProgressManager = NewsProgressManager.shared,
         hapticManager: HapticManager = HapticManager.shared) {
        self.era = era
        self.repository = repository
        self.progressManager = progressManager
        self.hapticManager = hapticManager
        self.dynamicNewsList = era.defaultNewsList
    }
    
    /// 초기 데이터 로드
    func loadInitialData() async {
        for topic in dynamicNewsList {
            if topicsData[topic] == nil {
                if let data = try? await repository.fetchBoardData(for: topic) {
                    topicsData[topic] = data
                }
            }
        }
    }
    
    /// 특정 조건 충족 시 새로운 시대(뉴스)를 목록에 추가합니다.
    func checkAndAddNewEras() async {
        // 조선 게시판이고, 조선 건국 뉴스를 다 읽었다면
        if era == .joseon {
            guard let foundingData = topicsData[.joseonFounding] else { return }
            let foundingPosts = foundingData.posts
            
            if progressManager.isAllVisited(postIds: foundingPosts.map { $0.id }) {
                // 이미 해금된 상태가 아니라면
                if !dynamicNewsList.contains(.princeRebellion1) {
                    // 새로운 주제 데이터 미리 가져오기
                    if topicsData[.princeRebellion1] == nil {
                        if let data = try? await repository.fetchBoardData(for: .princeRebellion1) {
                            topicsData[.princeRebellion1] = data
                        }
                    }

                    if progressManager.isAlreadyRevealed(title: foundingData.revealedTitle) {
                        // 과거에 이미 해금 애니메이션을 봤다면, 지연 없이 즉시 목록에 추가
                        dynamicNewsList.insert(.princeRebellion1, at: 0)
                    } else {
                        // 이번에 처음 해금되는 것이라면, 해금 애니메이션(약 1.5초)이 끝난 후에 새로운 버튼을 등장시킴
                        try? await Task.sleep(nanoseconds: 2_000_000_000)
                        
                        withAnimation(.spring(response: 0.8, dampingFraction: 0.5, blendDuration: 1.0)) {
                            dynamicNewsList.insert(.princeRebellion1, at: 0)
                        }
                        
                        // 새로운 사건 등장 햅틱
                        try? await Task.sleep(nanoseconds: 100_000_000)
                        hapticManager.play(.success)
                    }
                }
            }
        }
    }
    
    func isTopicAllVisited(_ topic: HistoryTopic) -> Bool {
        guard let data = topicsData[topic] else { return false }
        return progressManager.isAllVisited(postIds: data.posts.map { $0.id })
    }
}
