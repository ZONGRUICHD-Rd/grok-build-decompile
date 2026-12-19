// cursor_ios.MessageSelectTextSheet / Body 0x4b32b7a / getter 0x100a57054 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected169 {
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
        AnyView(NavigationStack {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).background(Color("BgChrome")))
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).textSelection(.enabled))
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
}

#if DEBUG
struct BodyPreview169: PreviewProvider {
    static var previews: some View {
        Projection().start("MessageSelectTextSheet")
    }
}
#endif
