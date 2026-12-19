// cursor_ios.InboxView / Body 0x4bfdb30 / getter 0x100f2c5f0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected382 {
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
        c.render("SubmissionErrorAlert", base: n22(c))
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("ConfigurableSheetHostModifier", base: n23(c))
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("BlockingCommunicationPanel", base: n24(c))
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).background { n191(c) })
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("FloatingComposerModifier", base: n26(c))
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n28(c)
        })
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
        AnyView(n32(c).overlay { n184(c) })
    }
    static func n32(_ c: Projection) -> AnyView {
        c.render("FloatingComposerContextRegistration", base: n33(c))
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
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).navigationTitle(Projection.environment["RECOVER_WORKSPACES"] == "1" ? "Workspaces" : "Inbox"))
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).toolbar {
            ToolbarItem { n175(c) }
            ToolbarItem { n180(c) }
            ToolbarItem { n182(c) }
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        c.render("InboxRemoteControlRefresh", base: n46(c))
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.render("RemoteControlRevokeAlerts", base: n50(c))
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
        c.render("ProjectInvitePresentation", base: n55(c))
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        c.render("AcceptComposerImageDropsModifier", base: n58(c))
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(n62(c).scrollIndicators(.hidden))
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).background(Color("BgChrome")))
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(n67(c).listStyle(.plain))
    }
    static func n67(_ c: Projection) -> AnyView {
        n68(c)
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        c.render("ProjectsArrivalAnimation", base: n71(c))
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(List {
            n73(c)
            n75(c)
        })
    }
    static func n73(_ c: Projection) -> AnyView {
        c.render("ViewTitle", title: Projection.environment["RECOVER_WORKSPACES"] == "1" ? "Workspaces" : "Inbox", slots: [n74(c)])
    }
    static func n74(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n75(_ c: Projection) -> AnyView {
        c.first("InboxView.75", false) ? n76(c) : n83(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        c.first("InboxView.76", true) ? n77(c) : n82(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        n80(c)
    }
    static func n80(_ c: Projection) -> AnyView {
        n81(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        c.render("ScmSetupEmptyState", slots: [])
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(Group {
            n84(c)
            n173(c)
        })
    }
    static func n84(_ c: Projection) -> AnyView {
        AnyView(Group {
            n85(c)
            n104(c)
            n105(c)
            n113(c)
            n131(c)
            n171(c)
        })
    }
    static func n85(_ c: Projection) -> AnyView {
        c.first("InboxView.85", false) ? n86(c) : n91(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        AnyView(n90(c).padding())
    }
    static func n90(_ c: Projection) -> AnyView {
        c.render("InboxStatusTileGrid", slots: [])
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        n93(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        n94(c)
    }
    static func n94(_ c: Projection) -> AnyView {
        c.first("InboxView.94", true) ? n95(c) : n100(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        n97(c)
    }
    static func n97(_ c: Projection) -> AnyView {
        AnyView(n98(c).buttonStyle(.plain))
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n99(c) }.disabled(true))
    }
    static func n99(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n100(_ c: Projection) -> AnyView {
        n101(c)
    }
    static func n101(_ c: Projection) -> AnyView {
        AnyView(n102(c).buttonStyle(.plain))
    }
    static func n102(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n103(c) }.disabled(true))
    }
    static func n103(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n104(_ c: Projection) -> AnyView {
        c.render("InboxProjectsSection", slots: [])
    }
    static func n105(_ c: Projection) -> AnyView {
        c.first("InboxView.105", true) ? n106(c) : AnyView(EmptyView())
    }
    static func n106(_ c: Projection) -> AnyView {
        n107(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        n108(c)
    }
    static func n108(_ c: Projection) -> AnyView {
        n109(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        AnyView(n111(c).padding())
    }
    static func n111(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n112(c)])
    }
    static func n112(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n115(c) })
    }
    static func n115(_ c: Projection) -> AnyView {
        n116(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        n117(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        n118(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        n119(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        c.first("InboxView.121", true) ? n122(c) : n127(c)
    }
    static func n122(_ c: Projection) -> AnyView {
        n123(c)
    }
    static func n123(_ c: Projection) -> AnyView {
        n124(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        AnyView(n125(c).buttonStyle(.plain))
    }
    static func n125(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n126(c) }.disabled(true))
    }
    static func n126(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n127(_ c: Projection) -> AnyView {
        n128(c)
    }
    static func n128(_ c: Projection) -> AnyView {
        AnyView(n129(c).buttonStyle(.plain))
    }
    static func n129(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n130(c) }.disabled(true))
    }
    static func n130(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n131(_ c: Projection) -> AnyView {
        AnyView(Group {
            n132(c)
            n164(c)
        })
    }
    static func n132(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n133(c) })
    }
    static func n133(_ c: Projection) -> AnyView {
        AnyView(Group {
            n134(c)
            n152(c)
        })
    }
    static func n134(_ c: Projection) -> AnyView {
        c.first("InboxView.134", true) ? n135(c) : n144(c)
    }
    static func n135(_ c: Projection) -> AnyView {
        n136(c)
    }
    static func n136(_ c: Projection) -> AnyView {
        n137(c)
    }
    static func n137(_ c: Projection) -> AnyView {
        n138(c)
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        n140(c)
    }
    static func n140(_ c: Projection) -> AnyView {
        n141(c)
    }
    static func n141(_ c: Projection) -> AnyView {
        AnyView(n142(c).padding())
    }
    static func n142(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n143(c)])
    }
    static func n143(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n144(_ c: Projection) -> AnyView {
        n145(c)
    }
    static func n145(_ c: Projection) -> AnyView {
        n146(c)
    }
    static func n146(_ c: Projection) -> AnyView {
        n147(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        n148(c)
    }
    static func n148(_ c: Projection) -> AnyView {
        n149(c)
    }
    static func n149(_ c: Projection) -> AnyView {
        AnyView(n150(c).padding())
    }
    static func n150(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n151(c)])
    }
    static func n151(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n152(_ c: Projection) -> AnyView {
        n153(c)
    }
    static func n153(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n154(c) })
    }
    static func n154(_ c: Projection) -> AnyView {
        n155(c)
    }
    static func n155(_ c: Projection) -> AnyView {
        n156(c)
    }
    static func n156(_ c: Projection) -> AnyView {
        n157(c)
    }
    static func n157(_ c: Projection) -> AnyView {
        n158(c)
    }
    static func n158(_ c: Projection) -> AnyView {
        n159(c)
    }
    static func n159(_ c: Projection) -> AnyView {
        n160(c)
    }
    static func n160(_ c: Projection) -> AnyView {
        n161(c)
    }
    static func n161(_ c: Projection) -> AnyView {
        AnyView(n162(c).buttonStyle(.plain))
    }
    static func n162(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n163(c) }.disabled(true))
    }
    static func n163(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n164(_ c: Projection) -> AnyView {
        c.first("InboxView.164", true) ? n165(c) : AnyView(EmptyView())
    }
    static func n165(_ c: Projection) -> AnyView {
        n166(c)
    }
    static func n166(_ c: Projection) -> AnyView {
        n167(c)
    }
    static func n167(_ c: Projection) -> AnyView {
        n168(c)
    }
    static func n168(_ c: Projection) -> AnyView {
        n169(c)
    }
    static func n169(_ c: Projection) -> AnyView {
        n170(c)
    }
    static func n170(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n171(_ c: Projection) -> AnyView {
        c.first("InboxView.171", true) ? n172(c) : AnyView(EmptyView())
    }
    static func n172(_ c: Projection) -> AnyView {
        c.render("InboxWorkspaceFooterRowView", slots: [])
    }
    static func n173(_ c: Projection) -> AnyView {
        c.first("InboxView.173", true) ? n174(c) : AnyView(EmptyView())
    }
    static func n174(_ c: Projection) -> AnyView {
        c.render("InboxRemoteControlRows", slots: [])
    }
    static func n175(_ c: Projection) -> AnyView {
        n176(c)
    }
    static func n176(_ c: Projection) -> AnyView {
        AnyView(n177(c).buttonStyle(.plain))
    }
    static func n177(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { n178(c) }.accessibilityIdentifier("inbox.toolbar.profile").sheet(isPresented: shown) { n179(c) } })
    }
    static func n178(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n179(_ c: Projection) -> AnyView {
        c.render("UserProfileSheet", slots: [])
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 22.0)) }.accessibilityIdentifier("inbox.toolbar.search").sheet(isPresented: shown) { n181(c) } })
    }
    static func n181(_ c: Projection) -> AnyView {
        c.render("SearchSheet", slots: [])
    }
    static func n182(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 22.0)) }.accessibilityIdentifier("inbox.toolbar.addRepo").sheet(isPresented: shown) { n183(c) } })
    }
    static func n183(_ c: Projection) -> AnyView {
        c.render("AddWorkspaceSheet", slots: [])
    }
    static func n184(_ c: Projection) -> AnyView {
        n185(c)
    }
    static func n185(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n186(c)
        })
    }
    static func n186(_ c: Projection) -> AnyView {
        c.first("InboxView.186", true) ? n187(c) : AnyView(EmptyView())
    }
    static func n187(_ c: Projection) -> AnyView {
        n188(c)
    }
    static func n188(_ c: Projection) -> AnyView {
        n189(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        n190(c)
    }
    static func n190(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n191(_ c: Projection) -> AnyView {
        c.render("NavigationPopProgressObserver", slots: [])
    }
}

#if DEBUG
struct BodyPreview382: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxView")
    }
}
#endif
