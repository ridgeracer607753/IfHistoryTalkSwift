import SwiftUI

/// [메인 피드 화면]
/// 가운데 시작 버튼과 우상단 설정 버튼이 포함된 메인 화면입니다.
struct MainFeedView: View {
    @StateObject private var viewModel = NewsViewModel()
    
    var body: some View {
        NavigationView {
            ZStack {
                // 배경색 설정 (다크 테마)
                Color(red: 0.05, green: 0.07, blue: 0.12)
                    .ignoresSafeArea()
                
                // 뉴스 리스트 영역
                Group {
                    if viewModel.isLoading {
                        loadingView
                    } else if let errorMessage = viewModel.errorMessage {
                        errorView(message: errorMessage)
                    } else if viewModel.newsPosts.isEmpty {
                        emptyView
                    } else {
                        listView
                    }
                }
                
                // [가운데 시작 버튼] - 데이터가 있을 때만 혹은 항상 보여줄지 결정 (여기선 항상 보여줌)
                if !viewModel.isLoading && viewModel.errorMessage == nil {
                    startButton
                }
            }
            .navigationTitle("If History Talk")
            .toolbar {
                // [우상단 설정 버튼]
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        print("설정 버튼이 눌렸습니다.")
                    }) {
                        Image(systemName: "gearshape.fill")
                            .font(.title3)
                            .foregroundColor(.white)
                    }
                }
            }
            .task {
                await viewModel.loadNews()
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
    
    // MARK: - Subviews
    
    private var loadingView: some View {
        VStack(spacing: 20) {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .blue))
                .scaleEffect(1.5)
            Text("역사 속 가십을 불러오는 중...")
                .foregroundColor(.gray)
                .font(.subheadline)
        }
    }
    
    private func errorView(message: String) -> some View {
        VStack(spacing: 25) {
            Image(systemName: "wifi.exclamationmark")
                .font(.system(size: 60))
                .foregroundColor(.red.opacity(0.8))
            
            VStack(spacing: 10) {
                Text("데이터를 가져오지 못했습니다")
                    .font(.headline)
                    .foregroundColor(.white)
                Text(message)
                    .font(.subheadline)
                    .foregroundColor(.gray)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            Button(action: {
                Task { await viewModel.loadNews() }
            }) {
                Text("다시 시도")
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .padding(.vertical, 12)
                    .padding(.horizontal, 40)
                    .background(Color.blue)
                    .cornerRadius(10)
            }
        }
    }
    
    private var emptyView: some View {
        VStack(spacing: 20) {
            Image(systemName: "doc.text.magnifyingglass")
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.5))
            Text("아직 새로운 역사가 기록되지 않았습니다.")
                .foregroundColor(.gray)
                .font(.subheadline)
        }
    }
    
    private var listView: some View {
        ScrollView {
            LazyVStack(spacing: 16) {
                ForEach(viewModel.newsPosts) { post in
                    NewsCardView(post: post)
                }
            }
            .padding()
            // 아래쪽 시작 버튼과 겹치지 않게 여백 추가
            .padding(.bottom, 100)
        }
    }
    
    private var startButton: some View {
        VStack {
            Spacer()
            NavigationLink(destination: CategorySelectionView()) {
                HStack {
                    Image(systemName: "play.fill")
                    Text("역사 가십 시작하기")
                }
                .font(.headline)
                .foregroundColor(.white)
                .padding(.vertical, 15)
                .padding(.horizontal, 30)
                .background(
                    LinearGradient(gradient: Gradient(colors: [Color.blue, Color.purple]), startPoint: .leading, endPoint: .trailing)
                )
                .cornerRadius(25)
                .shadow(color: .blue.opacity(0.4), radius: 10, x: 0, y: 5)
            }
            .simultaneousGesture(TapGesture().onEnded {
                HapticManager.shared.play(.selection)
            })
            .padding(.bottom, 30)
        }
    }
}

struct MainFeedView_Previews: PreviewProvider {
    static var previews: some View {
        MainFeedView()
    }
}
