import Foundation

/// [역사 댓글 모델]
/// 익살스러운 역사 속 인물들의 댓글 정보를 담는 데이터 구조체입니다.
struct HistoricalComment: Identifiable, Codable {
    var id = UUID()
    let nickname: String // 닉네임
    let job: String      // 신분/직업
    let content: String  // 댓글 내용
    let reaction: String // 반응 (환호, 분노 등)
    var isReply: Bool = false // 대댓글 여부
}
