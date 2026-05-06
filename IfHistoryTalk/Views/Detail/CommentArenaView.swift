import SwiftUI

/// [실시간 댓글창 화면 - 화선지 테마 적용]
struct CommentArenaView: View {
    let postId: String
    
    private let allComments: [HistoricalComment] = [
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
    
    @State private var visibleComments: [HistoricalComment] = []
    
    // 화선지 테마용 색상
    let inkColor = Color(red: 0.12, green: 0.12, blue: 0.12)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            // [헤더 영역]
            HStack {
                Image(systemName: "bubble.left.and.bubble.right.fill")
                Text("조선찌라시 독자 반응 (\(visibleComments.count))")
                    .fontWeight(.bold)
                
                if visibleComments.count < allComments.count {
                    ProgressView().scaleEffect(0.7).padding(.leading, 5)
                }
            }
            .font(.headline)
            .foregroundColor(inkColor) // 흰색에서 먹색으로 변경
            .padding(.horizontal)
            .padding(.top, 10)
            
            // [댓글 리스트]
            VStack(spacing: 12) {
                ForEach(visibleComments) { comment in
                    commentRow(comment)
                        .transition(.asymmetric(
                            insertion: .move(edge: .bottom).combined(with: .opacity),
                            removal: .opacity
                        ))
                }
            }
            .padding(.horizontal)
        }
        .onAppear {
            startLiveComments()
        }
    }
    
    private func startLiveComments() {
        guard visibleComments.isEmpty else { return }
        Task {
            for comment in allComments {
                let delay = Double.random(in: 1.5...3.5)
                try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
                withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) {
                    visibleComments.append(comment)
                }
                HapticManager.shared.play(.success)
            }
        }
    }
    
    private func commentRow(_ comment: HistoricalComment) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(comment.nickname).font(.subheadline).fontWeight(.bold).foregroundColor(inkColor)
                Text(comment.job).font(.system(size: 11)).foregroundColor(inkColor.opacity(0.6))
                Spacer()
                Text(comment.reaction)
                    .font(.system(size: 10, weight: .bold))
                    .padding(.horizontal, 6).padding(.vertical, 2)
                    .background(reactionColor(comment.reaction).opacity(0.8))
                    .foregroundColor(.white).cornerRadius(4)
            }
            Text(comment.content).font(.system(size: 14)).lineSpacing(4).foregroundColor(inkColor.opacity(0.85))
        }
        .padding(15)
        .background(inkColor.opacity(0.05)) // 배경도 어두운 배경에서 밝은 배경용으로 변경
        .cornerRadius(12)
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(inkColor.opacity(0.1), lineWidth: 0.5))
    }
    
    func reactionColor(_ reaction: String) -> Color {
        switch reaction {
        case "환호": return .blue
        case "분노", "경고", "선언": return .red
        case "공포", "슬픔", "당황": return .purple
        case "비꼼", "냉소": return .orange
        default: return .gray
        }
    }
}
