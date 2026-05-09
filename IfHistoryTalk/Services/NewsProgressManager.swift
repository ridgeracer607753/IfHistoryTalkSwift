import Foundation
import SwiftUI
import Combine

/// [뉴스 열람 진행률 관리자]
/// 사용자가 어떤 게시글을 읽었는지 추적하고, 특정 카테고리의 모든 글을 읽었는지 확인합니다.
@MainActor
class NewsProgressManager: ObservableObject {
    static let shared = NewsProgressManager()
    
    // 읽은 게시글 ID 세트 (UserDefaults에 저장하여 유지 가능)
    @Published var visitedPostIds: Set<String> = [] {
        didSet {
            saveProgress()
        }
    }
    
    // 이미 해금 애니메이션이 보여진 제목 목록
    @Published var revealedTitles: Set<String> = [] {
        didSet {
            saveRevealedState()
        }
    }
    
    private let storageKey = "VisitedPostIds"
    private let revealedKey = "RevealedTitles"
    
    private init() {
        loadProgress()
    }
    
    /// 게시글을 읽음 상태로 표시
    func markAsVisited(postId: String) {
        if !visitedPostIds.contains(postId) {
            visitedPostIds.insert(postId)
            print("🚩 로그: 게시글 \(postId) 읽음 처리됨")
        }
    }
    
    /// 특정 제목이 이미 해금 애니메이션을 거쳤는지 확인
    func isAlreadyRevealed(title: String) -> Bool {
        return revealedTitles.contains(title)
    }
    
    /// 특정 제목을 해금 완료 상태로 표시
    func markAsRevealed(title: String) {
        if !revealedTitles.contains(title) {
            revealedTitles.insert(title)
            print("🚩 로그: 제목 \(title) 해금 처리됨")
        }
    }
    
    /// 모든 읽음 기록 및 진행 데이터 초기화
    func resetProgress() {
        visitedPostIds.removeAll()
        revealedTitles.removeAll()
        UserDefaults.standard.removeObject(forKey: storageKey)
        UserDefaults.standard.removeObject(forKey: revealedKey)
        
        // 댓글 진행 상태도 함께 초기화
        CommentManager.shared.resetAllStates()
        
        print("🚩 로그: 모든 진행 데이터 초기화 완료")
    }
    
    /// 특정 게시글 목록을 모두 읽었는지 확인
    func isAllVisited(postIds: [String]) -> Bool {
        guard !postIds.isEmpty else { return false }
        return postIds.allSatisfy { visitedPostIds.contains($0) }
    }
    
    private func saveProgress() {
        let array = Array(visitedPostIds)
        UserDefaults.standard.set(array, forKey: storageKey)
    }
    
    private func saveRevealedState() {
        let array = Array(revealedTitles)
        UserDefaults.standard.set(array, forKey: revealedKey)
    }
    
    private func loadProgress() {
        if let array = UserDefaults.standard.stringArray(forKey: storageKey) {
            visitedPostIds = Set(array)
        }
        if let revealedArray = UserDefaults.standard.stringArray(forKey: revealedKey) {
            revealedTitles = Set(revealedArray)
        }
    }
}
