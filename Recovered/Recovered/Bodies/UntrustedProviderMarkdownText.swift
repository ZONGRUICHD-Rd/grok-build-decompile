// PullRequestReview.UntrustedProviderMarkdownText / Body 0x4c4454e / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected449 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("ConfirmUntrustedMarkdownLinksModifier", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
}

#if DEBUG
struct BodyPreview449: PreviewProvider {
    static var previews: some View {
        Projection().start("UntrustedProviderMarkdownText")
    }
}
#endif
