// cursor_ios.UserMessageBubble / Body 0x4b4c0e6 / getter 0x100ac91e8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected205 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n3(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).overlay { n64(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).background { n61(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n17(c)
            n29(c)
            n37(c)
            n50(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("UserMessageBubble.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n13(c)
            n15(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.candidate("Show full message", "Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("UserMessageBubble.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
            n24(c)
        })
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
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n28(c) })
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("ChatAttachmentTile", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("UserMessageBubble.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).padding())
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).padding())
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).padding())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n35(c)
        })
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n36(c) })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("ChatSelectionChip", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("UserMessageBubble.37", true) ? n38(c) : AnyView(EmptyView())
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("UserMessageBubble.38", true) ? n39(c) : n44(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).padding())
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).padding())
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(n42(c).padding())
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(n43(c).textSelection(.enabled))
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).padding())
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(n47(c).padding())
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(n48(c).padding())
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(n49(c).textSelection(.enabled))
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("UserMessageBubble.50", true) ? n51(c) : AnyView(EmptyView())
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n53(c)
        })
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).buttonStyle(.plain))
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n56(c) }.disabled(true))
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).padding())
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(n60(c).padding())
    }
    static func n60(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(n62(c).overlay { n63(c) })
    }
    static func n62(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n63(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n64(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview205: PreviewProvider {
    static var previews: some View {
        Projection().start("UserMessageBubble")
    }
}
#endif
