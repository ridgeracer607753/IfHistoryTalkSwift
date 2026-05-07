import SwiftUI

/// [시대 선택 화면]
/// 사용자가 뉴스를 보고 싶은 역사적 시대를 선택하는 화면입니다.
struct CategorySelectionView: View {
    var body: some View {
        ZStack {
            // 배경색 (다크 테마 유지)
            Color(red: 0.05, green: 0.07, blue: 0.12)
                .ignoresSafeArea()
            
            VStack(spacing: 25) {
                Text("관심 있는 시대를 선택해 보세요")
                    .font(.title2)
                    .bold()
                    .foregroundColor(.white)
                    .padding(.bottom, 20)
                
                // [삼국신문]
                NavigationLink(destination: NewsSelectionView(eraTitle: "삼국 게시판", newsList: ["고구려뉴스", "신라뉴스", "백제뉴스"])) {
                    categoryButton(title: "삼국 게시판", icon: "shield.fill", color: .red)
                }
                .simultaneousGesture(TapGesture().onEnded {
                    print("🚩 로그: 삼국 게시판 클릭됨")
                })
                
                // [고려신문]
                NavigationLink(destination: NewsSelectionView(eraTitle: "고려 게시판", newsList: ["고려 건국 뉴스"])) {
                    categoryButton(title: "고려 게시판", icon: "leaf.fill", color: .green)
                }
                .simultaneousGesture(TapGesture().onEnded {
                    print("🚩 로그: 고려 게시판 클릭됨")
                })
                
                // [조선신문]
                NavigationLink(destination: NewsSelectionView(eraTitle: "조선 게시판", newsList: ["조선 건국 뉴스"])) {
                    categoryButton(title: "조선 게시판", icon: "scroll.fill", color: .blue)
                }
                .simultaneousGesture(TapGesture().onEnded {
                    print("🚩 로그: 조선 게시판 클릭됨")
                })
                
                Spacer()
                    .frame(height: 50)
            }
            .padding(.horizontal, 30)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                NavigationLink(destination: SettingsView()) {
                    Image(systemName: "gearshape.fill")
                        .foregroundColor(.white)
                }
            }
        }
    }
    
    /// 카테고리 버튼의 모양만 정의하는 뷰입니다.
    func categoryButton(title: String, icon: String, color: Color) -> some View {
        HStack {
            Image(systemName: icon)
            Text(title)
                .fontWeight(.bold)
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption)
        }
        .font(.title3)
        .foregroundColor(.white)
        .padding(.vertical, 25)
        .padding(.horizontal, 25)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(color.opacity(0.15))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(color.opacity(0.5), lineWidth: 1)
                )
        )
        // 버튼 자체의 햅틱을 별도 관리
        .onAppear {
            print("뷰 로드 완료: \(title) 버튼 준비됨")
        }
    }
}
