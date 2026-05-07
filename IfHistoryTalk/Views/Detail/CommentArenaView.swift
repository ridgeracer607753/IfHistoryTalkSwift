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
                
                if visibleComments.count < allComments.count {
                    ProgressView().scaleEffect(0.7).padding(.leading, 5)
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
        }
        .onAppear {
            print("💬 로그: CommentArenaView가 화면에 나타남 (postId: \(postId))")
        }
        .task { // 진입 시 즉시 실행
            print("💬 로그: CommentArenaView .task 블록 진입")
            await startLiveComments()
        }
        .onChange(of: scenePhase) { oldPhase, newPhase in
            print("💬 로그: ScenePhase 변경됨: \(oldPhase) -> \(newPhase)")
            if newPhase == .active {
                Task {
                    await startLiveComments()
                }
            }
        }
    }
    
    private func startLiveComments() async {
        let currentIndex = manager.getNextIndex(for: postId)
        guard !isSimulating, currentIndex < allComments.count else { return }
        
        print("💬 로그: 실시간 댓글 시뮬레이션 시작 (시작 인덱스: \(currentIndex))")
        isSimulating = true
        
        for i in currentIndex..<allComments.count {
            // 작업이 취소되었는지 확인
            if Task.isCancelled { 
                print("💬 로그: 댓글 시뮬레이션 취소됨")
                isSimulating = false
                return 
            }
            
            // 처음 들어왔을 때 이미 보여준 댓글이 있다면 지연 없이 표시
            if i > currentIndex {
                let delay = Double.random(in: 0.3...0.8)
                try? await Task.sleep(nanoseconds: UInt64(delay * 1_000_000_000))
            }
            
            // UI 업데이트는 메인 액터에서 수행
            await MainActor.run {
                var currentVisible = manager.getVisibleComments(for: postId)
                currentVisible.append(allComments[i])
                manager.updateState(for: postId, comments: currentVisible, nextIndex: i + 1)
                
                print("💬 로그: 댓글 추가됨 (\(i + 1)/\(allComments.count))")
                HapticManager.shared.play(.success)
            }
        }
        
        print("💬 로그: 모든 댓글 노출 완료")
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
        .background(comment.isReply ? inkColor.opacity(0.02) : inkColor.opacity(0.05))
        .cornerRadius(12)
        .padding(.leading, comment.isReply ? 30 : 0) // 대댓글 들여쓰기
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
