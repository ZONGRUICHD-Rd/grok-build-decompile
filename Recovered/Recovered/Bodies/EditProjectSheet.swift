// cursor_ios.EditProjectSheet / Body 0x4b08846 / getter 0x1008ed760 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected79 {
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
        AnyView(NavigationStack {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "editProject.close") } })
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
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n17(c)
            n18(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("ProjectIdentityHero", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n19(c)
            n28(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("EditProjectSheet.20", true) ? n21(c) : n25(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).buttonStyle(.plain))
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n24(c) }.disabled(true))
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).buttonStyle(.plain))
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n27(c) }.disabled(true))
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("ProjectColorSwatches", slots: [])
    }
}

#if DEBUG
struct BodyPreview79: PreviewProvider {
    static var previews: some View {
        Projection().start("EditProjectSheet")
    }
}
#endif
