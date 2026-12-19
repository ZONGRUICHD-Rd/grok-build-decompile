// ArtifactMedia.ArtifactImageView / Body 0x4c75afe / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected505 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ArtifactImageView.0", true) ? n1(c) : n8(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ArtifactImageView.1", false) ? n2(c) : n5(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("ArtifactMediaImage", slots: [n6(c), n7(c)])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("ArtifactImageView.8", true) ? n9(c) : n10(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview505: PreviewProvider {
    static var previews: some View {
        Projection().start("ArtifactImageView")
    }
}
#endif
