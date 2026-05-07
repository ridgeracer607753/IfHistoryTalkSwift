import SwiftUI

/// [상세 뉴스 선택 화면]
/// 선택한 시대(삼국, 고려, 조선)에 속한 구체적인 뉴스 목록을 보여줍니다.
struct NewsSelectionView: View {
    let eraTitle: String    // 선택한 시대 제목
    @State private var dynamicNewsList: [String] // 동적으로 변하는 뉴스 목록
    
    @ObservedObject private var progressManager = NewsProgressManager.shared
    
    init(eraTitle: String, newsList: [String]) {
        self.eraTitle = eraTitle
        self._dynamicNewsList = State(initialValue: newsList)
    }
    
    var body: some View {
        ZStack {
            // 배경색 (다크 테마)
            Color(red: 0.05, green: 0.07, blue: 0.12)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 15) {
                    // 상단 안내 문구
                    Text("\(eraTitle)")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.top, 30)
                        .padding(.bottom, 10)
                    
                    // 뉴스 목록 버튼들 (애니메이션 적용)
                    ForEach(dynamicNewsList, id: \.self) { newsName in
                        let boardData = getBoardData(for: newsName)
                        let isAllVisited = progressManager.isAllVisited(postIds: boardData.posts.map { $0.id })
                        
                        NavigationLink(destination: NewsBoardListView(posts: boardData.posts)) {
                            NewsQuizRow(boardData: boardData, isAllVisited: isAllVisited)
                        }
                        .transition(.asymmetric(
                            insertion: .scale(scale: 0.8).combined(with: .move(edge: .top)).combined(with: .opacity),
                            removal: .opacity
                        ))
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            checkAndAddNewEras()
        }
    }
    
