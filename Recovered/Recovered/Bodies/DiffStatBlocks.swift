// cursor_ios.DiffStatBlocks / Body 0x4b05f8e / getter 0x1008be054 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected68 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n4(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n6(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview68: PreviewProvider {
    static var previews: some View {
        Projection().start("DiffStatBlocks")
    }
}
#endif
