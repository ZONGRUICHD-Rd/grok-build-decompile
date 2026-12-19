// cursor_ios.WorkerFileSheet / Body 0x4b2faac / getter 0x100a3ec24 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected160 {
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
        AnyView(n6(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "workerFile.close") } })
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
        c.first("WorkerFileSheet.11", true) ? n12(c) : n24(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("WorkerFileSheet.12", false) ? n13(c) : n17(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("WorkerFileSheet.13", false) ? n14(c) : n16(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("LocallyEditedFilePage", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("WorkerFileSheet.17", true) ? n18(c) : n21(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
}

#if DEBUG
struct BodyPreview160: PreviewProvider {
    static var previews: some View {
        Projection().start("WorkerFileSheet")
    }
}
#endif
