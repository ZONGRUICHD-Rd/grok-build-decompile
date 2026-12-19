// PullRequestReview.OversizedDiffBody / Body 0x4c4d686 / getter 0x1017bf5e0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected454 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).frame(height: 80.0, alignment: .center))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n4(c)
            n5(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.candidate("Diff too large to display, ", "Text")
    }
}

#if DEBUG
struct BodyPreview454: PreviewProvider {
    static var previews: some View {
        Projection().start("OversizedDiffBody")
    }
}
#endif
