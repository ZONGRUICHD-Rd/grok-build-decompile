// cursor_ios.PortalWebViewSheet / Body 0x4aef98c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected44 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n1(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "portalWebView.close") } })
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
        c.render("PortalWebView", slots: [])
    }
}

#if DEBUG
struct BodyPreview44: PreviewProvider {
    static var previews: some View {
        Projection().start("PortalWebViewSheet")
    }
}
#endif
