import Foundation

/// [역사 댓글 공급 서비스]
/// 각 시대와 뉴스 게시글에 맞는 풍자 댓글 데이터를 공급합니다.
/// 나중에 API나 Firebase 연결 시 이 서비스만 수정하면 됩니다.
class CommentService {
    static let shared = CommentService()
    private init() {}
    
    func getComments(for postId: String) -> [HistoricalComment] {
        // [1] 특정 ID 우선 체크 (조선 백성 드립글)
        if postId == "joseon_drip_01" {
            return [
                HistoricalComment(nickname: "개경수박쟁이", job: "상인", content: "조선 ㅋㅋㅋ 이름 좀 촌스러운듯", reaction: "비꼼"),
                HistoricalComment(nickname: "고려막차탑승", job: "백수", content: "고려보단 나은데? 기세가 좋잖아", reaction: "환호", isReply: true),
                HistoricalComment(nickname: "방원맘", job: "궁녀", content: "이방원 무서워서 이글 내린다 ㄷㄷ", reaction: "공포"),
                HistoricalComment(nickname: "선죽교알바", job: "노비", content: "선죽교 피 안지워졌다는데 실화냐?", reaction: "당황"),
                HistoricalComment(nickname: "목격자1", job: "행인", content: "내가 아까 봤는데 아직 빨갛더라 ㄷㄷ", reaction: "공포", isReply: true),
                HistoricalComment(nickname: "왕씨생존자", job: "몰락귀족", content: "왕씨들 다 어디감? 우리 옆집 사람 이사갔는데", reaction: "슬픔"),
                HistoricalComment(nickname: "정보통", job: "관리", content: "거제도로 유배갔다는데 잘 가라", reaction: "냉소", isReply: true),
                HistoricalComment(nickname: "삼봉직관", job: "유생", content: "정도전 이양반 일 잘하는듯 ㅋㅋㅋ 토지개혁 개꿀", reaction: "환호"),
                HistoricalComment(nickname: "과거준비생", job: "선비", content: "님들 이제 과거시험 볼 수 있음? 등용문 열림?", reaction: "기대"),
                HistoricalComment(nickname: "팩트폭격기", job: "훈장", content: "응 공부 안하면 못봐~ 발 닦고 잠이나 자", reaction: "냉소", isReply: true),
                HistoricalComment(nickname: "떡집아줌마", job: "상인", content: "고려 떡 판다고 잡혀감? 떡 이름 바꿔야함?", reaction: "당황"),
                HistoricalComment(nickname: "드립왕", job: "광대", content: "ㅋㅋㅋㅋㅋ 떡 이름을 조선떡으로 바꿔야겠네", reaction: "비꼼", isReply: true),
                HistoricalComment(nickname: "동북면주민", job: "사냥꾼", content: "함경도 사투리 이제 표준어임? 서울 놈들 긴장해라", reaction: "환호"),
                HistoricalComment(nickname: "건국1일차", job: "농민", content: "조선 건국 1일차... 밥은 나오냐 배고프다", reaction: "슬픔"),
                HistoricalComment(nickname: "세금수호자", job: "아전", content: "세금이나 좀 깎아주쇼 제발... 새 나라잖아", reaction: "냉소")
            ]
        }
        else if postId == "joseon_nct_01" {
            return [
                HistoricalComment(nickname: "태용부인", job: "팬덤", content: "태용 도포 핏 미쳤을듯... 갓 쓰고 '영웅' 추면 나 진짜 죽어", reaction: "환호"),
                HistoricalComment(nickname: "한양시즈니", job: "팬덤", content: "인정 ㅋㅋㅋ 갓 쓰고 춤추면 개경 도성 들썩일 듯", reaction: "환호", isReply: true),
                HistoricalComment(nickname: "마크빠", job: "팬덤", content: "마크 랩 할 때 판소리 섞어서 함? 이번에 '조선 보이즈'로 데뷔함?", reaction: "기대"),
                HistoricalComment(nickname: "시조봇", job: "유생", content: "랩 대신 시조 읊는 거 아님? ㅋㅋㅋ 힙합 선비 미쳤다", reaction: "비꼼", isReply: true),
                HistoricalComment(nickname: "재현러브", job: "팬덤", content: "재현아!! 한양으로 와줘서 고마워!! 얼굴이 국위선양이다", reaction: "환호"),
                HistoricalComment(nickname: "도영덕후", job: "팬덤", content: "도영이 보컬은 진짜 조선 최고의 목소리다... 옥구슬 굴러감", reaction: "기대"),
                HistoricalComment(nickname: "쟈니피지컬", job: "팬덤", content: "쟈니 피지컬이면 거의 조선 제일검 장군감인데?", reaction: "환호"),
                HistoricalComment(nickname: "해찬맘", job: "팬덤", content: "해찬이 음색은 서역까지 소문나야 함. 이성계 장군님 귀 호강하시네", reaction: "기대"),
                HistoricalComment(nickname: "정우선비", job: "팬덤", content: "정우 청순한 거 보소... 완전 성균관 꽃선비 스타일", reaction: "환호"),
                HistoricalComment(nickname: "유타덕", job: "팬덤", content: "유타 일본에서 온 거 맞음? 한복 찰떡이네. 춤선 미쳤음", reaction: "환호"),
                HistoricalComment(nickname: "텐마니아", job: "팬덤", content: "텐 춤선은 거의 궁중 무용수 뺨치는 수준이더라", reaction: "기대"),
                HistoricalComment(nickname: "윈윈러브", job: "팬덤", content: "윈윈아 무용 보여줘!! 너 아니면 건국 축하 안 해!", reaction: "환호"),
                HistoricalComment(nickname: "성찬기럭지", job: "팬덤", content: "성찬이 기럭지 실화냐? 수창궁 지붕 뚫겠네 ㄷㄷ", reaction: "당황"),
                HistoricalComment(nickname: "지성지킴이", job: "팬덤", content: "지성이 막내인데 왜 이렇게 어른스러움? 도령님 포스 난다", reaction: "환호"),
                HistoricalComment(nickname: "줄서기알바", job: "노비", content: "궁궐 앞 벌써 줄 10리 밖까지 서있음 ㄷㄷ 지금 와도 못 봄", reaction: "당황"),
                HistoricalComment(nickname: "나도가고싶다", job: "백수", content: "나도 지금 가고 있는데 자리 있겠지? 제발 내 자리 하나만", reaction: "슬픔", isReply: true),
                HistoricalComment(nickname: "성계굿즈판매", job: "상인", content: "이성계 장군님 포토카드랑 야광봉 팝니다!! 줄 서세요!", reaction: "환호"),
                HistoricalComment(nickname: "굿즈디자인", job: "관리", content: "굿즈는 정도전 대감이 직접 디자인했대 ㅋㅋㅋ 퀄리티 좋음", reaction: "비꼼", isReply: true),
                HistoricalComment(nickname: "건국광팬", job: "유생", content: "조선 건국 라인업 미쳤다 진짜... 고려 때는 이런 거 없었는데", reaction: "환호"),
                HistoricalComment(nickname: "시즈니총결집", job: "팬덤", content: "시즈니들 다 모여라!! 광화문 아니 수창궁으로!!", reaction: "환호")
            ]
        }
        // [2] 일반 조선 뉴스 관련 댓글
        else if postId.contains("joseon") {
            return [
                HistoricalComment(nickname: "개경떡집주인", job: "상인", content: "아침에 궁궐 쪽 시끄럽더니 결국... 이제 고려가 아니라 조선이래매? 떡 국호 바뀐다고 떡값이 내리나? 세금이나 좀 깎아주쇼.", reaction: "비꼼"),
                HistoricalComment(nickname: "위화도생존자", job: "군인", content: "와, 나 4년 전 위화도에서 비 맞으면서 개고생할 때부터 이럴 줄 알았음 ㅋㅋㅋ 장군님 아니었으면 나 벌써 요동에서 얼어 죽었지.", reaction: "환호"),
                HistoricalComment(nickname: "선죽교목격자", job: "백수", content: "저번에 선죽교 지나가는데 핏자국 아직도 안 지워졌더라... 정몽주 대감님 가시는 거 보고 정떨어짐. 무서워서 댓글도 못 달겠네.", reaction: "공포"),
                HistoricalComment(nickname: "한양땅부자", job: "귀족", content: "500년 종묘사직이 하루아침에 무너지다니... 이씨 성 가진 사람이 왕 된다는 유언비어(목자득국) 퍼뜨릴 때 알아봤어야 했다.", reaction: "분노"),
                HistoricalComment(nickname: "과전법수혜자", job: "농민", content: "저기요, 윗분님들 싸우는 건 관심 없고요. 내 땅 생긴다는데 진짜임? 정도전 대감이 땅 준다고 해서 믿고 기다립니다.", reaction: "냉소"),
                HistoricalComment(nickname: "삼봉_Master", job: "신진사대부", content: "믿으셔도 됩니다. 백성이 근본인 나라를 만들겠습니다. 이제 권문세족의 시대는 끝났습니다.", reaction: "선언"),
                HistoricalComment(nickname: "익명선비", job: "유생", content: "충신은 두 임금을 섬기지 않는다는데... 나 이번에 과거 시험 봐도 됨? 등용문이 열린 건지 닫힌 건지 헷갈리네.", reaction: "당황"),
                HistoricalComment(nickname: "동북면사냥꾼", job: "포수", content: "우리 동네 대장님이 왕이 됐다니 ㅋㅋㅋ 이제 함경도 사투리 써도 안 무시당함? 개경 놈들 다 죽었어!", reaction: "비꼼"),
                HistoricalComment(nickname: "공양왕_Fans", job: "전직궁녀", content: "전하, 유배지에서 감자라도 제대로 챙겨 드시는지... 세상 참 무상하네.", reaction: "슬픔"),
                HistoricalComment(nickname: "방원_Justice", job: "왕자", content: "새 술은 새 부대에 담아야 하는 법입니다. 반대하는 자들은 이미 선죽교에서 답을 얻었을 것입니다.", reaction: "경고")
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
