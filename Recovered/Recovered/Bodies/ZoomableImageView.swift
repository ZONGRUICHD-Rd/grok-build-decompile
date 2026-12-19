// cursor_ios.ZoomableImageView / Body 0x4b5c3c0 / getter 0x100b160a8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected232 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("ZoomableImageView.3", true) ? n4(c) : n9(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ZoomableImageView.4", true) ? n5(c) : n8(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ZoomableImageScrollView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("MediaLoadFailureView", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
}

#if DEBUG
struct BodyPreview232: PreviewProvider {
    static var previews: some View {
        Projection().start("ZoomableImageView")
    }
}
#endif
