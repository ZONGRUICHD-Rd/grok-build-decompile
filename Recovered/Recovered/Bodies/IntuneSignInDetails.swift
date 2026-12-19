// cursor_ios.IntuneSignInDetails / Body 0x4ade080 / getter 0x1001f2d88 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected15 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
            n8(c)
            n17(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("IntuneSignInDetails.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).fixedSize())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("Use a different work account", "Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("IntuneSignInDetails.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Group {
            n10(c)
            n13(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Microsoft Intune diagnostics", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n16(c) }.disabled(true))
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n20(c) }.disabled(true))
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview15: PreviewProvider {
    static var previews: some View {
        Projection().start("IntuneSignInDetails")
    }
}
#endif
