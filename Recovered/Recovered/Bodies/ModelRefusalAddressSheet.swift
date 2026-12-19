// cursor_ios.ModelRefusalAddressSheet / Body 0x4ba120a / getter 0x100d12094 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected319 {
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
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n8(c)
            n9(c)
            n11(c)
            n15(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).fixedSize())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("BuyCreditsOnWebNotice", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n16(c)
            n19(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("ModelRefusalAddressSheet.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview319: PreviewProvider {
    static var previews: some View {
        Projection().start("ModelRefusalAddressSheet")
    }
}
#endif
