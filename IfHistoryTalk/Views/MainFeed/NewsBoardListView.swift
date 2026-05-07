import SwiftUI

/// [게시판 목록 화면]
/// 뉴스를 클릭했을 때 나타나는 중간 단계 화면으로, 게시글 리스트를 보여줍니다.
struct NewsBoardListView: View {
    @ObservedObject private var manager = CommentManager.shared
    @ObservedObject private var progressManager = NewsProgressManager.shared
    let posts: [BoardPost] // 게시글 목록을 주입받음
    
    var body: some View {
        ZStack {
            // 배경색
            Color(red: 0.05, green: 0.07, blue: 0.12).ignoresSafeArea()
            
            VStack(spacing: 0) {
                // 상단 헤더
                HStack {
                    Text("!!!").font(.headline).foregroundColor(.white)
                    Spacer()
                    Image(systemName: "line.3.horizontal.decrease.circle")
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color.white.opacity(0.05))
                
                ScrollView {
                    VStack(spacing: 1) { // 구분선 효과를 위한 간격 1
                        // 주입받은 게시글 목록 표시
                        ForEach(posts) { post in
                            let isRead = progressManager.visitedPostIds.contains(post.id)
                            
                            NavigationLink(destination: NewsDetailView(
                                postId: post.id,
                                title: post.detailTitle,
                                content: post.content,
                                nickname: post.nickname,
                                level: post.level,
                                posterComment: post.posterComment,
                                date: post.date
                            )) {
                                boardRow(title: post.boardTitle, 
                                         commentCount: manager.getNextIndex(for: post.id), 
                                         isRead: isRead,
                                         isPlaceholder: false)
                            }
                        }
                        
                        // 부족한 칸(최대 5칸 기준)을 빈 칸으로 채움
                        ForEach(0..<max(0, 5 - posts.count), id: \.self) { _ in
                            boardRow(title: "", commentCount: 0, isRead: false, isPlaceholder: true)
                        }
                    }
                    .background(Color.gray.opacity(0.2)) // 간격 사이로 보이는 구분선 색상
                }
                
                Spacer()
            }
        }
        .navigationTitle("목록")
        .navigationBarTitleDisplayMode(.inline)
    }
    
    /// 게시판 한 줄 레이아웃
    func boardRow(title: String, commentCount: Int, isRead: Bool, isPlaceholder: Bool) -> some View {
        HStack(spacing: 10) {
            if isPlaceholder {
                Text("아직 작성된 글이 없습니다.")
                    .font(.system(size: 14))
                    .foregroundColor(.gray.opacity(0.3))
            } else {
                // 제목
                Text(title)
                    .font(.system(size: 15, weight: .medium))
                    .foregroundColor(isRead ? .white.opacity(0.4) : .white)
                    .lineLimit(1)
                
                // 댓글 수
                if commentCount > 0 {
                    Text("(\(commentCount))")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.orange.opacity(isRead ? 0.5 : 1.0))
                }
                
                Spacer()
                
                // 조회수/날짜 대신 심플하게 처리
                Text("오늘")
                    .font(.system(size: 11))
                    .foregroundColor(.gray.opacity(0.5))
                
                Image(systemName: "chevron.right")
                    .font(.system(size: 10))
                    .foregroundColor(.gray.opacity(0.3))
            }
            
            if isPlaceholder { Spacer() }
        }
        .padding(.vertical, 18)
        .padding(.horizontal, 20)
        .background(Color(red: 0.05, green: 0.07, blue: 0.12))
    }
}
