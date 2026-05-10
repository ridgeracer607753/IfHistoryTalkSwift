import Foundation
import FirebaseFirestore

/// [뉴스 게시글 모델]
/// 역사적인 사건이나 가상의 시나리오 정보를 담는 데이터 구조체입니다.
struct NewsPost: Identifiable, Codable {
    @DocumentID var id: String? // Firestore의 문서 ID를 자동으로 할당받음
    let title: String                  // 뉴스 제목
    let content: String                // 뉴스 내용 (요약)
    let fullContent: String            // 뉴스 상세 내용
    let date: String                   // 사건 발생 날짜
    let category: String               // 카테고리 (정치, 문화, 전쟁 등)
    let imageUrl: String?              // 이미지 경로 (선택사항)
    let commentCount: Int              // 댓글 개수
}
