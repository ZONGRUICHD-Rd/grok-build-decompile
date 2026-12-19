// PullRequestReview.ReviewHeader / Body 0x4c4dd94 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected455 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n20(c)
            n24(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ReviewHeader.2", true) ? n3(c) : n13(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n4(c)
            n6(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ReviewHeader.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("StatusPill", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n11(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ReviewHeader.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n15(c)
            n17(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("ReviewHeader.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("StatusPill", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).fixedSize())
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("ReviewHeader.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).padding())
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("ReviewBranchMetadataView", slots: [])
    }
}

#if DEBUG
struct BodyPreview455: PreviewProvider {
    static var previews: some View {
        Projection().start("ReviewHeader")
    }
}
#endif
