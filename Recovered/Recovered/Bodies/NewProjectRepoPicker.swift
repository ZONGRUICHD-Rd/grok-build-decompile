// cursor_ios.NewProjectRepoPicker / Body 0x4b10fd0 / getter 0x10090a3a0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected84 {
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
        AnyView(n7(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "newProject.repoPicker.close") } })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).navigationTitle("Workspace"))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { query in n10(c).searchable(text: query, prompt: Text(verbatim: "Workspaces...")) })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).background(Color("BgElevated")))
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).listStyle(.plain))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(List {
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Group {
            n18(c)
            n22(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).buttonStyle(.plain))
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n21(c) }.disabled(true))
    }
    static func n21(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("MenuCell", title: "No Repo", slots: []) : c.render("MenuCell", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n23(c) })
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).buttonStyle(.plain))
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n26(c) }.disabled(true))
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview84: PreviewProvider {
    static var previews: some View {
        Projection().start("NewProjectRepoPicker")
    }
}
#endif
