import Foundation
import FirebaseFirestore

/// [파이어베이스 통신 레이어]
class FirebaseService {
    static let shared = FirebaseService()
    private let db = Firestore.firestore()
    
    private init() {}
    
    func fetchNews() async throws -> [NewsPost] {
        print("🔍 [FirebaseService] 뉴스 가져오기 시작...")
        do {
            let snapshot = try await db.collection("news")
                .order(by: "date", descending: true)
                .getDocuments()
            
            let posts = snapshot.documents.compactMap { document in
                do {
                    let post = try document.data(as: NewsPost.self)
                    print("""
                    ----------------------------------
                    📰 [가져온 뉴스 정보]
                    제목: \(post.title)
                    날짜: \(post.date)
                    카테고리: \(post.category)
                    요약: \(post.content)
                    ----------------------------------
                    """)
                    return post
                } catch {
                    print("❌ [FirebaseService] 문서 디코딩 에러 (\(document.documentID)): \(error)")
                    return nil
                }
            }
            print("✅ [FirebaseService] 총 \(posts.count)개의 뉴스를 성공적으로 읽어왔습니다.")
            return posts
        } catch {
            print("❌ [FirebaseService] 뉴스 가져오기 실패: \(error.localizedDescription)")
            throw error
        }
    }
    
    func fetchComments(for postId: String) async throws -> [Comment] {
        print("🔍 [FirebaseService] 댓글 가져오기 시작 (postId: \(postId))...")
        do {
            let snapshot = try await db.collection("comments")
                .whereField("postId", isEqualTo: postId)
                .order(by: "timestamp", descending: false)
                .getDocuments()
            
            let comments = snapshot.documents.compactMap { document in
                try? document.data(as: Comment.self)
            }
            print("✅ [FirebaseService] 댓글 가져오기 완료: \(comments.count)개")
            return comments
        } catch {
            print("❌ [FirebaseService] 댓글 가져오기 실패: \(error.localizedDescription)")
            throw error
        }
    }
}
