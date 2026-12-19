// cursor_ios.ActionRow / Body 0x4b2f72a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected159 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n19(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n4(c)
            n9(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).frame(width: 16.0, alignment: .center))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).foregroundStyle(Color("IconTertiary")))
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n13(c)
            n16(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).fixedSize())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ActionRow.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).fixedSize())
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("ActionRow.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).fixedSize())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("ActionRow.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview159: PreviewProvider {
    static var previews: some View {
        Projection().start("ActionRow")
    }
}
#endif
