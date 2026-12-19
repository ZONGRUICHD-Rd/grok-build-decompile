// cursor_ios.StartupWarningCard / Body 0x4b1e84c / getter 0x100980da4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected127 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n18(c)
            n21(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n8(c)
            n10(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.candidate("Re-save or delete the environment in the dashboard to stop this warning.", "Text")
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
        AnyView(n14(c).labelStyle(.iconOnly))
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n15(c) }.disabled(true))
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Label { n16(c) } icon: { n17(c) })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.candidate("Manage Environments", "Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).fixedSize())
    }
    static func n20(_ c: Projection) -> AnyView {
        c.candidate("Environment Issue", "Text")
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview127: PreviewProvider {
    static var previews: some View {
        Projection().start("StartupWarningCard")
    }
}
#endif
