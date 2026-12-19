// cursor_ios.RemoteControlTrustPendingView / Body 0x4ae4e12 / getter 0x1003bcfd4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected28 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n4(c)
            n6(c)
            n8(c)
            n11(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.candidate("Approve on your computer", "Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("Authorize This Device", "Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Waiting for approval…", "Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("RemoteControlTrustPendingView.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview28: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlTrustPendingView")
    }
}
#endif
