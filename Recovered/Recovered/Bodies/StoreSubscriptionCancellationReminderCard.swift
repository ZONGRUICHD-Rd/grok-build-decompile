// cursor_ios.StoreSubscriptionCancellationReminderCard / Body 0x4bade42 / getter 0x100d83884 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected338 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).overlay { n17(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n4(c))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).buttonStyle(.plain))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n8(c) }.disabled(true))
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n10(c)
            n12(c)
            n15(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0))) : c.render("CursorIconView", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.candidate("You are paying for more than one subscription.", "Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0))) : c.render("CursorIconView", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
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
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).overlay { n35(c) })
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).background { n32(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).labelStyle(.iconOnly))
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(Label { n30(c) } icon: { n31(c) })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.candidate("Dismiss", "Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).overlay { n34(c) })
    }
    static func n33(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n34(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview338: PreviewProvider {
    static var previews: some View {
        Projection().start("StoreSubscriptionCancellationReminderCard")
    }
}
#endif
