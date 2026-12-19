// cursor_ios.SlashCommandDetailSheet / Body 0x4b9deea / getter 0x100cffa6c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected314 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("SlashCommandDetailSheet.0", false) ? n1(c) : n2(c)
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
        AnyView(n9(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "slashDetailSheet.close") } })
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
        c.first("SlashCommandDetailSheet.12", false) ? n13(c) : n17(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n18(c), n19(c)])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("SlashCommand")
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview314: PreviewProvider {
    static var previews: some View {
        Projection().start("SlashCommandDetailSheet")
    }
}
#endif
