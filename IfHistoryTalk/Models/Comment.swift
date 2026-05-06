import Foundation

/// [댓글 모델]
/// 특정 뉴스 게시글에 달리는 풍자 섞인 댓글 정보를 담는 데이터 구조체입니다.
struct Comment: Identifiable, Codable {
    var id: String = UUID().uuidString // 댓글 고유 ID
    let postId: String                 // 어떤 뉴스에 달린 댓글인지 확인하는 ID
    let author: String                 // 작성자 닉네임
    let content: String                // 댓글 내용
    let timestamp: Date                // 작성 시간
    let sarcasmLevel: Int              // 풍자/드립 지수 (0~10)
}
