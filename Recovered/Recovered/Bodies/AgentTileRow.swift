// cursor_ios.AgentTileRow / Body 0x4b06d44 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected71 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("AgentTileRow.2", true) ? n3(c) : n10(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(LazyHStack(alignment: .top) {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("AgentTile", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview71: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentTileRow")
    }
}
#endif
