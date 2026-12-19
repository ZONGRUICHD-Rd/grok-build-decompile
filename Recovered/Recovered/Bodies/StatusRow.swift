// PullRequestReview.StatusRow / Body 0x4c636ec / getter 0x101826744 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected467 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(HStack(alignment: .center, spacing: 10.0) {
            n4(c)
            n5(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n7(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("StatusRow.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview467: PreviewProvider {
    static var previews: some View {
        Projection().start("StatusRow")
    }
}
#endif
