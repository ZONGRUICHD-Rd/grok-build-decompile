// Avatars.Facepile / Body 0x4c65540 / getter 0x10188a688 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected481 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("Pile", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
            n8(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).background { n6(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("Facepile.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).background { n14(c) })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).overlay { n13(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview481: PreviewProvider {
    static var previews: some View {
        Projection().start("Facepile")
    }
}
#endif
