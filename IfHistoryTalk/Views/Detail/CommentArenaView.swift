import SwiftUI

/// [실시간 댓글창 화면 - 화선지 테마 적용]
struct CommentArenaView: View {
    let postId: String
    @Environment(\.scenePhase) private var scenePhase
    @ObservedObject private var manager = CommentManager.shared
    
    @State private var isSimulating = false
    
    private var allComments: [HistoricalComment] {
        CommentService.shared.getComments(for: postId)
    }
    
    // 화선지 테마용 색상
    let inkColor = Color(red: 0.12, green: 0.12, blue: 0.12)
    
    var body: some View {
        let visibleComments = manager.getVisibleComments(for: postId)
        
        VStack(alignment: .leading, spacing: 16) {
            // [헤더 영역]
            HStack {
                Image(systemName: "bubble.left.and.bubble.right.fill")
                Text("조선찌라시 독자 반응 (\(visibleComments.count))")
                    .fontWeight(.bold)
                
                if visibleComments.count < allComments.count && isSimulating {
                    ProgressView().scaleEffect(0.7).padding(.leading, 5)
                }
                
                Spacer()
                
                // 다시보기 버튼 (초기화용 - 테스트 편의성)
                Button(action: {
                    manager.updateState(for: postId, comments: [], nextIndex: 0)
                    Task { await startLiveComments() }
                }) {
                    Image(systemName: "arrow.clockwise")
                        .font(.system(size: 12))
                        .foregroundColor(inkColor.opacity(0.4))
                }
            }
            .font(.headline)
            .foregroundColor(inkColor)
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
            
            // [댓글 입력창]
            commentInputSection()
        }
        .onAppear {
            print("💬 로그: CommentArenaView가 화면에 나타남 (postId: \(postId))")
        }
        .task { // 진입 시 즉시 실행
            print("💬 로그: CommentArenaView .task 블록 진입")
            await startLiveComments()
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            if newPhase == .active {
                Task {
                    await startLiveComments()
                }
            }
        }
    }
    
    @State private var userNickname = "익명유생"
    @State private var userCommentText = ""
    
    private func commentInputSection() -> some View {
        VStack(spacing: 10) {
            HStack(spacing: 10) {
                TextField("닉네임", text: $userNickname)
                    .font(.system(size: 13, weight: .bold))
                    .padding(8)
                    .background(inkColor.opacity(0.05))
                    .cornerRadius(8)
                    .frame(width: 80)
                
                TextField("역사적 드립을 날려보시오...", text: $userCommentText)
                    .font(.system(size: 14))
                    .padding(8)
                    .background(inkColor.opacity(0.05))
                    .cornerRadius(8)
                
                Button(action: {
                    submitComment()
                }) {
                    Image(systemName: "paperplane.fill")
                        .foregroundColor(.white)
                        .padding(10)
                        .background(userCommentText.isEmpty ? Color.gray : Color.blue)
                        .clipShape(Circle())
                }
                .disabled(userCommentText.isEmpty)
            }
            .padding(.horizontal)
            .padding(.bottom, 20)
        }
    }
    
    private func submitComment() {
        guard !userCommentText.isEmpty else { return }
        
        let newComment = HistoricalComment(
            nickname: userNickname,
            job: "독자",
            content: userCommentText,
            reaction: "선언"
        )
        
        withAnimation(.spring()) {
            manager.addUserComment(for: postId, comment: newComment)
        }
        
        userCommentText = ""
        HapticManager.shared.play(.success)
        
        // 키보드 내리기
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
    
    private func startLiveComments() async {
        let currentIndex = manager.getNextIndex(for: postId)
        guard !isSimulating, currentIndex < allComments.count else { return }
        
        isSimulating = true
        
        for i in currentIndex..<allComments.count {
            if Task.isCancelled { 
                isSimulating = false
                return 
            }
            
            // 이미 불러온 댓글이 있는 상태에서 추가로 불러올 때만 지연
            if i > currentIndex {
//                let delay = Double.random(in: 1.0...2.5) // 좀 더 현실적인 속도로 조정
                let delay = 0.5
                try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
            }
            
            await MainActor.run {
                var currentVisible = manager.getVisibleComments(for: postId)
                // 만약 유저가 단 댓글이 이미 있다면, 시뮬레이션 댓글을 그 사이에 끼워넣거나 끝에 붙임
                // 여기서는 간단히 끝에 붙이되, index를 관리함
                currentVisible.append(allComments[i])
                manager.updateState(for: postId, comments: currentVisible, nextIndex: i + 1)
                
                HapticManager.shared.play(.selection)
            }
        }
        
        isSimulating = false
    }
    
    private func commentRow(_ comment: HistoricalComment) -> some View {
        HStack(alignment: .top, spacing: 10) {
            // 대댓글 아이콘
            if comment.isReply {
                Image(systemName: "arrow.turn.down.right")
                    .font(.system(size: 12))
                    .foregroundColor(inkColor.opacity(0.3))
                    .padding(.top, 5)
            }
            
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
        }
        .padding(15)
        .background(comment.isReply ? inkColor.opacity(0.02) : (comment.job == "독자" ? Color.blue.opacity(0.05) : inkColor.opacity(0.05)))
        .cornerRadius(12)
        .padding(.leading, comment.isReply ? 30 : 0)
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(comment.job == "독자" ? Color.blue.opacity(0.3) : inkColor.opacity(0.1), lineWidth: 0.5)
        )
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
