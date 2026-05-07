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
                            let joseonPosts = [
                                BoardPost(
                                    id: "joseon_01",
                                    boardTitle: "[속보] 이성계 장군, 수창궁에서 즉위... 조선 건국",
                                    detailTitle: "[속보] \"결국 성(姓)이 바뀌었다\"... 이성계, 수창궁에서 보위 등극",
                                    content: "오늘 오전, 이성계 장군이 공양왕으로부터 국새를 넘겨받고 수창궁에서 즉위식을 거행했습니다. 위화도 회군 이후 약 4년 만에 벌어진 전격적인 왕조 교체입니다.",
                                    nickname: "개경핵인싸",
                                    level: 6,
                                    posterComment: "어 이거 저번에 있었던 일 아냐?\n----> 또 같은 일이 벌어짐",
                                    date: "2시간 전"
                                ),
                                BoardPost(
                                    id: "joseon_drip_01",
                                    boardTitle: "님들 이번에 국호 바뀐거 ㅋㅋㅋ 조선이 뭐임??",
                                    detailTitle: "님들 이번에 국호 바뀐거 ㅋㅋㅋ 조선이 뭐임??",
                                    content: "아니 자고 일어났더니 갑자기 조선인이래 ㅋㅋㅋㅋ 어이없네. 이씨 성 가진 사람이 왕 된다더니 진짜였음... 이제 이씨 아니면 명함도 못 내미냐? ㅋㅋㅋㅋㅋ",
                                    nickname: "한양불주먹",
                                    level: 12,
                                    posterComment: "야... 고려 500년 선배님들 보고 계십니까? (감동주의)",
                                    date: "1시간 전"
                                ),
                                BoardPost(
                                    id: "joseon_nct_01",
                                    boardTitle: "와... 궁궐 축하공연 NCT 온다는데 실화냐??",
                                    detailTitle: "와... 궁궐 축하공연 NCT 온다는데 실화냐??",
                                    content: "수창궁 앞에서 무료 공연한다는데 벌써부터 자리 잡은 사람들 많음 ㅋㅋㅋ '영웅' 부른다는데 한복 입고 추려나? 벌써부터 가슴이 웅장해진다. 이성계 장군님 인맥 무엇? 이번에 새로 데뷔한 '조선 보이즈'라는데??",
                                    nickname: "수창궁1열시즈니",
                                    level: 25,
                                    posterComment: "시즈니들아 빨리 수창궁으로 집합해라 ㄷㄷ 라인업 미쳤음",
                                    date: "30분 전"
                                )
                            ]
                            
                            NavigationLink(destination: NewsBoardListView(posts: joseonPosts)) {
                                // 제목을 ????로 가림
                                newsItemRow(name: "????????", date: "서기 1392년 7월 17일")
                            }
                            .simultaneousGesture(TapGesture().onEnded {
                                print("🚩 로그: 조선 건국 뉴스 클릭됨 - 게시판 리스트로 이동합니다.")
                            })
                        } else {
                            let goryeoPosts = [
                                BoardPost(
                                    id: "goryeo_01",
                                    boardTitle: "[특보] 왕건, 국호 '고려' 선포 및 즉위",
                                    detailTitle: "[특보] 송악의 용, 새 시대를 열다",
                                    content: "궁예의 실정으로 도탄에 빠졌던 민심이 왕건 장군을 향했습니다. 새로운 나라 '고려'의 탄생입니다.",
                                    nickname: "송악선비",
                                    level: 3,
                                    posterComment: "궁예 드디어 갔네 ㅋㅋㅋ 이제 진짜 태평성대 시작이냐?",
                                    date: "5시간 전"
                                )
                            ]
                            
                            NavigationLink(destination: NewsBoardListView(posts: goryeoPosts)) {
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
