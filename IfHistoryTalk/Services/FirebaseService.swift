import Foundation
import FirebaseFirestore

/// [파이어베이스 통신 레이어]
class FirebaseService {
    static let shared = FirebaseService()
    // Firestore 연동 코드는 Firebase SDK 설치 후 활성화 가능합니다.
    // private let db = Firestore.firestore()
    
    private init() {}
    
    func fetchNews() async throws -> [NewsPost] {
        // 실제 구현 시: return try await db.collection("news").getDocuments()...
        return [] // 임시 빈 배열
    }
    
    func fetchComments(for postId: String) async throws -> [Comment] {
        return [] // 임시 빈 배열
    }
}
