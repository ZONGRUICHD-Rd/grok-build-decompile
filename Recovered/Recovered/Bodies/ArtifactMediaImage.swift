// ArtifactMedia.ArtifactMediaImage / Body 0x4c75cda / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected506 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ArtifactMediaImage.2", true) ? n3(c) : n8(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("ArtifactMediaImage.3", true) ? n4(c) : n7(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.slot(1)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview506: PreviewProvider {
    static var previews: some View {
        Projection().start("ArtifactMediaImage")
    }
}
#endif
