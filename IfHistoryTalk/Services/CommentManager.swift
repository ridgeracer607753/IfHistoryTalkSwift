import Foundation
import SwiftUI
import Combine

/// [댓글 상태 관리자]
/// 앱 전역에서 특정 게시글의 댓글 진행 상태를 유지합니다.
/// 뒤로가기를 했다가 다시 들어와도 이전에 어디까지 봤는지 기억합니다.
@MainActor
class CommentManager: ObservableObject {
    static let shared = CommentManager()
    
    // [postId: (보여진댓글들, 다음인덱스)]
    @Published var postStates: [String: ([HistoricalComment], Int)] = [:]
    
    private init() {}
    
    func getVisibleComments(for postId: String) -> [HistoricalComment] {
        return postStates[postId]?.0 ?? []
    }
    
    func getNextIndex(for postId: String) -> Int {
        return postStates[postId]?.1 ?? 0
    }
    
    func updateState(for postId: String, comments: [HistoricalComment], nextIndex: Int) {
        postStates[postId] = (comments, nextIndex)
    }
}
