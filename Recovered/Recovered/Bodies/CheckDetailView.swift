// PullRequestReview.CheckDetailView / Body 0x4c4010e / getter 0x1016faa08 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected411 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("CheckDetailView.1", false) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "checks.detail.close") } })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).background(Color("BgElevated")))
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).scrollIndicators(.hidden))
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n15(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n19(c)
            n56(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n20(c)
            n35(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n23(c)
            n26(c)
        })
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("CheckDetailView.23", true) ? n24(c) : AnyView(EmptyView())
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.candidate("Details", "Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n27(c)
            n31(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).fixedSize())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        c.first("CheckDetailView.31", true) ? n32(c) : AnyView(EmptyView())
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n36(c), n37(c)])
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(Group {
            n38(c)
            n53(c)
        })
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).padding())
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n45(c)
            n51(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).padding())
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n48(c)
            n49(c)
            n50(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n50(_ c: Projection) -> AnyView {
        c.render("StatusPill", slots: [])
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("CheckDetailView.51", true) ? n52(c) : AnyView(EmptyView())
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n54(c) })
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n56(_ c: Projection) -> AnyView {
        c.first("CheckDetailView.56", true) ? n57(c) : AnyView(EmptyView())
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).padding())
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n59(c)
            n62(c)
        })
    }
    static func n59(_ c: Projection) -> AnyView {
        c.first("CheckDetailView.59", true) ? n60(c) : AnyView(EmptyView())
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n62(_ c: Projection) -> AnyView {
        c.first("CheckDetailView.62", true) ? n63(c) : AnyView(EmptyView())
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview411: PreviewProvider {
    static var previews: some View {
        Projection().start("CheckDetailView")
    }
}
#endif
