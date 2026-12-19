// MarkdownRendering.HighlightedCodeBlock / Body 0x4c671da / getter 0x1018b5b60 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected485 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n61(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n8(c)
            n12(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("HighlightedCodeBlock.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("FileCardHeader", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("HighlightedCodeBlock.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).overlay { n19(c) })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).fixedSize())
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("CodeBlockView", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("HighlightedCodeBlock.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).padding())
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n23(c)
            n47(c)
        })
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).buttonStyle(.plain))
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Menu { n37(c)
            n42(c) } label: { n26(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).padding())
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).padding())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).overlay { n36(c) })
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n39(c) } })
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(Label { n40(c) } icon: { n41(c) })
    }
    static func n40(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n41(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n44(c) } })
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(Label { n45(c) } icon: { n46(c) })
    }
    static func n45(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n46(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(n49(c).buttonStyle(.plain))
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n50(c) }.disabled(true))
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(n53(c).padding())
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(n54(c).padding())
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(n56(c).overlay { n60(c) })
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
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
    static func n60(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n61(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview485: PreviewProvider {
    static var previews: some View {
        Projection().start("HighlightedCodeBlock")
    }
}
#endif
