import SwiftUI

struct SettingsView: View {
    @ObservedObject private var progressManager = NewsProgressManager.shared
    @State private var isHapticEnabled: Bool = HapticManager.shared.isEnabled
    @State private var isShowingResetAlert = false
    
    var body: some View {
        List {
            Section(header: Text("알림 및 진동").foregroundColor(.gray)) {
                Toggle(isOn: $isHapticEnabled) {
                    HStack {
                        Image(systemName: "hand.tap.fill")
                            .foregroundColor(.orange)
                        Text("햅틱 피드백")
                            .foregroundColor(.white)
                    }
                }
                .listRowBackground(Color.white.opacity(0.05))
                .onChange(of: isHapticEnabled) { newValue in
                    HapticManager.shared.isEnabled = newValue
                }
            }
            
            Section(header: Text("데이터 관리").foregroundColor(.gray)) {
                Button(action: {
                    isShowingResetAlert = true
                }) {
                    HStack {
                        Image(systemName: "trash.fill")
                            .foregroundColor(progressManager.visitedPostIds.isEmpty ? .gray.opacity(0.5) : .red)
                        Text("열람 기록 초기화")
                            .foregroundColor(progressManager.visitedPostIds.isEmpty ? .gray.opacity(0.5) : .red)
                    }
                }
                .listRowBackground(Color.white.opacity(0.05))
                .disabled(progressManager.visitedPostIds.isEmpty)
            }
        }
        .navigationTitle("설정")
        .scrollContentBackground(.hidden)
        .background(Color(red: 0.05, green: 0.07, blue: 0.12))
        .alert(isPresented: $isShowingResetAlert) {
            Alert(
                title: Text("진행 데이터 초기화"),
                message: Text("모든 진행 데이터(뉴스 열람 기록, 댓글 진행 상태)가 삭제되고 처음 상태로 돌아갑니다. 정말 초기화하시겠습니까?"),
                primaryButton: .destructive(Text("초기화")) {
                    NewsProgressManager.shared.resetProgress()
                    HapticManager.shared.play(.success)
                },
                secondaryButton: .cancel(Text("취소"))
            )
        }
    }
}
