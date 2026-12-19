// cursor_ios.RemoteControlNoticeStrip / Body 0x4ae7fd4 / getter 0x1003d0eac / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected36 {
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
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n9(c)
            n16(c)
            n17(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).frame(width: 22.0, height: 20.0, alignment: .center))
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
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
        c.candidate("Retry", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("RemoteControlNoticeStrip.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).fixedSize())
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("RemoteControlNoticeStrip.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n22(c) }.disabled(true))
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview36: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlNoticeStrip")
    }
}
#endif
