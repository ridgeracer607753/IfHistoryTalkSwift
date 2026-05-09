import Foundation

/// [역사적 사건/뉴스 주제 구분]
/// 앱 내에서 제공하는 구체적인 뉴스 항목들을 정의합니다.
enum HistoryTopic: String, CaseIterable, Identifiable {
    // 조선
    case joseonFounding = "조선 건국 뉴스"
    case princeRebellion1 = "제1차 왕자의 난 뉴스"
    
    // 고려
    case goryeoFounding = "고려 건국 뉴스"
    
    // 삼국
    case koguryoFounding = "고구려뉴스"
    case baekjeFounding = "백제뉴스"
    case sillaFounding = "신라뉴스"
    
    var id: String { self.rawValue }
}
