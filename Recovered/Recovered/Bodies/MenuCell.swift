// CursorUI.MenuCell / Body 0x4c86234 / getter 0x101b0c3a0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected569 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("RowDividerHoverTracker", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("MenuCellPointerHoverModifier", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n35(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n9(c)
            n34(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("MenuCell.9", true) ? n10(c) : n28(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("MenuCell.10", true) ? n11(c) : n20(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).buttonStyle(.plain))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n14(c) }.disabled(true))
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n17(c)
            n18(c)
            n19(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("MenuCellLeadingItem", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuCellLabelColumn", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).buttonStyle(.plain))
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n22(c) }.disabled(true))
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n25(c)
            n26(c)
            n27(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("MenuCellLeadingItem", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("MenuCellLabelColumn", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n31(c)
            n32(c)
            n33(c)
        })
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("MenuCellLeadingItem", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        c.render("MenuCellLabelColumn", slots: [])
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("MenuCellTrailingItems", slots: [])
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("MenuCell.35", true) ? n36(c) : AnyView(EmptyView())
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("HoverFadingDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview569: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCell")
    }
}
#endif
