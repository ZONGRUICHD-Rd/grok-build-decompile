// CursorUI.MenuCellMenuPicker / Body 0x4c863da / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected570 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
            n6(c)
            n8(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("MenuCellMenuPicker.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("MenuCellMenuPicker.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Swift.S")
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("MenuCellMenuPicker.9", true) ? n10(c) : n13(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview570: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellMenuPicker")
    }
}
#endif
