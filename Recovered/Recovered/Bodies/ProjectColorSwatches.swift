// cursor_ios.ProjectColorSwatches / Body 0x4b11cf4 / getter 0x100914b54 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected85 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n6(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.candidate("Color", "Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n8(c) })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).buttonStyle(.plain))
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n11(c) }.disabled(true))
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).overlay { n18(c) })
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).frame(width: 26.0, height: 26.0, alignment: .center))
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview85: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectColorSwatches")
    }
}
#endif
