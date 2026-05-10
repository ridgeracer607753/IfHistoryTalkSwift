import Foundation
import SwiftUI
import Combine

/// [댓글 관리 뷰모델]
/// @MainActor: 메인 쓰레드에서 동작하며, UI와 직접 연결된 데이터를 관리합니다.
@MainActor
class CommentViewModel: ObservableObject {
    // @Published: 댓글 목록이 변경되면 화면을 자동으로 갱신합니다.
    @Published var comments: [Comment] = []
    let postId: String
    
    init(postId: String) {
        self.postId = postId
    }
    
    /// 해당 게시글의 댓글을 불러오는 함수입니다.
    func loadComments() async {
        do {
            self.comments = try await FirebaseService.shared.fetchComments(for: postId)
        } catch {
            print("Error loading comments: \(error)")
        }
    }
}
