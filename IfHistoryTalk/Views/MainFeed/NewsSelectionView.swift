import SwiftUI

/// [상세 뉴스 선택 화면]
/// 선택한 시대(삼국, 고려, 조선)에 속한 구체적인 뉴스 목록을 보여줍니다.
struct NewsSelectionView: View {
    let eraTitle: String    // 선택한 시대 제목
    let newsList: [String]  // 해당 시대의 뉴스 목록
    
    var body: some View {
        ZStack {
            // 배경색 (다크 테마)
            Color(red: 0.05, green: 0.07, blue: 0.12)
                .ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 15) {
                    // 상단 안내 문구
                    Text("\(eraTitle) 주요 소식")
                        .font(.title2)
                        .bold()
                        .foregroundColor(.white)
                        .padding(.top, 30)
                        .padding(.bottom, 10)
                    
                    // 뉴스 목록 버튼들
                    ForEach(newsList, id: \.self) { newsName in
                        // [수정] 조선 건국 뉴스 클릭 시 상세 화면으로 이동하도록 NavigationLink 연결
                        if newsName == "조선 건국 뉴스" {
                            NavigationLink(destination: NewsDetailView(
                                postId: "joseon_01",
                                title: "[속보] \"결국 성(姓)이 바뀌었다\"... 이성계, 수창궁에서 보위 등극",
                                subTitle: "[정치] 474년 고려 왕조 마감... 새 나라 국호는 '조선' 유력",
                                content: "오늘 오전, 이성계 장군이 공양왕으로부터 국새를 넘겨받고 수창궁에서 즉위식을 거행했습니다. 위화도 회군 이후 약 4년 만에 벌어진 전격적인 왕조 교체입니다.\n\n이성계 장군은 즉위 일성으로 \"민심을 받들어 도탄에 빠진 백성을 구하겠다\"고 천명했습니다. 한편, 끝까지 반대하던 정몽주 등 온건파 사대부들이 제거된 후 벌어진 이번 등극에 대해 개경 도성의 분위기는 폭풍전야와 같은 긴장감이 흐르고 있습니다.",
                                author: "개경 취재팀",
                                date: "1392-07-17"
                            )) {
                                newsItemRow(name: newsName, date: "서기 1392년 7월 17일")
                            }
                            .simultaneousGesture(TapGesture().onEnded {
                                print("🚩 로그: 조선 건국 뉴스 클릭됨 - 상세 페이지로 이동합니다.")
                            })
                        } else {
                            // 다른 뉴스들은 일단 버튼 클릭 로그만 남김
                            Button(action: {
                                print("🚩 로그: \(newsName) 선택됨")
                                HapticManager.shared.play(.selection)
                            }) {
                                newsItemRow(name: newsName, date: newsName == "고려 건국 뉴스" ? "서기 918년 6월 15일" : nil)
                            }
                        }
                    }
                    
                    Spacer()
                }
                .padding(.horizontal, 20)
            }
        }
        .navigationBarTitleDisplayMode(.inline)
    }
    
    /// 뉴스 항목 한 줄의 모양을 정의합니다.
    func newsItemRow(name: String, date: String?) -> some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(name)
                    .fontWeight(.bold)
                    .font(.headline)
                
                if let date = date {
                    Text(date)
                        .font(.caption)
                        .foregroundColor(.orange.opacity(0.8))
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
        .background(Color.white.opacity(0.08))
        .cornerRadius(15)
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.white.opacity(0.2), lineWidth: 0.5)
        )
    }
}
