// PullRequestReview.NativeDiffRenderer / Body 0x4c48bc2 / getter 0x10175ef64 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected440 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("NativeDiffFileView", slots: [])
    }
}

#if DEBUG
struct BodyPreview440: PreviewProvider {
    static var previews: some View {
        Projection().start("NativeDiffRenderer")
    }
}
#endif
