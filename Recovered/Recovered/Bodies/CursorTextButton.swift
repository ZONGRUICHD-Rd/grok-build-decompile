// CursorUI.CursorTextButton / Body 0x4c80aec / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected527 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n2(c) }.disabled(true))
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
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
        AnyView(HStack {
            n8(c)
            n11(c)
            n21(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("CursorTextButton.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("CursorTextButton.11", true) ? n12(c) : n20(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("CursorTextButton.12", false) ? n13(c) : n16(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("CursorTextButton.21", true) ? n22(c) : AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview527: PreviewProvider {
    static var previews: some View {
        Projection().start("CursorTextButton")
    }
}
#endif
