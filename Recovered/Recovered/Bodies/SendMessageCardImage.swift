// cursor_ios.SendMessageCardImage / Body 0x4b3ed6c / getter 0x100a82118 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected190 {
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
        AnyView(n4(c).overlay { n5(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("SendMessageCardImage.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n7(c), n8(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview190: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardImage")
    }
}
#endif
