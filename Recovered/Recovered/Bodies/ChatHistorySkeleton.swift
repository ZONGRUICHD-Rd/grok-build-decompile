// cursor_ios.ChatHistorySkeleton / Body 0x4b201d4 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected133 {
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
        AnyView(GeometryReader { _ in
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n12(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n11(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("SkeletonTurn", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ChatHistorySkeleton.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview133: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatHistorySkeleton")
    }
}
#endif
