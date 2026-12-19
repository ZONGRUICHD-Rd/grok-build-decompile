// PullRequestReview.DiscussionCommentHeader / Body 0x4c43e98 / getter 0x10171b7e0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected419 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.3", true) ? n4(c) : n44(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.4", true) ? n5(c) : n25(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).buttonStyle(.plain))
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n9(c) }.disabled(true))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n18(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n12(c)
            n15(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.candidate("Collapse comment", "Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.candidate("Expand comment", "Text")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.18", true) ? n19(c) : AnyView(EmptyView())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n20(c)
            n22(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).buttonStyle(.plain))
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n28(c) }.disabled(true))
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).padding())
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n30(c)
            n37(c)
        })
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n31(c)
            n34(c)
        })
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.34", true) ? n35(c) : AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.37", true) ? n38(c) : AnyView(EmptyView())
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n39(c)
            n41(c)
        })
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).padding())
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n46(c)
            n53(c)
        })
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n47(c)
            n50(c)
        })
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.50", true) ? n51(c) : AnyView(EmptyView())
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n53(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentHeader.53", true) ? n54(c) : AnyView(EmptyView())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n55(c)
            n57(c)
        })
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview419: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionCommentHeader")
    }
}
#endif
