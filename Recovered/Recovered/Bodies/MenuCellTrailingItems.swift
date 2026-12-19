// CursorUI.MenuCellTrailingItems / Body 0x4c86644 / getter 0x101b0fd94 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected573 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n4(c)
            n6(c)
            n8(c)
            n23(c)
            n25(c)
            n38(c)
            n51(c)
            n53(c)
            n56(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("MenuCellWorkerCountLabel", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MenuCellStatusIndicatorView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.9", true) ? n10(c) : n18(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).buttonStyle(.plain))
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n13(c) }.disabled(true))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).fixedSize())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.candidate("Toggle", "Text")
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).fixedSize())
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.23", true) ? n24(c) : AnyView(EmptyView())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.25", true) ? n26(c) : AnyView(EmptyView())
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.26", true) ? n27(c) : n33(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n32(c) } })
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n37(c) } })
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n39(c) })
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.39", true) ? n40(c) : n46(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(n43(c).buttonStyle(.plain))
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n44(c) }.disabled(true))
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).buttonStyle(.plain))
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n49(c) }.disabled(true))
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.51", true) ? n52(c) : AnyView(EmptyView())
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("MenuCellTrailingMenu", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.53", true) ? n54(c) : AnyView(EmptyView())
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n56(_ c: Projection) -> AnyView {
        c.first("MenuCellTrailingItems.56", true) ? n57(c) : AnyView(EmptyView())
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview573: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellTrailingItems")
    }
}
#endif
