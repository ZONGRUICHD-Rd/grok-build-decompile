// cursor_ios.ConnectSourceControlSheet / Body 0x4bfb172 / getter 0x100f1300c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected375 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ConnectSourceControlSheet.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        AnyView(NavigationStack {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "connectSourceControl.close") } })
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
        c.render("ScmSetupEmptyState", slots: [])
    }
}

#if DEBUG
struct BodyPreview375: PreviewProvider {
    static var previews: some View {
        Projection().start("ConnectSourceControlSheet")
    }
}
#endif
