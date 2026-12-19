// cursor_ios.SendMessageCardQuestionView / Body 0x4b3ee70 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected191 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n16(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n13(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n5(c)
            n11(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).fixedSize())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Choose all that apply", "Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.18", true) ? n19(c) : n60(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n20(c)
            n43(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n21(c) })
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("SendMessageCardOptionElement", slots: [n22(c)])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("SendMessageCardRow", slots: [n23(c)])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n24(c)
            n38(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n25(c)
            n31(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n26(c)
            n29(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("SendMessageCardRecommendedTag", slots: [])
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n32(c)
            n36(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).fixedSize())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.36", true) ? n37(c) : AnyView(EmptyView())
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("SendMessageCardRecommendedTag", slots: [])
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.38", true) ? n39(c) : AnyView(EmptyView())
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).fixedSize())
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.43", true) ? n44(c) : AnyView(EmptyView())
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("SendMessageCardRow", slots: [n47(c)])
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(Group {
            n50(c)
        })
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.50", true) ? n51(c) : n58(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(n56(c).fixedSize())
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).fixedSize())
    }
    static func n59(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n61(c)
            n64(c)
        })
    }
    static func n61(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.61", true) ? n62(c) : AnyView(EmptyView())
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(n63(c).padding())
    }
    static func n63(_ c: Projection) -> AnyView {
        c.render("SendMessageCardImageTiles", slots: [])
    }
    static func n64(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.64", true) ? n65(c) : AnyView(EmptyView())
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        c.render("SendMessageCardRow", slots: [n68(c)])
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        AnyView(Group {
            n71(c)
        })
    }
    static func n71(_ c: Projection) -> AnyView {
        c.first("SendMessageCardQuestionView.71", true) ? n72(c) : n79(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        n75(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(n77(c).fixedSize())
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(n80(c).fixedSize())
    }
    static func n80(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview191: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardQuestionView")
    }
}
#endif
