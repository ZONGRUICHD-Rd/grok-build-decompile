// cursor_ios.ProjectInviteChipView / Body 0x4b16642 / getter 0x10092d304 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected92 {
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
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n7(c)
            n10(c)
            n13(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ProjectInviteChipView.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Remove ", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).buttonStyle(.plain))
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n16(c) }.disabled(true))
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).frame(width: 20.0, height: 20.0, alignment: .center))
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 13.0)))
    }
}

#if DEBUG
struct BodyPreview92: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectInviteChipView")
    }
}
#endif
