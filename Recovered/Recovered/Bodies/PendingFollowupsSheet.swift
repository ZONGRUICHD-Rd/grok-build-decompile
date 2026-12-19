// cursor_ios.PendingFollowupsSheet / Body 0x4b8bfa6 / getter 0x100c7c278 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected301 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("PendingFollowupsSheet.1", false) ? n2(c) : n3(c)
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
        n7(c)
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
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n13(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n16(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("PendingFollowupsSheet.16", false) ? n17(c) : n20(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n21(c) })
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Group {
            n22(c)
            n57(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).padding())
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).padding())
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n27(c)
            n34(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).textSelection(.enabled))
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.candidate("Queued", "Text")
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n35(c)
            n49(c)
        })
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("PendingFollowupsSheet.35", true) ? n36(c) : AnyView(EmptyView())
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).buttonStyle(.plain))
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n40(c) }.disabled(true))
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(Group {
            n43(c)
        })
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("PendingFollowupsSheet.43", false) ? n44(c) : n47(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0))) : c.render("CursorIconView", slots: [])
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(n52(c).buttonStyle(.plain))
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n53(c) }.disabled(true))
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0))) : c.render("CursorIconView", slots: [])
    }
    static func n57(_ c: Projection) -> AnyView {
        c.first("PendingFollowupsSheet.57", true) ? n58(c) : AnyView(EmptyView())
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).padding())
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview301: PreviewProvider {
    static var previews: some View {
        Projection().start("PendingFollowupsSheet")
    }
}
#endif
