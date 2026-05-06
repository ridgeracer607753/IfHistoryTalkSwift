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
                ScrollView {
                    LazyVStack(spacing: 16) {
                        ForEach(viewModel.newsPosts) { post in
                            NewsCardView(post: post)
                        }
                    }
                    .padding()
                }
                
                // [가운데 시작 버튼]
                // 화면 중앙에 강조된 버튼을 배치하며, 클릭 시 시대 선택 화면으로 이동합니다.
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
                    // NavigationLink 클릭 시 진동을 느끼고 싶다면 터치 시점에 실행되도록 구현합니다.
                    .simultaneousGesture(TapGesture().onEnded {
                        HapticManager.shared.play(.selection)
                    })
                    Spacer()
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
}

struct MainFeedView_Previews: PreviewProvider {
    static var previews: some View {
        MainFeedView()
    }
}
