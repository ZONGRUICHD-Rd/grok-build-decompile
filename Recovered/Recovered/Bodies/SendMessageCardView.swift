// cursor_ios.SendMessageCardView / Body 0x4b409f6 / getter 0x100a91da0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected196 {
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
        n6(c)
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
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).overlay { n110(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n13(c))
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
            n27(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n19(c)
        })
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
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).fixedSize())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n25(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n26(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("SendMessageCardQuestionView", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.27", true) ? n28(c) : AnyView(EmptyView())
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
        AnyView(n33(c).padding())
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n34(c)
            n59(c)
            n85(c)
        })
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n35(c)
            n46(c)
            n47(c)
        })
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.35", true) ? n36(c) : AnyView(EmptyView())
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.36", false) ? n37(c) : n40(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).fixedSize())
    }
    static func n39(_ c: Projection) -> AnyView {
        c.candidate("Skipped", "Text")
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n43(c)
        })
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n44(c) })
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(Group {
            n48(c)
            n52(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.48", true) ? n49(c) : AnyView(EmptyView())
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.52", true) ? n53(c) : n56(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n60(c)
            n71(c)
        })
    }
    static func n60(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.60", true) ? n61(c) : AnyView(EmptyView())
    }
    static func n61(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.61", false) ? n62(c) : n65(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).fixedSize())
    }
    static func n64(_ c: Projection) -> AnyView {
        c.candidate("Skip all questions", "Text")
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n68(c)
        })
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n69(c) })
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n72(c)
            n73(c)
        })
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(Group {
            n74(c)
            n78(c)
        })
    }
    static func n74(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.74", true) ? n75(c) : AnyView(EmptyView())
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n78(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.78", true) ? n79(c) : n82(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        n84(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n85(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n86(c)
            n97(c)
        })
    }
    static func n86(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.86", true) ? n87(c) : AnyView(EmptyView())
    }
    static func n87(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.87", false) ? n88(c) : n91(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        AnyView(n90(c).fixedSize())
    }
    static func n90(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        n93(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n94(c)
        })
    }
    static func n94(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n95(c) })
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n99(c)
            n103(c)
        })
    }
    static func n99(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.99", true) ? n100(c) : AnyView(EmptyView())
    }
    static func n100(_ c: Projection) -> AnyView {
        n101(c)
    }
    static func n101(_ c: Projection) -> AnyView {
        n102(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n103(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.103", true) ? n104(c) : n107(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        n105(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        n106(c)
    }
    static func n106(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n107(_ c: Projection) -> AnyView {
        n108(c)
    }
    static func n108(_ c: Projection) -> AnyView {
        n109(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        c.render("ChatCellActionButton", slots: [])
    }
    static func n110(_ c: Projection) -> AnyView {
        c.first("SendMessageCardView.110", true) ? n111(c) : AnyView(EmptyView())
    }
    static func n111(_ c: Projection) -> AnyView {
        AnyView(n112(c).padding())
    }
    static func n112(_ c: Projection) -> AnyView {
        AnyView(n113(c).padding())
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        n115(c)
    }
    static func n115(_ c: Projection) -> AnyView {
        c.render("SendMessageCardCross", slots: [])
    }
}

#if DEBUG
struct BodyPreview196: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardView")
    }
}
#endif
