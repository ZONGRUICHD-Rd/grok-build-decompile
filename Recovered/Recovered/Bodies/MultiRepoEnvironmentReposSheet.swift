// cursor_ios.MultiRepoEnvironmentReposSheet / Body 0x4b8b954 / getter 0x100c6c8dc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected298 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MultiRepoEnvironmentReposSheet.0", false) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        AnyView(n7(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "multiRepoEnvironmentRepos.close") } })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n10(c)])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("MultiRepoEnvironmentReposSheet.10", true) ? n11(c) : n14(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n15(c), n16(c)])
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Repo")
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview298: PreviewProvider {
    static var previews: some View {
        Projection().start("MultiRepoEnvironmentReposSheet")
    }
}
#endif
