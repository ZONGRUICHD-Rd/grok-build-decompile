// cursor_ios.UserProfileSheet / Body 0x4bafb46 / getter 0x100d94dc8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected341 {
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
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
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
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("ConfigurableSheetHostModifier", base: n25(c))
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("ProfileFeedbackOverlay", base: n29(c))
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n30(c)
        })
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "profile.close") } })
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
        AnyView(n37(c).scrollIndicators(.hidden))
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n38(c)
        })
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).padding())
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).padding())
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).padding())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n43(c)
            n44(c)
            n48(c)
            n66(c)
            n70(c)
            n73(c)
            n114(c)
            n124(c)
            n127(c)
        })
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("ProfileHeaderView", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.44", true) ? n45(c) : AnyView(EmptyView())
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("ProfileTeamSection", slots: [])
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n51(c)
        })
    }
    static func n51(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.51", false) ? n52(c) : n61(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(n54(c).padding())
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n56(c)
            n57(c)
        })
    }
    static func n56(_ c: Projection) -> AnyView {
        c.candidate("Something went wrong", "Text")
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n60(c) }.disabled(true))
    }
    static func n60(_ c: Projection) -> AnyView {
        c.candidate("Profile", "Text")
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n63(c)
            n64(c)
            n65(c)
        })
    }
    static func n63(_ c: Projection) -> AnyView {
        c.render("ProfileTokensSection", slots: [])
    }
    static func n64(_ c: Projection) -> AnyView {
        c.render("ProfileAgentsSection", slots: [])
    }
    static func n65(_ c: Projection) -> AnyView {
        c.render("ProfileUsageSection", slots: [])
    }
    static func n66(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.66", true) ? n67(c) : AnyView(EmptyView())
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        c.render("StoreSubscriptionCancellationReminderCard", slots: [])
    }
    static func n70(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.70", true) ? n71(c) : AnyView(EmptyView())
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        c.render("UnifyPendingMergeCard", slots: [])
    }
    static func n73(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.73", true) ? n74(c) : AnyView(EmptyView())
    }
    static func n74(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.74", true) ? n75(c) : n104(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.75", false) ? n76(c) : n78(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        c.render("UnifyPendingMergeCard", slots: [])
    }
    static func n78(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.78", true) ? n79(c) : AnyView(EmptyView())
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n81(c)
            n83(c)
            n102(c)
        })
    }
    static func n81(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("SectionHeader", title: "Plan", slots: [n82(c)]) : c.render("SectionHeader", slots: [n82(c)])
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(n84(c).padding())
    }
    static func n84(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n85(c)
            n91(c)
            n96(c)
        })
    }
    static func n85(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.85", true) ? n86(c) : AnyView(EmptyView())
    }
    static func n86(_ c: Projection) -> AnyView {
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        AnyView(n89(c).buttonStyle(.plain))
    }
    static func n89(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n90(c) }.disabled(true))
    }
    static func n90(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Unify your account", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        n93(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(n94(c).buttonStyle(.plain))
    }
    static func n94(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n95(c) }.disabled(true))
    }
    static func n95(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Manage Plan", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n96(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.96", true) ? n97(c) : AnyView(EmptyView())
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        n99(c)
    }
    static func n99(_ c: Projection) -> AnyView {
        AnyView(n100(c).buttonStyle(.plain))
    }
    static func n100(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n101(c) }.disabled(true))
    }
    static func n101(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n102(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.102", true) ? n103(c) : AnyView(EmptyView())
    }
    static func n103(_ c: Projection) -> AnyView {
        c.render("UnifyPendingMergeUnknownNotice", slots: [])
    }
    static func n104(_ c: Projection) -> AnyView {
        n105(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n106(c)
            n108(c)
        })
    }
    static func n106(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n107(c)])
    }
    static func n107(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n108(_ c: Projection) -> AnyView {
        AnyView(n109(c).padding())
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        n111(c)
    }
    static func n111(_ c: Projection) -> AnyView {
        AnyView(n112(c).buttonStyle(.plain))
    }
    static func n112(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n113(c) }.disabled(true))
    }
    static func n113(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Plan usage", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n114(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.114", true) ? n115(c) : AnyView(EmptyView())
    }
    static func n115(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n116(c)
            n118(c)
        })
    }
    static func n116(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("SectionHeader", title: "Plan", slots: [n117(c)]) : c.render("SectionHeader", slots: [n117(c)])
    }
    static func n117(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n118(_ c: Projection) -> AnyView {
        AnyView(n119(c).padding())
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        AnyView(NavigationLink { n123(c) } label: { n122(c) })
    }
    static func n122(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "Manage team subscription", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n123(_ c: Projection) -> AnyView {
        c.render("PlanUsageView", slots: [])
    }
    static func n124(_ c: Projection) -> AnyView {
        c.first("UserProfileSheet.124", true) ? n125(c) : AnyView(EmptyView())
    }
    static func n125(_ c: Projection) -> AnyView {
        n126(c)
    }
    static func n126(_ c: Projection) -> AnyView {
        c.render("ProfileAccountsSection", slots: [])
    }
    static func n127(_ c: Projection) -> AnyView {
        c.render("ProfileAccountActionsSection", slots: [])
    }
}

#if DEBUG
struct BodyPreview341: PreviewProvider {
    static var previews: some View {
        Projection().start("UserProfileSheet")
    }
}
#endif
