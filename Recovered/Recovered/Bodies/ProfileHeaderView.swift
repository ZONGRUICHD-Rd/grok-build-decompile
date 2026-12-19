// cursor_ios.ProfileHeaderView / Body 0x4baca92 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected334 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n8(c)
            n19(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n4(c)
            n5(c)
            n7(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n9(c)
            n16(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n13(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ProfileHeaderView.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ProfileHeaderView.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("ProfileHeaderView.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview334: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileHeaderView")
    }
}
#endif
