// Billing.PurchaseSuccessView / Body 0x4c20a60 / getter 0x10107940c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected392 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n4(c)
            n7(c)
            n8(c)
            n11(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("You're on ", "Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).fixedSize())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Your plan is active across every device you're signed in to.", "Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("CursorButton", title: "Done", slots: [])
    }
}

#if DEBUG
struct BodyPreview392: PreviewProvider {
    static var previews: some View {
        Projection().start("PurchaseSuccessView")
    }
}
#endif
