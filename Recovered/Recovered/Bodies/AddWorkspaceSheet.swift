// cursor_ios.AddWorkspaceSheet / Body 0x4af3ef0 / getter 0x10080c228 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected46 {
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
        AnyView(n15(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "addWorkspace.close") } })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).navigationTitle("Add Workspace"))
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n19(c)])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.19", false) ? n20(c) : n25(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.20", false) ? n21(c) : n22(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.25", false) ? n26(c) : n39(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Group {
            n27(c)
            n30(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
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
        c.first("AddWorkspaceSheet.37", true) ? n38(c) : AnyView(EmptyView())
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("GitHubRepoAccessNote", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.39", false) ? n40(c) : n67(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n41(c), n42(c)])
    }
    static func n41(_ c: Projection) -> AnyView {
        c.placeholder("ResultRow")
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.42", true) ? n43(c) : n58(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.43", false) ? n44(c) : n48(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n47(c) }.disabled(true))
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.48", true) ? n49(c) : n54(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n53(c) }.disabled(true))
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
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
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n58(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.58", true) ? n59(c) : n63(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        n61(c)
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n62(c) }.disabled(true))
    }
    static func n62(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n66(c) }.disabled(true))
    }
    static func n66(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(Group {
            n68(c)
            n75(c)
            n104(c)
            n116(c)
        })
    }
    static func n68(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.68", true) ? n69(c) : AnyView(EmptyView())
    }
    static func n69(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n70(c), n71(c)])
    }
    static func n70(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n71(_ c: Projection) -> AnyView {
        n72(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n74(c) }.disabled(true))
    }
    static func n74(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n75(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n76(c) })
    }
    static func n76(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.76", true) ? n77(c) : n91(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n80(c), n81(c)])
    }
    static func n80(_ c: Projection) -> AnyView {
        c.placeholder("WorkspaceFolderCandidate")
    }
    static func n81(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.81", true) ? n82(c) : n87(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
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
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n87(_ c: Projection) -> AnyView {
        n88(c)
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n90(c) }.disabled(true))
    }
    static func n90(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n91(_ c: Projection) -> AnyView {
        n92(c)
    }
    static func n92(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n93(c), n94(c)])
    }
    static func n93(_ c: Projection) -> AnyView {
        c.placeholder("WorkspaceFolderCandidate")
    }
    static func n94(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.94", true) ? n95(c) : n100(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        n97(c)
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n99(c) }.disabled(true))
    }
    static func n99(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n100(_ c: Projection) -> AnyView {
        n101(c)
    }
    static func n101(_ c: Projection) -> AnyView {
        n102(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n103(c) }.disabled(true))
    }
    static func n103(_ c: Projection) -> AnyView {
        c.render("WorkspaceFolderCell", slots: [])
    }
    static func n104(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.104", true) ? n105(c) : AnyView(EmptyView())
    }
    static func n105(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n106(c), n107(c)])
    }
    static func n106(_ c: Projection) -> AnyView {
        c.placeholder("RepoPickerListItem")
    }
    static func n107(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.107", true) ? n108(c) : n112(c)
    }
    static func n108(_ c: Projection) -> AnyView {
        n109(c)
    }
    static func n109(_ c: Projection) -> AnyView {
        n110(c)
    }
    static func n110(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n111(c) }.disabled(true))
    }
    static func n111(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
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
        c.render("MenuCell", slots: [])
    }
    static func n116(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n117(c), n118(c)])
    }
    static func n117(_ c: Projection) -> AnyView {
        c.placeholder("StaticMenuRow")
    }
    static func n118(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n119(c)
            n123(c)
        })
    }
    static func n119(_ c: Projection) -> AnyView {
        n120(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n122(c) }.disabled(true))
    }
    static func n122(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n123(_ c: Projection) -> AnyView {
        c.first("AddWorkspaceSheet.123", true) ? n124(c) : AnyView(EmptyView())
    }
    static func n124(_ c: Projection) -> AnyView {
        c.render("GitHubRepoAccessNote", slots: [])
    }
}

#if DEBUG
struct BodyPreview46: PreviewProvider {
    static var previews: some View {
        Projection().start("AddWorkspaceSheet")
    }
}
#endif
