import Foundation

/// [네트워크 에러 정의]
/// 통신 과정에서 발생할 수 있는 다양한 예외 상황들을 정의합니다.
enum NetworkError: Error, LocalizedError {
    case invalidResponse
    case noData
    case decodingError
    case serverError(String)
    case networkConnectionLost
    
    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "서버 응답이 올바르지 않습니다."
        case .noData:
            return "가져올 데이터가 없습니다."
        case .decodingError:
            return "데이터를 읽어오는 중 오류가 발생했습니다."
        case .serverError(let message):
            return message
        case .networkConnectionLost:
            return "네트워크 연결이 끊겼습니다. 인터넷을 확인해 주세요."
        }
    }
}
