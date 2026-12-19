// MarkupEditor.MarkupToolPicker / Body 0x4c313f6 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected406 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n12(c)
        })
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
        AnyView(Button(action: {}) { n6(c) }.disabled(true))
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).labelStyle(.iconOnly))
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Label { n9(c) } icon: { n10(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n14(c)
            n23(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n17(c) }.disabled(true))
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).labelStyle(.iconOnly))
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Label { n20(c) } icon: { n21(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n26(c) }.disabled(true))
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).labelStyle(.iconOnly))
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(Label { n29(c) } icon: { n30(c) })
    }
    static func n29(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview406: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkupToolPicker")
    }
}
#endif