    /// 특정 조건 충족 시 새로운 시대(뉴스)를 목록에 추가합니다.
    private func checkAndAddNewEras() {
        // 조선 게시판이고, 조선 건국 뉴스를 다 읽었다면
        if eraTitle == "조선 게시판" {
            let foundingPosts = getBoardData(for: "조선 건국 뉴스").posts
            if progressManager.isAllVisited(postIds: foundingPosts.map { $0.id }) {
                // 이미 해금된 상태라면, 해금 애니메이션(약 1.5초)이 끝난 후에 새로운 버튼을 등장시킴
                if !dynamicNewsList.contains("제1차 왕자의 난 뉴스") {
                    // 2.0초 지연 후 새로운 시대 등장 (해금 효과와 겹치지 않게)
                    DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                        withAnimation(.spring(response: 0.8, dampingFraction: 0.5, blendDuration: 1.0)) {
                            dynamicNewsList.insert("제1차 왕자의 난 뉴스", at: 0)
                        }
                        
                        // 새로운 사건 등장 햅틱 (약간 강하게)
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                            HapticManager.shared.play(.success)
                        }
                    }
                }
            }
        }
    }
    
    /// 각 뉴스 항목에 맞는 데이터(게시글 목록, 공개될 제목, 날짜)를 반환합니다.
    private func getBoardData(for name: String) -> (posts: [BoardPost], revealedTitle: String, date: String?) {
        switch name {
        case "제1차 왕자의 난 뉴스":
            let posts = [
                BoardPost(id: "prince_01", boardTitle: "[특보] 방원, 군사 일으켜 정도전·남은 일파 숙청", detailTitle: "[특보] 불타는 개경... 이방원, '정사지변' 전격 단행", content: "오늘 밤, 정안군 이방원이 사병을 동원해 남은의 첩실 집을 습격했습니다. 그곳에 모여있던 정도전, 남은 등 세자 방석의 지지 세력들이 모두 제거되었습니다.", nickname: "개경목격자", level: 15, posterComment: "와 진짜 터졌네... 방원 형님 무섭다", date: "방금 전"),
                BoardPost(id: "prince_02", boardTitle: "세자 방석이랑 방번이도 죽었다는데 실화냐??", detailTitle: "세자 방석이랑 방번이도 죽었다는데 실화냐??", content: "방금 들어온 소식인데, 이방원이 자기 배다른 동생들인 세자 방석이랑 방번이도 살려두지 않았대요. 조선 왕실 잔혹사 시작인가요...", nickname: "한양정치판", level: 8, posterComment: "동생들까지... 이건 좀 심한데", date: "10분 전")
            ]
            return (posts, "제1차 왕자의난", "서기 1398년 8월 26일")

        case "조선 건국 뉴스":
            let posts = [
                BoardPost(id: "joseon_01", boardTitle: "[속보] 이성계 장군, 수창궁에서 즉위... 조선 건국", detailTitle: "[속보] \"결국 성(姓)이 바뀌었다\"... 이성계, 수창궁에서 보위 등극", content: "오늘 오전, 이성계 장군이 공양왕으로부터 국새를 넘겨받고 수창궁에서 즉위식을 거행했습니다. 위화도 회군 이후 약 4년 만에 벌어진 전격적인 왕조 교체입니다.", nickname: "개경핵인싸", level: 6, posterComment: "어 이거 저번에 있었던 일 아냐?", date: "2시간 전"),
                BoardPost(id: "joseon_drip_01", boardTitle: "님들 이번에 국호 바뀐거 ㅋㅋㅋ 조선이 뭐임??", detailTitle: "님들 이번에 국호 바뀐거 ㅋㅋㅋ 조선이 뭐임??", content: "아니 자고 일어났더니 갑자기 조선인이래 ㅋㅋㅋㅋ 어이없네. 이씨 성 가진 사람이 왕 된다더니 진짜였음...", nickname: "한양불주먹", level: 12, posterComment: "야... 고려 500년 선배님들 보고 계십니까?", date: "1시간 전"),
                BoardPost(id: "joseon_nct_01", boardTitle: "와... 궁궐 축하공연 NCT 온다는데 실화냐??", detailTitle: "와... 궁궐 축하공연 NCT 온다는데 실화냐??", content: "수창궁 앞에서 무료 공연한다는데 벌써부터 자리 잡은 사람들 많음 ㅋㅋㅋ '영웅' 부른다는데 한복 입고 추려나?", nickname: "수창궁1열시즈니", level: 25, posterComment: "시즈니들아 빨리 수창궁으로 집합해라", date: "30분 전")
            ]
            return (posts, "조선건국", "서기 1392년 7월 17일")
            
        case "고려 건국 뉴스":
            let posts = [
                BoardPost(id: "goryeo_01", boardTitle: "[특보] 왕건, 국호 '고려' 선포 및 즉위", detailTitle: "[특보] 송악의 용, 새 시대를 열다", content: "궁예의 실정으로 도탄에 빠졌던 민심이 왕건 장군을 향했습니다. 새로운 나라 '고려'의 탄생입니다.", nickname: "송악선비", level: 3, posterComment: "궁예 드디어 갔네 ㅋㅋㅋ", date: "5시간 전")
            ]
            return (posts, "고려건국", "서기 918년 6월 15일")
            
        case "고구려뉴스":
            let posts = [BoardPost(id: "koguryo_01", boardTitle: "주몽, 졸본에 도읍 정하고 고구려 건국", detailTitle: "활 잘 쏘는 주몽, 새 나라 세우다", content: "부여에서 내려온 주몽이 졸본 지역에 고구려를 세웠습니다.", nickname: "햇살맨", level: 5, posterComment: "활 쏘는 거 실화냐? ㄷㄷ", date: "어제")]
            return (posts, "고구려건국", "기원전 37년")
            
        case "백제뉴스":
            let posts = [BoardPost(id: "baekje_01", boardTitle: "온조, 한강 유역에 위례성 쌓고 백제 건국", detailTitle: "비류 형님 대신 한강으로!", content: "주몽의 아들 온조가 남쪽으로 내려와 한강 근처에 나라를 세웠습니다.", nickname: "강바람", level: 4, posterComment: "한강 뷰 맛집이네 ㅋㅋㅋ", date: "어제")]
            return (posts, "백제건국", "기원전 18년")
            
        case "신라뉴스":
            let posts = [BoardPost(id: "silla_01", boardTitle: "박혁거세, 알에서 깨어나 신라 건국", detailTitle: "나정 곁에서 발견된 황금 알", content: "여섯 촌장들이 모여 박혁거세를 왕으로 추대했습니다.", nickname: "계란광", level: 8, posterComment: "알에서 사람이? ㅋㅋㅋ 주작 아님?", date: "어제")]
            return (posts, "신라건국", "기원전 57년")
            
        default:
            return ([], "알 수 없음", nil)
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
                startRevealAnimation()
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
        // 이미 해금된 상태라도 매번 진입 시 화려하게 보여줌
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
