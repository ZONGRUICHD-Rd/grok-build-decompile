// cursor_ios.BranchPickerContent / Body 0x4b5d324 / getter 0x100b2be9c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected246 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.0", true) ? n1(c) : n51(c)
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
        AnyView(LocalBinding("") { query in n5(c).searchable(text: query, prompt: Text(verbatim: "Branches...")) })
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
        c.render("MenuSections", slots: [n12(c)])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.12", false) ? n13(c) : n26(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.13", false) ? n14(c) : n15(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.15", true) ? n16(c) : n23(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.16", true) ? n17(c) : n20(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Group {
            n27(c)
            n34(c)
            n41(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.27", true) ? n28(c) : AnyView(EmptyView())
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n29(c), n30(c)])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.placeholder("BranchRow")
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n33(c) }.disabled(true))
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.34", true) ? n35(c) : AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n36(c), n37(c)])
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("BranchRow")
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n40(c) }.disabled(true))
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n41(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.41", true) ? n42(c) : AnyView(EmptyView())
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).padding())
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n45(c)
            n46(c)
            n50(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n46(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.46", true) ? n47(c) : n48(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(Spacer())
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
        c.render("MenuSections", slots: [n58(c)])
    }
    static func n58(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.58", false) ? n59(c) : n72(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.59", false) ? n60(c) : n61(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n61(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.61", true) ? n62(c) : n69(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.62", true) ? n63(c) : n66(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).padding())
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(n67(c).padding())
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n69(_ c: Projection) -> AnyView {
        AnyView(n70(c).padding())
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(Group {
            n73(c)
            n80(c)
            n87(c)
        })
    }
    static func n73(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.73", true) ? n74(c) : AnyView(EmptyView())
    }
    static func n74(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n75(c), n76(c)])
    }
    static func n75(_ c: Projection) -> AnyView {
        c.placeholder("BranchRow")
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n79(c) }.disabled(true))
    }
    static func n79(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n80(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.80", true) ? n81(c) : AnyView(EmptyView())
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n82(c), n83(c)])
    }
    static func n82(_ c: Projection) -> AnyView {
        c.placeholder("BranchRow")
    }
    static func n83(_ c: Projection) -> AnyView {
        n84(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n86(c) }.disabled(true))
    }
    static func n86(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n87(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.87", true) ? n88(c) : AnyView(EmptyView())
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        AnyView(n90(c).padding())
    }
    static func n90(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n91(c)
            n92(c)
            n96(c)
        })
    }
    static func n91(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n92(_ c: Projection) -> AnyView {
        c.first("BranchPickerContent.92", true) ? n93(c) : n94(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n94(_ c: Projection) -> AnyView {
        n95(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n96(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview246: PreviewProvider {
    static var previews: some View {
        Projection().start("BranchPickerContent")
    }
}
#endif
