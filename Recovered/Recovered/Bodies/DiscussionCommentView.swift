// PullRequestReview.DiscussionCommentView / Body 0x4c44402 / getter 0x10171e08c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected420 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(HStack(spacing: 18.0) {
            n1(c)
            n2(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("DiscussionAvatarColumn", slots: [])
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.2", true) ? n3(c) : n33(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n7(c)
            n8(c)
            n28(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("DiscussionCommentHeader", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Group {
            n10(c)
            n11(c)
            n14(c)
            n27(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ConfirmUntrustedMarkdownLinksModifier", base: n13(c))
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n17(c)
            n25(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n19(c)
            n22(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.22", true) ? n23(c) : AnyView(EmptyView())
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.25", true) ? n26(c) : AnyView(EmptyView())
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("DiscussionManagedActionButtons", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        c.slot(1)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.28", true) ? n29(c) : AnyView(EmptyView())
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.29", false) ? n30(c) : n32(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n32(_ c: Projection) -> AnyView {
        c.render("DiscussionThreadRowDivider", slots: [])
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n36(c)
            n37(c)
            n57(c)
        })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("DiscussionCommentHeader", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.37", true) ? n38(c) : AnyView(EmptyView())
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(Group {
            n39(c)
            n40(c)
            n43(c)
            n56(c)
        })
    }
    static func n39(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.40", true) ? n41(c) : AnyView(EmptyView())
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("ConfirmUntrustedMarkdownLinksModifier", base: n42(c))
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.43", true) ? n44(c) : AnyView(EmptyView())
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).padding())
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n46(c)
            n54(c)
        })
    }
    static func n46(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.46", true) ? n47(c) : AnyView(EmptyView())
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n48(c)
            n51(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.48", true) ? n49(c) : AnyView(EmptyView())
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.51", true) ? n52(c) : AnyView(EmptyView())
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n54(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.54", true) ? n55(c) : AnyView(EmptyView())
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("DiscussionManagedActionButtons", slots: [])
    }
    static func n56(_ c: Projection) -> AnyView {
        c.slot(1)
    }
    static func n57(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.57", true) ? n58(c) : AnyView(EmptyView())
    }
    static func n58(_ c: Projection) -> AnyView {
        c.first("DiscussionCommentView.58", false) ? n59(c) : n61(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n61(_ c: Projection) -> AnyView {
        c.render("DiscussionThreadRowDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview420: PreviewProvider {
    static var previews: some View {
        Projection().start("DiscussionCommentView")
    }
}
#endif
