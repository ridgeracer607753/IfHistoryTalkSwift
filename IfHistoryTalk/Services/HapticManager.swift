import UIKit

/// [햅틱 피드백 관리자]
/// 사용자에게 진동 피드백을 주어 앱의 조작감을 높여주는 도구입니다.
class HapticManager {
    static let shared = HapticManager()
    
    private init() {}
    
    /// 햅틱 피드백의 종류를 정의합니다.
    enum HapticType {
        case selection // 가벼운 터치 (톡!)
        case success   // 성공 알림 (두 번 톡톡)
        case error     // 에러 알림 (강한 진동)
        case warning   // 경고 알림
    }
    
    /// 햅틱 피드백을 실행합니다.
    func play(_ type: HapticType) {
        switch type {
        case .selection:
            let generator = UISelectionFeedbackGenerator()
            generator.selectionChanged()
        case .success:
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)
        case .error:
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
        case .warning:
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.warning)
        }
    }
}
