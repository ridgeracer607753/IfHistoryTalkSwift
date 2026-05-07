import Foundation

/// [역사 댓글 공급 서비스]
/// 각 시대와 뉴스 게시글에 맞는 풍자 댓글 데이터를 공급합니다.
/// 나중에 API나 Firebase 연결 시 이 서비스만 수정하면 됩니다.
class CommentService {
    static let shared = CommentService()
    private init() {}
    
    func getComments(for postId: String) -> [HistoricalComment] {
        // [1] 조선시대 관련 댓글
        if postId.contains("joseon") {
            return [
                HistoricalComment(nickname: "개경떡집주인", job: "상인 (40대/여)", content: "아침에 궁궐 쪽 시끄럽더니 결국... 이제 고려가 아니라 조선이래매? 떡 국호 바뀐다고 떡값이 내리나? 세금이나 좀 깎아주쇼.", reaction: "비꼼"),
                HistoricalComment(nickname: "회군생존병사", job: "군인 (20대/남)", content: "와, 나 4년 전 위화도에서 비 맞으면서 개고생할 때부터 이럴 줄 알았음 ㅋㅋㅋ 장군님 아니었으면 나 벌써 요동에서 얼어 죽었지. 전하 충성충성!", reaction: "환호"),
                HistoricalComment(nickname: "선죽교목격자", job: "백수 (20대/남)", content: "저번에 선죽교 지나가는데 핏자국 아직도 안 지워졌더라... 정몽주 대감님 가시는 거 보고 정떨어짐. 무서워서 댓글도 못 달겠네.", reaction: "공포"),
                HistoricalComment(nickname: "송악지신", job: "귀족 (50대/남)", content: "500년 종묘사직이 하루아침에 무너지다니... 이씨 성 가진 사람이 왕 된다는 유언비어(목자득국) 퍼뜨릴 때 알아봤어야 했다.", reaction: "분노"),
                HistoricalComment(nickname: "과전법수혜자", job: "농민 (30대/남)", content: "저기요, 윗분님들 싸우는 건 관심 없고요. 내 땅 생긴다는데 진짜임? 정도전 대감이 땅 준다고 해서 믿고 기다립니다.", reaction: "냉소"),
                HistoricalComment(nickname: "삼봉_Master", job: "신진사대부 (인물)", content: "믿으셔도 됩니다. 백성이 근본인 나라를 만들겠습니다. 이제 권문세족의 시대는 끝났습니다.", reaction: "선언"),
                HistoricalComment(nickname: "익명선비", job: "유생 (20대/남)", content: "충신은 두 임금을 섬기지 않는다는데... 나 이번에 과거 시험 봐도 됨? 등용문이 열린 건지 닫힌 건지 헷갈리네.", reaction: "당황"),
                HistoricalComment(nickname: "동북면사냥꾼", job: "함경도 주민 (40대/남)", content: "우리 동네 대장님이 왕이 됐다니 ㅋㅋㅋ 이제 함경도 사투리 써도 안 무시당함? 개경 놈들 다 죽었어!", reaction: "비꼼"),
                HistoricalComment(nickname: "공양왕_Fans", job: "전직 궁녀 (60대/여)", content: "전하, 유배지에서 감자라도 제대로 챙겨 드시는지... 세상 참 무상하네.", reaction: "슬픔"),
                HistoricalComment(nickname: "방원_Justice", job: "왕자 (인물)", content: "새 술은 새 부대에 담아야 하는 법입니다. 반대하는 자들은 이미 선죽교에서 답을 얻었을 것입니다.", reaction: "경고")
            ]
        } 
        // [2] 고려시대 관련 댓글 (예시)
        else if postId.contains("goryeo") {
            return [
                HistoricalComment(nickname: "만월대지기", job: "관리 (50대/남)", content: "왕건 장군이 드디어 보위에 오르셨구만. 궁예 그 양반 눈빛 무서워서 숨도 못 쉬었는데 이제야 살 것 같네.", reaction: "안도"),
                HistoricalComment(nickname: "청자굽는노인", job: "장인 (60대/남)", content: "국호가 고려라... 고구려를 잇는다는 뜻이니 기개가 넘치는구만. 기념으로 청자 하나 구워야겠어.", reaction: "환호"),
                HistoricalComment(nickname: "해동천자팬", job: "유학생 (20대/남)", content: "이제 우리도 발해 유민들 다 받아주고 진정한 대제국으로 가는 겁니까? 가슴이 웅장해진다.", reaction: "기대")
            ]
        }
        
        return []
    }
}
