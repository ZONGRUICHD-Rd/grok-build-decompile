// PullRequestReview.ApprovalRequirementRow / Body 0x4c63800 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected475 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ContainedIcon", slots: [])
    }
}

#if DEBUG
struct BodyPreview475: PreviewProvider {
    static var previews: some View {
        Projection().start("ApprovalRequirementRow")
    }
}
#endif
