// cursor_ios.AgentInspectorDemosGrid / Body 0x4afef3a / getter 0x10087fa80 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected56 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n4(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).overlay { n7(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ArtifactThumbnailTile", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("AgentInspectorDemosGrid.7", true) ? n8(c) : AnyView(EmptyView())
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
        AnyView(ZStack {
            n12(c)
            n13(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview56: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentInspectorDemosGrid")
    }
}
#endif
