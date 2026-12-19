// CursorUI.MenuSectionErrorRow / Body 0x4c85af6 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected568 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n4(c)
            n5(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.candidate("Retry", "Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("MenuSectionErrorRow.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("MenuSectionErrorRow.6", true) ? n7(c) : n12(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n11(c) }.disabled(true))
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n15(c) }.disabled(true))
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview568: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuSectionErrorRow")
    }
}
#endif
