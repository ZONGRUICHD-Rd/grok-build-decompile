// PullRequestReview.ReviewBranchMetadataView / Body 0x4c4de9c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected456 {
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
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n9(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("ReviewBranchMetadataView.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Group {
            n11(c)
            n14(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview456: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewBranchMetadataView")
    }
}
#endif
