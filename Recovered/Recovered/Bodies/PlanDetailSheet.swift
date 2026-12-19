// cursor_ios.PlanDetailSheet / Body 0x4b3c154 / getter 0x100a73fb8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected181 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).safeAreaInset(edge: .bottom) { n8(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "plan.sheet.close") } })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("PlanDetailContent", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("PlanDetailSheet.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("PlanBuildButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview181: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanDetailSheet")
    }
}
#endif
