import UIKit
import SwiftUI

/// [메인 엔트리 뷰 컨트롤러]
/// 스토리보드 프로젝트에서 첫 화면을 담당하며, SwiftUI 화면들을 순서대로 보여줍니다.
class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        // 1. 처음에는 스플래시 화면(SplashView)을 보여줍니다.
        showSwiftUIView(SplashView())
        
        // 2. 3초 뒤에 메인 뉴스 피드(MainFeedView)로 화면을 전환합니다.
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            // 전환 시 부드러운 애니메이션 효과를 줍니다.
            UIView.transition(with: self.view, duration: 0.5, options: .transitionCrossDissolve, animations: {
                self.showSwiftUIView(MainFeedView())
            }, completion: nil)
        }
    }

    /// SwiftUI 뷰를 현재 뷰 컨트롤러 안에 꽉 채워서 보여주는 함수입니다.
    private func showSwiftUIView<Content: View>(_ swiftUIView: Content) {
        // 이전의 SwiftUI 뷰가 있다면 제거합니다.
        self.children.forEach {
            $0.willMove(toParent: nil)
            $0.view.removeFromSuperview()
            $0.removeFromParent()
        }
        
        let hostingController = UIHostingController(rootView: swiftUIView)
        
        addChild(hostingController)
        view.addSubview(hostingController.view)
        
        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            hostingController.view.topAnchor.constraint(equalTo: view.topAnchor),
            hostingController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hostingController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            hostingController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
        
        hostingController.didMove(toParent: self)
    }
}
