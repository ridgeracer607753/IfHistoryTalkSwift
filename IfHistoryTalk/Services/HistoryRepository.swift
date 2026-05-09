import Foundation

/// [역사 데이터 리포지토리 인터페이스]
/// 데이터 소스(Local, Firebase 등)에 관계없이 동일한 방식으로 데이터를 요청하기 위한 규격입니다.
protocol HistoryRepository {
    func fetchBoardData(for topic: HistoryTopic) async throws -> (posts: [BoardPost], revealedTitle: String, date: String?)
}
