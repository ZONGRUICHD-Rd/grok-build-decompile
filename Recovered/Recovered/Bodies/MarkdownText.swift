// MarkdownRendering.MarkdownText / Body 0x4c73dae / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected500 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MarkdownText.0", true) ? n1(c) : n29(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(LazyVStack {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("MarkdownText.3", false) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MarkdownProseView", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("MarkdownText.5", true) ? n6(c) : n26(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("MarkdownText.6", true) ? n7(c) : n18(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("MarkdownText.7", true) ? n8(c) : n13(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("MarkdownText.8", false) ? n9(c) : n10(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Opaque")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("MarkdownText.10", true) ? n11(c) : n12(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MermaidBlock", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("HighlightedCodeBlock", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("MarkdownText.13", true) ? n14(c) : n15(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MarkdownTableBlock", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("MarkdownDetailsDisclosure", slots: [n16(c)])
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n17(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("MarkdownText.18", false) ? n19(c) : n23(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("MarkdownText.19", false) ? n20(c) : n22(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Divider())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("MarkdownMediaTile", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("MarkdownText.23", true) ? n24(c) : n25(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("MarkdownMediaRow", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("InlineTextReferenceCard", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("MarkdownText.26", true) ? n27(c) : n28(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("CursorContentBlockView", slots: [])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("MarkdownPreviewCardView", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).fixedSize())
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n31(c)
        })
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n32(c) })
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("MarkdownText.32", false) ? n33(c) : n34(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("MarkdownProseView", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("MarkdownText.34", true) ? n35(c) : n55(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("MarkdownText.35", true) ? n36(c) : n47(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("MarkdownText.36", true) ? n37(c) : n42(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("MarkdownText.37", false) ? n38(c) : n39(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("Opaque")
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("MarkdownText.39", true) ? n40(c) : n41(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("MermaidBlock", slots: [])
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("HighlightedCodeBlock", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("MarkdownText.42", true) ? n43(c) : n44(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("MarkdownTableBlock", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        c.render("MarkdownDetailsDisclosure", slots: [n45(c)])
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n46(c) })
    }
    static func n46(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("MarkdownText.47", false) ? n48(c) : n52(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("MarkdownText.48", false) ? n49(c) : n51(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(n50(c).padding())
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(Divider())
    }
    static func n51(_ c: Projection) -> AnyView {
        c.render("MarkdownMediaTile", slots: [])
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("MarkdownText.52", true) ? n53(c) : n54(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("MarkdownMediaRow", slots: [])
    }
    static func n54(_ c: Projection) -> AnyView {
        c.render("InlineTextReferenceCard", slots: [])
    }
    static func n55(_ c: Projection) -> AnyView {
        c.first("MarkdownText.55", true) ? n56(c) : n57(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        c.render("CursorContentBlockView", slots: [])
    }
    static func n57(_ c: Projection) -> AnyView {
        c.render("MarkdownPreviewCardView", slots: [])
    }
}

#if DEBUG
struct BodyPreview500: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkdownText")
    }
}
#endif
