// ArtifactMedia.ArtifactVideoSplashImage / Body 0x4c76bc4 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected509 {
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
        AnyView(Group {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ArtifactVideoSplashImage.5", true) ? n6(c) : n15(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ArtifactVideoSplashImage.6", false) ? n7(c) : n12(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n13(c), n14(c)])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview509: PreviewProvider {
    static var previews: some View {
        Projection().start("ArtifactVideoSplashImage")
    }
}
#endif
