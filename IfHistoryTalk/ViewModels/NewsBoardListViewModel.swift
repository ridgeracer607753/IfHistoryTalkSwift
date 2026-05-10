import Foundation
import SwiftUI
import Combine

/// [게시판 목록 뷰모델]
@MainActor
class NewsBoardListViewModel: ObservableObject {
    let posts: [BoardPost]
    
    private let commentManager: CommentManager
    private let progressManager: NewsProgressManager
    
    init(posts: [BoardPost],
         commentManager: CommentManager = CommentManager.shared,
         progressManager: NewsProgressManager = NewsProgressManager.shared) {
        self.posts = posts
        self.commentManager = commentManager
        self.progressManager = progressManager
    }
    
    func isRead(post: BoardPost) -> Bool {
        return progressManager.visitedPostIds.contains(post.id)
    }
    
    func getCommentCount(for postId: String) -> Int {
        return commentManager.getNextIndex(for: postId)
    }
}
