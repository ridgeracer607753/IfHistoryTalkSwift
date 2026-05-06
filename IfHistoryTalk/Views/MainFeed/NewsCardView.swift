import SwiftUI

struct NewsCardView: View {
    let post: NewsPost
    var body: some View {
        Text(post.title)
    }
}
