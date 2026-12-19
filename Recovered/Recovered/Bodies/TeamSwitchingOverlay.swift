// cursor_ios.TeamSwitchingOverlay / Body 0x4ad6dcc / getter 0x1000a7c04 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected7 {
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
        AnyView(ZStack {
            n4(c)
            n6(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n7(c)
            n8(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.candidate("Switching to ", "Text")
    }
}

#if DEBUG
struct BodyPreview7: PreviewProvider {
    static var previews: some View {
        Projection().start("TeamSwitchingOverlay")
    }
}
#endif
