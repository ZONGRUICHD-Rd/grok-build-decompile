// MarkdownRendering.InlineTextReferenceCard / Body 0x4c6919c / getter 0x1018bc7c8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected486 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n8(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("FileCardHeader", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Group {
            n10(c)
            n15(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.15", false) ? n16(c) : n25(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.16", false) ? n17(c) : n18(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(Group {
            n19(c)
            n21(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).padding())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.25", false) ? n26(c) : n32(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Group {
            n27(c)
            n29(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.27", true) ? n28(c) : AnyView(EmptyView())
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).padding())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(Group {
            n33(c)
            n35(c)
            n53(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.33", true) ? n34(c) : AnyView(EmptyView())
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(n36(c).padding())
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n37(c)
            n45(c)
        })
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).overlay { n43(c) })
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).padding())
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n41(c)
        })
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n42(c) })
    }
    static func n42(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).frame(width: 0.5, alignment: .center))
    }
    static func n44(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
            n46(c)
        })
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(n47(c).padding())
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n49(c)
        })
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n50(c) })
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).fixedSize())
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n53(_ c: Projection) -> AnyView {
        c.first("InlineTextReferenceCard.53", true) ? n54(c) : AnyView(EmptyView())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(Group {
            n55(c)
            n56(c)
        })
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).buttonStyle(.plain))
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n59(c) }.disabled(true))
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(n61(c).padding())
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
}

#if DEBUG
struct BodyPreview486: PreviewProvider {
    static var previews: some View {
        Projection().start("InlineTextReferenceCard")
    }
}
#endif
