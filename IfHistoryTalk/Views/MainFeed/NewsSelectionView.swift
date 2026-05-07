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
                        if newsName == "조선 건국 뉴스" {
                            NavigationLink(destination: NewsBoardListView(
                                postId: "joseon_01",
                                mainTitle: "[속보] 이성계 장군, 수창궁에서 즉위... 조선 건국",
                                detailTitle: "[속보] \"결국 성(姓)이 바뀌었다\"... 이성계, 수창궁에서 보위 등극",
                                subTitle: "[정치] 474년 고려 왕조 마감... 새 나라 국호는 '조선' 유력",
                                content: "오늘 오전, 이성계 장군이 공양왕으로부터 국새를 넘겨받고 수창궁에서 즉위식을 거행했습니다. 위화도 회군 이후 약 4년 만에 벌어진 전격적인 왕조 교체입니다.",
                                author: "개경 취재팀",
                                date: "1392-07-17"
                            )) {
                                newsItemRow(name: "????????", date: "서기 1392년 7월 17일")
                            }
                            .simultaneousGesture(TapGesture().onEnded {
                                print("🚩 로그: 조선 건국 뉴스 클릭됨 - 게시판 리스트로 이동합니다.")
                            })
                        } else {
                            NavigationLink(destination: NewsBoardListView(
                                postId: "goryeo_01",
                                mainTitle: "[특보] 왕건, 국호 '고려' 선포 및 즉위",
                                detailTitle: "[특보] 송악의 용, 새 시대를 열다",
                                subTitle: "[정치] 궁예 축출... 왕건, 보위에 오르다",
                                content: "궁예의 실정으로 도탄에 빠졌던 민심이 왕건 장군을 향했습니다. 새로운 나라 '고려'의 탄생입니다.",
                                author: "송악 취재팀",
                                date: "0918-06-15"
                            )) {
                                newsItemRow(name: "????????", date: newsName == "고려 건국 뉴스" ? "서기 918년 6월 15일" : nil)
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
        HStack(spacing: 15) {
            // [앞] 날짜 표시
            if let date = date {
                Text(date)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundColor(.orange.opacity(0.9))
                    .frame(width: 130, alignment: .leading)
            }
            
            // [뒤] 제목(????) 표시
            Text(name)
                .fontWeight(.bold)
                .font(.system(size: 16))
                .foregroundColor(.white)
            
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
