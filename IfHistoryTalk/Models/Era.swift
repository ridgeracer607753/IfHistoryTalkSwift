import Foundation

/// [역사 시대 구분]
/// 앱 내에서 다루는 주요 역사적 시대를 정의합니다.
enum Era: String, CaseIterable, Identifiable {
    case threeKingdoms = "삼국"
    case goryeo = "고려"
    case joseon = "조선"
    
    var id: String { self.rawValue }
    
    /// 화면에 표시될 게시판 제목
    var boardTitle: String {
        return "\(self.rawValue) 게시판"
    }
    
    /// 해당 시대에 기본적으로 포함되는 뉴스 리스트
    var defaultNewsList: [HistoryTopic] {
        switch self {
        case .threeKingdoms:
            return [.koguryoFounding, .sillaFounding, .baekjeFounding]
        case .goryeo:
            return [.goryeoFounding]
        case .joseon:
            return [.joseonFounding]
        }
    }
}
