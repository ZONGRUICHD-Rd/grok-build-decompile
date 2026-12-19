// cursor_ios.SkeletonTurn / Body 0x4b2066c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected134 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n5(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n3(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("RoundedRectangle")
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n7(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("RoundedRectangle")
    }
}

#if DEBUG
struct BodyPreview134: PreviewProvider {
    static var previews: some View {
        Projection().start("SkeletonTurn")
    }
}
#endif
