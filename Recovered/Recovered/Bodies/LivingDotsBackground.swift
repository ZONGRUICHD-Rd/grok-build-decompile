// CursorUI.LivingDotsBackground / Body 0x4c8520a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected565 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n1(c)
        })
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n7(c)
            n8(c)
            n13(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("LivingDotsBackground.8", false) ? n9(c) : n12(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("MeshGradient")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("TimelineView")
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("GameOfLifeMetalView", slots: [])
    }
}

#if DEBUG
struct BodyPreview565: PreviewProvider {
    static var previews: some View {
        Projection().start("LivingDotsBackground")
    }
}
#endif
