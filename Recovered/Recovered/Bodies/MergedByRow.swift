// PullRequestReview.MergedByRow / Body 0x4c63772 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected469 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
}

#if DEBUG
struct BodyPreview469: PreviewProvider {
    static var previews: some View {
        Projection().start("MergedByRow")
    }
}
#endif
