import SwiftUI

/// [뉴스 상세 화면 - 화선지 테마 적용]
struct NewsDetailView: View {
    let postId: String
    let title: String
    let content: String
    let nickname: String
    let level: Int
    let posterComment: String
    let date: String
    
    @State private var isShowingAd = false
    @State private var isAdWatched = false
    
    let hwaseonjiColor = Color(red: 0.95, green: 0.93, blue: 0.88)
    let inkColor = Color(red: 0.12, green: 0.12, blue: 0.12)
    let pointColor = Color(red: 0.6, green: 0.1, blue: 0.1)
    
    var body: some View {
        ZStack {
            hwaseonjiColor.ignoresSafeArea()
            
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // [1] 게시글 상단 (제목 및 작성자 정보)
                    VStack(alignment: .leading, spacing: 10) {
                        Text(title)
                            .font(.system(size: 20, weight: .bold))
                            .foregroundColor(inkColor)
                        
                        HStack(spacing: 6) {
                            Text("[레벨:\(level)]")
                                .foregroundColor(.orange)
                                .fontWeight(.bold)
                            Text(nickname)
                                .fontWeight(.medium)
                            Text("·")
                            Text(date)
                            Spacer()
                        }
                        .font(.system(size: 13))
                        .foregroundColor(inkColor.opacity(0.7))
                    }
                    .padding(.top, 20).padding(.horizontal)
                    
                    Divider().padding(.horizontal)
                    
                    // [2] 뉴스 기사 본문 영역
                    Text(content)
                        .font(.system(size: 17))
                        .lineSpacing(8)
                        .foregroundColor(inkColor.opacity(0.9))
                        .padding(.horizontal)
                    
                    // [3] 유저 드립 영역 (본문 하단)
                    VStack(alignment: .leading, spacing: 15) {
                        Text("--------------------------------------------------")
                            .foregroundColor(.gray.opacity(0.3))
                        
                        Text(posterComment)
                            .font(.system(size: 16, weight: .medium))
                            .foregroundColor(inkColor)
                        
                        Text("ㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋㅋ")
                            .font(.system(size: 14))
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal)
                    .padding(.top, 20)
                    
                    // [광고 버튼]
                    if !isAdWatched {
                        Button(action: {
                            isShowingAd = true
                            HapticManager.shared.play(.selection)
                        }) {
                            HStack {
                                Image(systemName: "play.rectangle.fill").font(.title3).foregroundColor(pointColor)
                                VStack(alignment: .leading, spacing: 2) {
                                    Text("광고 보고 실시간 쇼츠 보기").font(.system(size: 16, weight: .bold)).foregroundColor(inkColor)
                                    Text("지금 개경에서 가장 핫한 영상은?").font(.system(size: 12)).foregroundColor(inkColor.opacity(0.6))
                                }
                                Spacer(); Image(systemName: "chevron.right").font(.caption).foregroundColor(pointColor)
                            }
                            .padding(.vertical, 15).padding(.horizontal, 20)
                            .background(RoundedRectangle(cornerRadius: 15).fill(inkColor.opacity(0.05)))
                            .overlay(RoundedRectangle(cornerRadius: 15).stroke(pointColor.opacity(0.3), lineWidth: 1))
                        }
                        .padding(.horizontal).padding(.vertical, 10)
                    }
                    
                    // [3] 실시간 쇼츠 영역 (광고 시청 후에만 노출)
                    if isAdWatched {
                        TrendingKeywordsView()
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                            .padding(.top, 10)
                    }
                    
                    Spacer().frame(height: 10)
                    
                    // [4] 댓글 영역
                    CommentArenaView(postId: postId)
                    
                    Spacer().frame(height: 50)
                }
            }
        }
        .fullScreenCover(isPresented: $isShowingAd) {
            FullAdView(isAdWatched: $isAdWatched)
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            print("🚩 로그: 뉴스 상세 화면 진입 완료 (\(title))")
            // 게시글 읽음 처리
            NewsProgressManager.shared.markAsVisited(postId: postId)
        }
    }
}

/// [실시간 쇼츠 순위 뷰]
struct TrendingKeywordsView: View {
    let keywords = [
        "이방원 킬링벌스",
        "선죽교 직캠",
        "위화도 턴어라운드 다시보기",
        "공양왕 막방 시청률",
        "정도전 참참참 승률",
        "역성혁명 챌린지",
        "이성계 활 솜씨 ㄷㄷ",
        "옥새 언박싱",
        "한양 핫플 추천",
        "조선 건국 1열 직관"
    ]
    
    let inkColor = Color(red: 0.12, green: 0.12, blue: 0.12)
    let pointColor = Color(red: 0.6, green: 0.1, blue: 0.1)
    
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {
            HStack {
                Image(systemName: "play.square.stack.fill") // 쇼츠 느낌 아이콘
                    .foregroundColor(pointColor)
                Text("조선찌라시 실시간 쇼츠 순위")
                    .fontWeight(.bold)
                Spacer()
                Text("LIVE").font(.system(size: 10, weight: .black)).foregroundColor(.red)
                    .padding(.horizontal, 4).padding(.vertical, 2)
                    .overlay(RoundedRectangle(cornerRadius: 3).stroke(Color.red, lineWidth: 1))
            }
            .foregroundColor(inkColor).padding(.bottom, 5)
            
            ForEach(0..<keywords.count, id: \.self) { index in
                HStack {
                    Text("\(index + 1)").fontWeight(.black).italic().foregroundColor(pointColor).frame(width: 25)
                    Text(keywords[index]).foregroundColor(inkColor).font(.system(size: 15, weight: .medium))
                    Spacer()
                    Image(systemName: "play.fill").font(.system(size: 10)).foregroundColor(inkColor.opacity(0.3))
                }
                .padding(.vertical, 6)
                Divider().background(inkColor.opacity(0.1))
            }
        }
        .padding().background(inkColor.opacity(0.05)).cornerRadius(15).padding(.horizontal)
    }
}

/// [전면 광고 뷰]
struct FullAdView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var isAdWatched: Bool
    @State private var timeLeft = 5
    @State private var canDismiss = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack(spacing: 30) {
                HStack {
                    Spacer()
                    if canDismiss {
                        Button("닫기 X") { isAdWatched = true; dismiss() }
                            .foregroundColor(.white).padding().background(Color.white.opacity(0.2)).cornerRadius(10)
                    } else {
                        Text("광고 종료까지 \(timeLeft)초").foregroundColor(.white).padding()
                    }
                }.padding()
                Spacer()
                VStack(spacing: 15) {
                    Image(systemName: "play.rectangle.stack.fill").font(.system(size: 100)).foregroundColor(.orange)
                    Text("조선 쇼츠 프리미엄").font(.title).bold().foregroundColor(.white)
                    Text("단 5초면 전 국민이 열광하는 영상을 확인합니다!").font(.subheadline).foregroundColor(.gray)
                }
                Spacer()
                Text("광고가 끝나면 실시간 쇼츠 순위가 공개됩니다.").font(.caption).foregroundColor(.gray).padding(.bottom, 30)
            }
        }
        .onAppear { startTimer() }
    }
    
    func startTimer() {
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if timeLeft > 0 { timeLeft -= 1 } else { canDismiss = true; timer.invalidate(); HapticManager.shared.play(.success) }
        }
    }
}
