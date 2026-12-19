// cursor_ios.RemoteControlPairingHero / Body 0x4ae4754 / getter 0x10034aaec / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected26 {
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
        AnyView(HStack {
            n4(c)
            n5(c)
            n8(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "laptopcomputer")) : c.placeholder("Image")
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).frame(width: 24.0, height: 1.5, alignment: .center))
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("Line", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Image(systemName: "iphone")) : c.placeholder("Image")
    }
}

#if DEBUG
struct BodyPreview26: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlPairingHero")
    }
}
#endif
