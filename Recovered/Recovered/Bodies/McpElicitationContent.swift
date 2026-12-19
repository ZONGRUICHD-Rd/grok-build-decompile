// cursor_ios.McpElicitationContent / Body 0x4bbc64a / getter 0x100dc86ec / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected348 {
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
        c.render("HostInteractionSheetFrame", slots: [n5(c), n7(c), n75(c), n76(c)])
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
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
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n15(c)
            n18(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).fixedSize())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.18", true) ? n19(c) : n73(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n21(c) })
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n22(c)
            n70(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.22", true) ? n23(c) : n45(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.23", false) ? n24(c) : n28(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n27(c) } })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n29(c)
            n30(c)
            n31(c)
        })
    }
    static func n29(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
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
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(Group {
            n37(c)
            n38(c)
        })
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(Group {
            n39(c)
            n42(c)
        })
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.39", true) ? n40(c) : AnyView(EmptyView())
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n43(c) })
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.45", true) ? n46(c) : n58(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(Group {
            n47(c)
            n48(c)
        })
    }
    static func n47(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(n50(c).padding())
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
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
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(Group {
            n59(c)
            n60(c)
        })
    }
    static func n59(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(n62(c).padding())
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n70(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.70", true) ? n71(c) : AnyView(EmptyView())
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(n72(c).fixedSize())
    }
    static func n72(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(n74(c).fixedSize())
    }
    static func n74(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n75(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n76(_ c: Projection) -> AnyView {
        c.render("HostAskFooter", slots: [n77(c), n81(c)])
    }
    static func n77(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.77", true) ? n78(c) : AnyView(EmptyView())
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n81(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n82(c)
            n86(c)
        })
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n83(c)
            n84(c)
        })
    }
    static func n83(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Decline", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n84(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.84", true) ? n85(c) : AnyView(EmptyView())
    }
    static func n85(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Submit", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n87(c)
            n88(c)
        })
    }
    static func n87(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Decline", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n88(_ c: Projection) -> AnyView {
        c.first("McpElicitationContent.88", true) ? n89(c) : AnyView(EmptyView())
    }
    static func n89(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Submit", slots: []) : c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview348: PreviewProvider {
    static var previews: some View {
        Projection().start("McpElicitationContent")
    }
}
#endif
