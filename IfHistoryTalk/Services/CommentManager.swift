import Foundation
import SwiftUI
import Combine

/// [댓글 상태 관리 객체]
/// 특정 게시글의 댓글 진행 상태를 영구적으로 저장합니다.
struct PostCommentState: Codable {
    var visibleComments: [HistoricalComment]
    var nextIndex: Int
}

@MainActor
class CommentManager: ObservableObject {
    static let shared = CommentManager()
    
    // [postId: 상태]
    @Published var postStates: [String: PostCommentState] = [:]
    
    private let storageKey = "com.ifhistorytalk.commentStates"
    
    private init() {
        loadState()
    }
    
    func getVisibleComments(for postId: String) -> [HistoricalComment] {
        return postStates[postId]?.visibleComments ?? []
    }
    
    func getNextIndex(for postId: String) -> Int {
        return postStates[postId]?.nextIndex ?? 0
    }
    
    func updateState(for postId: String, comments: [HistoricalComment], nextIndex: Int) {
        postStates[postId] = PostCommentState(visibleComments: comments, nextIndex: nextIndex)
        saveState()
    }
    
    // 유저가 직접 댓글을 달았을 때 사용
    func addUserComment(for postId: String, comment: HistoricalComment) {
        var currentState = postStates[postId] ?? PostCommentState(visibleComments: [], nextIndex: 0)
        currentState.visibleComments.append(comment)
        postStates[postId] = currentState
        saveState()
    }
    
    private func saveState() {
        do {
            let data = try JSONEncoder().encode(postStates)
            UserDefaults.standard.set(data, forKey: storageKey)
            print("💾 로그: 댓글 상태 저장 완료 (\(postStates.count)개 게시글)")
        } catch {
            print("❌ 로그: 댓글 상태 저장 실패 - \(error)")
        }
    }
    
    private func loadState() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }
        do {
            postStates = try JSONDecoder().decode([String: PostCommentState].self, from: data)
            print("📂 로그: 댓글 상태 로드 완료 (\(postStates.count)개 게시글)")
        } catch {
            print("❌ 로그: 댓글 상태 로드 실패 - \(error)")
        }
    }
    
    /// 모든 게시글의 댓글 상태 초기화
    func resetAllStates() {
        objectWillChange.send()
        postStates.removeAll()
        UserDefaults.standard.removeObject(forKey: storageKey)
        print("🚩 로그: 모든 댓글 상태 초기화 완료")
    }
}
