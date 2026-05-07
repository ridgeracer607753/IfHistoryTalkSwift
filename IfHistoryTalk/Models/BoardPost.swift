import Foundation

/// [게시판 게시글 모델]
/// 게시판 목록에 표시되고 상세 페이지로 전달될 통합 데이터 구조체입니다.
struct BoardPost: Identifiable {
    let id: String         // postId (댓글 연동용)
    let boardTitle: String  // 목록에 표시될 제목
    let detailTitle: String // 본문 상세 제목
    let content: String     // 기사/게시글 본문
    let nickname: String    // 작성자 닉네임
    let level: Int          // 작성자 레벨
    let posterComment: String // 게시자의 드립/한마디
    let date: String        // 작성 시간 (예: 2시간 전)
}
