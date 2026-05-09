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
                
                ForEach(Era.allCases) { era in
                    NavigationLink(destination: NewsSelectionView(era: era)) {
                        categoryButton(for: era)
                    }
                    .simultaneousGesture(TapGesture().onEnded {
                        print("🚩 로그: \(era.boardTitle) 클릭됨")
                    })
                }
                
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
    func categoryButton(for era: Era) -> some View {
        let config = getEraConfig(for: era)
        
        return HStack {
            Image(systemName: config.icon)
            Text(era.boardTitle)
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
                .fill(config.color.opacity(0.15))
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(config.color.opacity(0.5), lineWidth: 1)
                )
        )
    }
    
    /// 시대별 아이콘과 색상을 반환합니다.
    private func getEraConfig(for era: Era) -> (icon: String, color: Color) {
        switch era {
        case .threeKingdoms: return ("shield.fill", .red)
        case .goryeo: return ("leaf.fill", .green)
        case .joseon: return ("scroll.fill", .blue)
        }
    }
}
