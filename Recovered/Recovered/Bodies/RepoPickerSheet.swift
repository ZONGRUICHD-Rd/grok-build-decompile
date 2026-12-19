// cursor_ios.RepoPickerSheet / Body 0x4b908a4 / getter 0x100ca4dec / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected307 {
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
        AnyView(NavigationStack {
            n6(c)
        })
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
        AnyView(LocalBinding("") { query in n11(c).searchable(text: query, prompt: Text(verbatim: "Workspaces...")) })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("BlockerActionPresenters", base: n13(c))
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
        AnyView(n17(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "repoPicker.close") } })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).navigationTitle("Workspace"))
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n20(c)])
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.20", false) ? n21(c) : n72(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Group {
            n22(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.22", true) ? n23(c) : n39(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.23", false) ? n24(c) : n25(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Group {
            n26(c)
            n29(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).padding())
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n31(c), n32(c)])
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n33(c)
            n37(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n36(c) }.disabled(true))
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.37", true) ? n38(c) : AnyView(EmptyView())
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("GitHubRepoAccessNote", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n40(c), n41(c)])
    }
    static func n40(_ c: Projection) -> AnyView {
        c.placeholder("RepoPickerCandidateRow")
    }
    static func n41(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.41", true) ? n42(c) : n57(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.42", false) ? n43(c) : n47(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n46(c) }.disabled(true))
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(Group {
            n48(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.48", true) ? n49(c) : n53(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n52(c) }.disabled(true))
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n56(c) }.disabled(true))
    }
    static func n56(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n57(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.57", true) ? n58(c) : n68(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.58", true) ? n59(c) : n64(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n63(c) }.disabled(true))
    }
    static func n63(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n67(c) }.disabled(true))
    }
    static func n67(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n68(_ c: Projection) -> AnyView {
        n69(c)
    }
    static func n69(_ c: Projection) -> AnyView {
        n70(c)
    }
    static func n70(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n71(c) }.disabled(true))
    }
    static func n71(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(Group {
            n73(c)
            n127(c)
            n134(c)
        })
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(Group {
            n74(c)
        })
    }
    static func n74(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.74", true) ? n75(c) : AnyView(EmptyView())
    }
    static func n75(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n76(c), n77(c)])
    }
    static func n76(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n77(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.77", false) ? n78(c) : n109(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.78", false) ? n79(c) : n88(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(Group {
            n80(c)
        })
    }
    static func n80(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.80", true) ? n81(c) : n85(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n84(c) }.disabled(true))
    }
    static func n84(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        n87(c)
    }
    static func n87(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n88(_ c: Projection) -> AnyView {
        AnyView(n89(c).overlay { n105(c) })
    }
    static func n89(_ c: Projection) -> AnyView {
        n90(c)
    }
    static func n90(_ c: Projection) -> AnyView {
        n91(c)
    }
    static func n91(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n92(c)
            n94(c)
        })
    }
    static func n92(_ c: Projection) -> AnyView {
        n93(c)
    }
    static func n93(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n94(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n95(c) })
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        AnyView(n97(c).padding())
    }
    static func n97(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.97", true) ? n98(c) : AnyView(EmptyView())
    }
    static func n98(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.98", true) ? n99(c) : n103(c)
    }
    static func n99(_ c: Projection) -> AnyView {
        n100(c)
    }
    static func n100(_ c: Projection) -> AnyView {
        n101(c)
    }
    static func n101(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n102(c) }.disabled(true))
    }
    static func n102(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n105(_ c: Projection) -> AnyView {
        n106(c)
    }
    static func n106(_ c: Projection) -> AnyView {
        n107(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        n108(c)
    }
    static func n108(_ c: Projection) -> AnyView {
        c.render("LogicalEnvironmentTreeConnector", slots: [])
    }
    static func n109(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.109", true) ? n110(c) : n124(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.110", true) ? n111(c) : n118(c)
    }
    static func n111(_ c: Projection) -> AnyView {
        n112(c)
    }
    static func n112(_ c: Projection) -> AnyView {
        n113(c)
    }
    static func n113(_ c: Projection) -> AnyView {
        n114(c)
    }
    static func n114(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n115(c) }.disabled(true))
    }
    static func n115(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.115", true) ? n116(c) : n117(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n117(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n118(_ c: Projection) -> AnyView {
        n119(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n121(c) }.disabled(true))
    }
    static func n121(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.121", true) ? n122(c) : n123(c)
    }
    static func n122(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n123(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n124(_ c: Projection) -> AnyView {
        n125(c)
    }
    static func n125(_ c: Projection) -> AnyView {
        n126(c)
    }
    static func n126(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n127(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.127", true) ? n128(c) : AnyView(EmptyView())
    }
    static func n128(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n129(c), n130(c)])
    }
    static func n129(_ c: Projection) -> AnyView {
        c.placeholder("RemoteWorkspaceTarget")
    }
    static func n130(_ c: Projection) -> AnyView {
        n131(c)
    }
    static func n131(_ c: Projection) -> AnyView {
        n132(c)
    }
    static func n132(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n133(c) }.disabled(true))
    }
    static func n133(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n134(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.134", true) ? n135(c) : AnyView(EmptyView())
    }
    static func n135(_ c: Projection) -> AnyView {
        AnyView(Group {
            n136(c)
            n159(c)
            n172(c)
            n208(c)
        })
    }
    static func n136(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.136", true) ? n137(c) : AnyView(EmptyView())
    }
    static func n137(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n138(c), n139(c)])
    }
    static func n138(_ c: Projection) -> AnyView {
        c.placeholder("RecentComposerConfigurationPresentation")
    }
    static func n139(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.139", true) ? n140(c) : n150(c)
    }
    static func n140(_ c: Projection) -> AnyView {
        n141(c)
    }
    static func n141(_ c: Projection) -> AnyView {
        n142(c)
    }
    static func n142(_ c: Projection) -> AnyView {
        n143(c)
    }
    static func n143(_ c: Projection) -> AnyView {
        n144(c)
    }
    static func n144(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n145(c) }.disabled(true))
    }
    static func n145(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.145", true) ? n146(c) : n149(c)
    }
    static func n146(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.146", true) ? n147(c) : n148(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n148(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n149(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n150(_ c: Projection) -> AnyView {
        n151(c)
    }
    static func n151(_ c: Projection) -> AnyView {
        n152(c)
    }
    static func n152(_ c: Projection) -> AnyView {
        n153(c)
    }
    static func n153(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n154(c) }.disabled(true))
    }
    static func n154(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.154", true) ? n155(c) : n158(c)
    }
    static func n155(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.155", true) ? n156(c) : n157(c)
    }
    static func n156(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n157(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n158(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n159(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.159", true) ? n160(c) : AnyView(EmptyView())
    }
    static func n160(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n161(c), n162(c)])
    }
    static func n161(_ c: Projection) -> AnyView {
        c.placeholder("ComposerWorkspaceFolderEntry")
    }
    static func n162(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.162", true) ? n163(c) : n168(c)
    }
    static func n163(_ c: Projection) -> AnyView {
        n164(c)
    }
    static func n164(_ c: Projection) -> AnyView {
        n165(c)
    }
    static func n165(_ c: Projection) -> AnyView {
        n166(c)
    }
    static func n166(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n167(c) }.disabled(true))
    }
    static func n167(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n168(_ c: Projection) -> AnyView {
        n169(c)
    }
    static func n169(_ c: Projection) -> AnyView {
        n170(c)
    }
    static func n170(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n171(c) }.disabled(true))
    }
    static func n171(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n172(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.172", true) ? n173(c) : AnyView(EmptyView())
    }
    static func n173(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.173", true) ? n174(c) : n207(c)
    }
    static func n174(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n175(c), n176(c)])
    }
    static func n175(_ c: Projection) -> AnyView {
        c.placeholder("RepoPickerCandidateRow")
    }
    static func n176(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.176", true) ? n177(c) : n192(c)
    }
    static func n177(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.177", false) ? n178(c) : n182(c)
    }
    static func n178(_ c: Projection) -> AnyView {
        n179(c)
    }
    static func n179(_ c: Projection) -> AnyView {
        n180(c)
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n181(c) }.disabled(true))
    }
    static func n181(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n182(_ c: Projection) -> AnyView {
        AnyView(Group {
            n183(c)
        })
    }
    static func n183(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.183", true) ? n184(c) : n188(c)
    }
    static func n184(_ c: Projection) -> AnyView {
        n185(c)
    }
    static func n185(_ c: Projection) -> AnyView {
        n186(c)
    }
    static func n186(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n187(c) }.disabled(true))
    }
    static func n187(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n188(_ c: Projection) -> AnyView {
        n189(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        n190(c)
    }
    static func n190(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n191(c) }.disabled(true))
    }
    static func n191(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n192(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.192", true) ? n193(c) : n203(c)
    }
    static func n193(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.193", true) ? n194(c) : n199(c)
    }
    static func n194(_ c: Projection) -> AnyView {
        n195(c)
    }
    static func n195(_ c: Projection) -> AnyView {
        n196(c)
    }
    static func n196(_ c: Projection) -> AnyView {
        n197(c)
    }
    static func n197(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n198(c) }.disabled(true))
    }
    static func n198(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n199(_ c: Projection) -> AnyView {
        n200(c)
    }
    static func n200(_ c: Projection) -> AnyView {
        n201(c)
    }
    static func n201(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n202(c) }.disabled(true))
    }
    static func n202(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n203(_ c: Projection) -> AnyView {
        n204(c)
    }
    static func n204(_ c: Projection) -> AnyView {
        n205(c)
    }
    static func n205(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n206(c) }.disabled(true))
    }
    static func n206(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n207(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n208(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n209(c), n210(c)])
    }
    static func n209(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n210(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n211(c)
            n215(c)
        })
    }
    static func n211(_ c: Projection) -> AnyView {
        n212(c)
    }
    static func n212(_ c: Projection) -> AnyView {
        n213(c)
    }
    static func n213(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n214(c) }.disabled(true))
    }
    static func n214(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n215(_ c: Projection) -> AnyView {
        c.first("RepoPickerSheet.215", true) ? n216(c) : AnyView(EmptyView())
    }
    static func n216(_ c: Projection) -> AnyView {
        c.render("GitHubRepoAccessNote", slots: [])
    }
}

#if DEBUG
struct BodyPreview307: PreviewProvider {
    static var previews: some View {
        Projection().start("RepoPickerSheet")
    }
}
#endif
