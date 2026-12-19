// cursor_ios.UnifiedComposerContextSheet / Body 0x4ba186e / getter 0x100d18ce8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected320 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ContextSheetFeedbackOverlay", base: n2(c))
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
        c.first("UnifiedComposerContextSheet.9", false) ? n10(c) : n11(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n16(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "contextSheet.close") } })
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).navigationTitle("Context"))
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).safeAreaInset(edge: .bottom) { n92(c) })
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).scrollIndicators(.hidden))
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(ScrollView {
            n28(c)
        })
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n30(c)
            n50(c)
            n62(c)
        })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("UnifiedComposerContextSheet.30", false) ? n31(c) : AnyView(EmptyView())
    }
    static func n31(_ c: Projection) -> AnyView {
        c.first("UnifiedComposerContextSheet.31", true) ? n32(c) : n40(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("UnifiedComposerContextSheet.32", false) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).padding())
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(ScrollView {
            n36(c)
        })
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(n37(c).padding())
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n38(c)
        })
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n39(c) })
    }
    static func n39(_ c: Projection) -> AnyView {
        c.render("SelectablePhotoItem", slots: [])
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).padding())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).padding())
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n46(c)
            n48(c)
        })
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.candidate("Context", "Text")
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n50(_ c: Projection) -> AnyView {
        c.first("UnifiedComposerContextSheet.50", false) ? n51(c) : AnyView(EmptyView())
    }
    static func n51(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n52(c), n53(c)])
    }
    static func n52(_ c: Projection) -> AnyView {
        c.placeholder("ContextSheetActionRow")
    }
    static func n53(_ c: Projection) -> AnyView {
        c.first("UnifiedComposerContextSheet.53", true) ? n54(c) : n58(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n57(c) }.disabled(true))
    }
    static func n57(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n61(c) }.disabled(true))
    }
    static func n61(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n62(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [AnyView(EmptyView()), AnyView(ForEach(Projection.actions, id: \.key) { action in c.withAction(action) { c in n63(c) } })])
    }
    static func n63(_ c: Projection) -> AnyView {
        (c.action?.index ?? 0) < 4 ? n64(c) : n83(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        (c.action?.index ?? 0) < 2 ? n65(c) : n74(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        (c.action?.index ?? 0) < 1 ? n66(c) : n70(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        n67(c)
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n69(c) }.disabled(true))
    }
    static func n69(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: c.action?.title, slots: [])
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.files?.choose("allPhotos") }) { n73(c) })
    }
    static func n73(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: c.action?.title, slots: [])
    }
    static func n74(_ c: Projection) -> AnyView {
        (c.action?.index ?? 0) < 3 ? n75(c) : n79(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        n76(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.files?.choose("videos") }) { n78(c) })
    }
    static func n78(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: c.action?.title, slots: [])
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n82(c) }.disabled(true))
    }
    static func n82(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: c.action?.title, slots: [])
    }
    static func n83(_ c: Projection) -> AnyView {
        (c.action?.index ?? 0) < 5 ? n84(c) : n88(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.files?.choose("files") }) { n87(c) })
    }
    static func n87(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: c.action?.title, slots: [])
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n91(c) }.disabled(true))
    }
    static func n91(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: c.action?.title, slots: [])
    }
    static func n92(_ c: Projection) -> AnyView {
        c.first("UnifiedComposerContextSheet.92", false) ? n93(c) : AnyView(EmptyView())
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(n94(c).padding())
    }
    static func n94(_ c: Projection) -> AnyView {
        c.render("PhotoSelectionActions", slots: [])
    }
}

#if DEBUG
struct BodyPreview320: PreviewProvider {
    static var previews: some View {
        Projection().start("UnifiedComposerContextSheet")
    }
}
#endif
