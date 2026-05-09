import Foundation

/// [역사 컨텐츠 제공 서비스]
/// 각 시대별 뉴스 데이터, 해금 제목, 날짜 등을 중앙 관리합니다.
class HistoryContentProvider: HistoryRepository {
    static let shared = HistoryContentProvider()
    
    private init() {}
    
    /// 특정 뉴스 항목에 맞는 데이터(게시글 목록, 공개될 제목, 날짜)를 반환합니다.
    func fetchBoardData(for topic: HistoryTopic) async throws -> (posts: [BoardPost], revealedTitle: String, date: String?) {
        // 실제 네트워크 통신을 시뮬레이션하기 위해 아주 잠깐의 지연을 줄 수 있습니다.
        // try? await Task.sleep(nanoseconds: 100_000_000) // 0.1초 지연
        
        switch topic {
        case .princeRebellion1:
            let posts = [
                BoardPost(id: "prince_01", boardTitle: "[특보] 방원, 군사 일으켜 정도전·남은 일파 숙청", detailTitle: "[특보] 불타는 개경... 이방원, '정사지변' 전격 단행", content: "오늘 밤, 정안군 이방원이 사병을 동원해 남은의 첩실 집을 습격했습니다. 그곳에 모여있던 정도전, 남은 등 세자 방석의 지지 세력들이 모두 제거되었습니다.", nickname: "개경목격자", level: 15, posterComment: "와 진짜 터졌네... 방원 형님 무섭다", date: "방금 전"),
                BoardPost(id: "prince_02", boardTitle: "세자 방석이랑 방번이도 죽었다는데 실화냐??", detailTitle: "세자 방석이랑 방번이도 죽었다는데 실화냐??", content: "방금 들어온 소식인데, 이방원이 자기 배다른 동생들인 세자 방석이랑 방번이도 살려두지 않았대요. 조선 왕실 잔혹사 시작인가요...", nickname: "한양정치판", level: 8, posterComment: "동생들까지... 이건 좀 심한데", date: "10분 전")
            ]
            return (posts, "제1차 왕자의난", "서기 1398년 8월 26일")

        case .joseonFounding:
            let posts = [
                BoardPost(id: "joseon_01", boardTitle: "[속보] 이성계 장군, 수창궁에서 즉위... 조선 건국", detailTitle: "[속보] \"결국 성(姓)이 바뀌었다\"... 이성계, 수창궁에서 보위 등극", content: "오늘 오전, 이성계 장군이 공양왕으로부터 국새를 넘겨받고 수창궁에서 즉위식을 거행했습니다. 위화도 회군 이후 약 4년 만에 벌어진 전격적인 왕조 교체입니다.", nickname: "개경핵인싸", level: 6, posterComment: "어 이거 저번에 있었던 일 아냐?", date: "2시간 전"),
                BoardPost(id: "joseon_drip_01", boardTitle: "님들 이번에 국호 바뀐거 ㅋㅋㅋ 조선이 뭐임??", detailTitle: "님들 이번에 국호 바뀐거 ㅋㅋㅋ 조선이 뭐임??", content: "아니 자고 일어났더니 갑자기 조선인이래 ㅋㅋㅋㅋ 어이없네. 이씨 성 가진 사람이 왕 된다더니 진짜였음...", nickname: "한양불주먹", level: 12, posterComment: "야... 고려 500년 선배님들 보고 계십니까?", date: "1시간 전"),
                BoardPost(id: "joseon_nct_01", boardTitle: "와... 궁궐 축하공연 NCT 온다는데 실화냐??", detailTitle: "와... 궁궐 축하공연 NCT 온다는데 실화냐??", content: "수창궁 앞에서 무료 공연한다는데 벌써부터 자리 잡은 사람들 많음 ㅋㅋㅋ '영웅' 부른다는데 한복 입고 추려나?", nickname: "수창궁1열시즈니", level: 25, posterComment: "시즈니들아 빨리 수창궁으로 집합해라", date: "30분 전")
            ]
            return (posts, "조선건국", "서기 1392년 7월 17일")
            
        case .goryeoFounding:
            let posts = [
                BoardPost(id: "goryeo_01", boardTitle: "[특보] 왕건, 국호 '고려' 선포 및 즉위", detailTitle: "[특보] 송악의 용, 새 시대를 열다", content: "궁예의 실정으로 도탄에 빠졌던 민심이 왕건 장군을 향했습니다. 새로운 나라 '고려'의 탄생입니다.", nickname: "송악선비", level: 3, posterComment: "궁예 드디어 갔네 ㅋㅋㅋ", date: "5시간 전")
            ]
            return (posts, "고려건국", "서기 918년 6월 15일")
            
        case .koguryoFounding:
            let posts = [BoardPost(id: "koguryo_01", boardTitle: "주몽, 졸본에 도읍 정하고 고구려 건국", detailTitle: "활 잘 쏘는 주몽, 새 나라 세우다", content: "부여에서 내려온 주몽이 졸본 지역에 고구려를 세웠습니다.", nickname: "햇살맨", level: 5, posterComment: "활 쏘는 거 실화냐? ㄷㄷ", date: "어제")]
            return (posts, "고구려건국", "기원전 37년")
            
        case .baekjeFounding:
            let posts = [BoardPost(id: "baekje_01", boardTitle: "온조, 한강 유역에 위례성 쌓고 백제 건국", detailTitle: "비류 형님 대신 한강으로!", content: "주몽의 아들 온조가 남쪽으로 내려와 한강 근처에 나라를 세웠습니다.", nickname: "강바람", level: 4, posterComment: "한강 뷰 맛집이네 ㅋㅋㅋ", date: "어제")]
            return (posts, "백제건국", "기원전 18년")
            
        case .sillaFounding:
            let posts = [BoardPost(id: "silla_01", boardTitle: "박혁거세, 알에서 깨어나 신라 건국", detailTitle: "나정 곁에서 발견된 황금 알", content: "여섯 촌장들이 모여 박혁거세를 왕으로 추대했습니다.", nickname: "계란광", level: 8, posterComment: "알에서 사람이? ㅋㅋㅋ 주작 아님?", date: "어제")]
            return (posts, "신라건국", "기원전 57년")
            
        default:
            return ([], "알 수 없음", nil)
        }
    }
}
