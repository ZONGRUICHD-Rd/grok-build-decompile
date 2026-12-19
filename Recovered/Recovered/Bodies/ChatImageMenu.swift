// cursor_ios.ChatImageMenu / Body 0x4b56972 / getter 0x100af7194 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected219 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
            n7(c)
            n12(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ChatImageMenu.1", true) ? n2(c) : AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n4(c) }.disabled(true))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Label { n5(c) } icon: { n6(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.candidate("Save to Photos", "Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n9(c) }.disabled(true))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Label { n10(c) } icon: { n11(c) })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Copy", "Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n14(c) }.disabled(true))
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(Label { n15(c) } icon: { n16(c) })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.candidate("Share", "Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
}

#if DEBUG
struct BodyPreview219: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatImageMenu")
    }
}
#endif
