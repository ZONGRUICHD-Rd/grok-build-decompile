// cursor_ios.DictationStopGlyph / Body 0x4b7fb48 / getter 0x100be165c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected286 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("DictationStopGlyph.0", true) ? n1(c) : n9(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).frame(width: 24.0, height: 24.0, alignment: .center))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n4(c)
            n6(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Image(systemName: "stop.fill"))
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Image(systemName: "stop.fill"))
    }
}

#if DEBUG
struct BodyPreview286: PreviewProvider {
    static var previews: some View {
        Projection().start("DictationStopGlyph")
    }
}
#endif
