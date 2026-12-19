// cursor_ios.BuyCreditsOnWebNotice / Body 0x4b611d0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected249 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n3(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).fixedSize())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("BuyCreditsAddressField", slots: [])
    }
}

#if DEBUG
struct BodyPreview249: PreviewProvider {
    static var previews: some View {
        Projection().start("BuyCreditsOnWebNotice")
    }
}
#endif
