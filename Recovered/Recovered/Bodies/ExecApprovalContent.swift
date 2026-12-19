// cursor_ios.ExecApprovalContent / Body 0x4bba2d8 / getter 0x100dbfc34 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected346 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("HostInteractionSheetFrame", slots: [n3(c), n4(c), n66(c), n67(c)])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.candidate("Approval", "Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n13(c)
            n20(c)
            n28(c)
            n36(c)
            n52(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).fixedSize())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).fixedSize())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).textSelection(.enabled))
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.20", true) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).fixedSize())
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).textSelection(.enabled))
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.28", true) ? n29(c) : AnyView(EmptyView())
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
        AnyView(HStack {
            n33(c)
            n34(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0))) : c.render("CursorIconView", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).fixedSize())
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.36", true) ? n37(c) : AnyView(EmptyView())
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n38(c)
            n45(c)
        })
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n39(c) })
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n41(c)
            n43(c)
        })
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).fixedSize())
    }
    static func n44(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.45", true) ? n46(c) : AnyView(EmptyView())
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n48(c)
            n50(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).fixedSize())
    }
    static func n51(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n52(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.52", true) ? n53(c) : AnyView(EmptyView())
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n55(c)
            n56(c)
        })
    }
    static func n55(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n57(c) })
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).buttonStyle(.plain))
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n60(c) }.disabled(true))
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n62(c)
            n64(c)
        })
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n67(_ c: Projection) -> AnyView {
        c.render("HostAskFooter", slots: [n68(c), n75(c)])
    }
    static func n68(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.68", true) ? n69(c) : AnyView(EmptyView())
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n72(c)
            n73(c)
        })
    }
    static func n72(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n75(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n76(c)
            n84(c)
        })
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n77(c)
            n78(c)
            n79(c)
            n83(c)
        })
    }
    static func n77(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n78(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n79(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.79", true) ? n80(c) : AnyView(EmptyView())
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n83(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n84(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n85(c)
            n86(c)
            n90(c)
        })
    }
    static func n85(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n86(_ c: Projection) -> AnyView {
        c.first("ExecApprovalContent.86", true) ? n87(c) : AnyView(EmptyView())
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n90(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview346: PreviewProvider {
    static var previews: some View {
        Projection().start("ExecApprovalContent")
    }
}
#endif
