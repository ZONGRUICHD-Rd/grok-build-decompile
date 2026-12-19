// cursor_ios.RemoteControlArtifactFileSheet / Body 0x4ae22e6 / getter 0x1002e8e28 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected24 {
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
        AnyView(NavigationStack {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "remoteControl.artifactFile.close") } })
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
        AnyView(n10(c).background(Color("BgElevated")))
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.11", true) ? n12(c) : n39(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.12", true) ? n13(c) : n32(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.13", false) ? n14(c) : n24(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n18(c)
            n22(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.18", true) ? n19(c) : n21(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.candidate("Share", "Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.24", true) ? n25(c) : n30(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.25", true) ? n26(c) : n27(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("LocallyEditedFilePage", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("RemoteControlArtifactQuickLook", slots: [])
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.32", true) ? n33(c) : n36(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.39", true) ? n40(c) : n47(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.first("RemoteControlArtifactFileSheet.40", true) ? n41(c) : n44(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview24: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlArtifactFileSheet")
    }
}
#endif
