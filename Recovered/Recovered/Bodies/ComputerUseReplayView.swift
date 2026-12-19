// cursor_ios.ComputerUseReplayView / Body 0x4b29d36 / getter 0x100a248c4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected155 {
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
        AnyView(NavigationStack {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "computerUseReplay.close") } })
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
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n13(c)
            n40(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ComputerUseReplayView.13", true) ? n14(c) : n39(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n17(c)
            n35(c)
            n37(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).overlay { n34(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n23(c)
            n26(c)
        })
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n27(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("ComputerUseReplayView.27", true) ? n28(c) : AnyView(EmptyView())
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
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("ComputerUseCursorView", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n39(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(ScrollViewReader { _ in
            n41(c)
        })
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n45(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).padding())
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(LazyVStack(alignment: .leading, spacing: 4.0) {
            n47(c)
        })
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n48(c) })
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).buttonStyle(.plain))
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n52(c) }.disabled(true))
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(n54(c).padding())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).padding())
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n57(c)
            n59(c)
        })
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview155: PreviewProvider {
    static var previews: some View {
        Projection().start("ComputerUseReplayView")
    }
}
#endif
