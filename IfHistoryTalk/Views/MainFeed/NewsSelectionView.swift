import SwiftUI

/// [상세 뉴스 선택 화면]
/// 선택한 시대(삼국, 고려, 조선)에 속한 구체적인 뉴스 목록을 보여줍니다.
struct NewsSelectionView: View {
    let era: Era    // 선택한 시대
    @State private var dynamicNewsList: [HistoryTopic] // 동적으로 변하는 뉴스 목록
    
    @ObservedObject private var progressManager = NewsProgressManager.shared
    @State private var topicsData: [HistoryTopic: (posts: [BoardPost], revealedTitle: String, date: String?)] = [:]
    
    init(era: Era) {
        self.era = era
        self._dynamicNewsList = State(initialValue: era.defaultNewsList)
    }
    
    var body: some View {
        ZStack {
            // 배경색 (다크 테마)
            Color(red: 0.05, green: 0.07, blue: 0.12)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 15) {
                    // 상단 안내 문구
                    Text("\(era.boardTitle)")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.top, 30)
                        .padding(.bottom, 10)
                    
                    // 뉴스 목록 버튼들 (애니메이션 적용)
                    ForEach(dynamicNewsList) { topic in
                        if let boardData = topicsData[topic] {
                            let isAllVisited = progressManager.isAllVisited(postIds: boardData.posts.map { $0.id })
                            
                            NavigationLink(destination: NewsBoardListView(posts: boardData.posts)) {
                                NewsQuizRow(boardData: boardData, isAllVisited: isAllVisited)
                            }
                            .transition(.asymmetric(
                                insertion: .scale(scale: 0.8).combined(with: .move(edge: .top)).combined(with: .opacity),
                                removal: .opacity
                            ))
                        } else {
                            // 로딩 중 플레이스홀더
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.white.opacity(0.05))
                                .frame(height: 80)
                                .overlay(ProgressView().tint(.white))
                        }
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .task {
            await loadInitialData()
            await checkAndAddNewEras()
        }
    }
    
    /// 초기 데이터 로드
    private func loadInitialData() async {
        for topic in dynamicNewsList {
            if topicsData[topic] == nil {
                if let data = try? await HistoryContentProvider.shared.fetchBoardData(for: topic) {
                    topicsData[topic] = data
                }
            }
        }
    }
    
    /// 특정 조건 충족 시 새로운 시대(뉴스)를 목록에 추가합니다.
    private func checkAndAddNewEras() async {
        // 조선 게시판이고, 조선 건국 뉴스를 다 읽었다면
        if era == .joseon {
            guard let foundingData = topicsData[.joseonFounding] else { return }
            let foundingPosts = foundingData.posts
            
            if progressManager.isAllVisited(postIds: foundingPosts.map { $0.id }) {
                // 이미 해금된 상태라면
                if !dynamicNewsList.contains(.princeRebellion1) {
                    // 새로운 주제 데이터 미리 가져오기
                    if topicsData[.princeRebellion1] == nil {
                        if let data = try? await HistoryContentProvider.shared.fetchBoardData(for: .princeRebellion1) {
                            topicsData[.princeRebellion1] = data
                        }
                    }

                    if progressManager.isAlreadyRevealed(title: foundingData.revealedTitle) {
                        // 과거에 이미 해금 애니메이션을 봤다면, 지연 없이 즉시 목록에 추가 (애니메이션 최소화)
                        dynamicNewsList.insert(.princeRebellion1, at: 0)
                    } else {
                        // 이번에 처음 해금되는 것이라면, 해금 애니메이션(약 1.5초)이 끝난 후에 새로운 버튼을 등장시킴
                        try? await Task.sleep(nanoseconds: 2_000_000_000)
                        
                        withAnimation(.spring(response: 0.8, dampingFraction: 0.5, blendDuration: 1.0)) {
                            dynamicNewsList.insert(.princeRebellion1, at: 0)
                        }
                        
                        // 새로운 사건 등장 햅틱 (약간 강하게)
                        try? await Task.sleep(nanoseconds: 100_000_000)
                        HapticManager.shared.play(.success)
                    }
                }
            }
        }
    }
}



/// [뉴스 퀴즈 항목 뷰]
/// 해금 여부에 따라 제목을 가리거나 애니메이션과 함께 공개합니다.
struct NewsQuizRow: View {
    let boardData: (posts: [BoardPost], revealedTitle: String, date: String?)
    let isAllVisited: Bool
    
