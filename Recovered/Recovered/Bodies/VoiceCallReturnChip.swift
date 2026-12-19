// cursor_ios.VoiceCallReturnChip / Body 0x4bbfce8 / getter 0x100de1244 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected353 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("VoiceCallReturnChip.0", true) ? n1(c) : AnyView(EmptyView())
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).frame(height: 44.0, alignment: .center))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
            n9(c)
            n19(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n13(c)
            n17(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).fixedSize())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("VoiceCallReturnChip.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("CursorButton", title: "Return", slots: [])
    }
}

#if DEBUG
struct BodyPreview353: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallReturnChip")
    }
}
#endif