    @State private var displayedTitle: String = "?????"
    @State private var isRevealed: Bool = false
    @State private var scale: CGFloat = 1.0
    @State private var glowOpacity: Double = 0.0
    @State private var blurRadius: CGFloat = 5.0
    @State private var shineOffset: CGFloat = -1.0
    @State private var borderWidth: CGFloat = 0.5
    
    var body: some View {
        HStack(spacing: 15) {
            // [앞] 날짜 표시
            if let date = boardData.date {
                Text(date)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.orange.opacity(0.9))
                    .frame(width: 130, alignment: .leading)
            }
            
            // [뒤] 제목 표시 (애니메이션 적용)
            ZStack(alignment: .leading) {
                Text(displayedTitle)
                    .fontWeight(.bold)
                    .font(.system(size: 16))
                    .foregroundColor(isRevealed ? .white : .white.opacity(0.4))
                    .blur(radius: isRevealed ? 0 : blurRadius)
                    .scaleEffect(scale)
                
                // 해금 시 반짝이는 효과 (Glow)
                if isRevealed {
                    Text(displayedTitle)
                        .fontWeight(.bold)
                        .font(.system(size: 16))
                        .foregroundColor(.yellow)
                        .opacity(glowOpacity)
                        .blur(radius: 4)
                        .scaleEffect(scale)
                }
            }
            
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption2)
                .foregroundColor(.gray)
        }
        .foregroundColor(.white)
        .padding(.vertical, 20)
        .padding(.horizontal, 25)
        .frame(maxWidth: .infinity)
        .background(
            ZStack {
                Color.white.opacity(0.08)
                if isRevealed {
                    // 해금 시 배경 불빛 효과
                    RoundedRectangle(cornerRadius: 15)
                        .fill(
                            RadialGradient(gradient: Gradient(colors: [Color.yellow.opacity(0.15), Color.clear]), center: .center, startRadius: 0, endRadius: 100)
                        )
                    
                    // 빛이 지나가는 효과 (Shine Sweep)
                    GeometryReader { geo in
                        LinearGradient(
                            gradient: Gradient(colors: [.clear, .white.opacity(0.3), .clear]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                        .offset(x: shineOffset * geo.size.width)
                        .clipped()
                    }
                }
            }
        )
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(isRevealed ? Color.yellow.opacity(0.6) : Color.white.opacity(0.2), lineWidth: borderWidth)
        )
        .onAppear {
            if isAllVisited {
                // 이미 해금 애니메이션을 본 적이 있는지 확인
                if NewsProgressManager.shared.isAlreadyRevealed(title: boardData.revealedTitle) {
                    // 이미 봤다면 애니메이션 없이 즉시 공개 상태로 설정
                    displayedTitle = boardData.revealedTitle
                    isRevealed = true
                    blurRadius = 0
                    borderWidth = 1.2
                    scale = 1.0
                } else {
                    // 처음 해금되는 것이라면 애니메이션 실행
                    startRevealAnimation()
                    // 해금 상태 저장
                    NewsProgressManager.shared.markAsRevealed(title: boardData.revealedTitle)
                }
            } else {
                displayedTitle = "?????"
                isRevealed = false
                blurRadius = 5.0
                borderWidth = 0.5
            }
        }
    }
    
    /// 더 화려한 해금 애니메이션 실행 (1초)
    private func startRevealAnimation() {
        // 해금될 때 딱 한 번만 화려하게 보여줌
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            // 1단계: 준비 햅틱
            HapticManager.shared.play(.selection)
            
            // 2단계: 메인 변환 애니메이션 (1.0초)
            withAnimation(.spring(response: 0.8, dampingFraction: 0.6, blendDuration: 1.0)) {
                displayedTitle = boardData.revealedTitle
                isRevealed = true
                scale = 1.25 // 더 웅장하게 확대
                blurRadius = 0
                borderWidth = 2.0
            }
            
            // 3단계: 빛 쓸고 지나가기 및 글로우 효과
            withAnimation(.linear(duration: 0.8)) {
                shineOffset = 1.5
            }
            
            withAnimation(.easeInOut(duration: 0.6).delay(0.2)) {
                glowOpacity = 1.0
            }
            
            // 4단계: 성공 햅틱 피드백 (중간 지점)
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                HapticManager.shared.play(.success)
            }
            
            // 5단계: 원래 크기로 부드럽게 복구
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                withAnimation(.spring(response: 0.5, dampingFraction: 0.8)) {
                    scale = 1.0
                    glowOpacity = 0.0
                    borderWidth = 1.2
                }
            }
        }
    }
}
