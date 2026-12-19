// cursor_ios.ProjectTaskTagChip / Body 0x4b1884c / getter 0x10094a314 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected105 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).background { n9(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n5(c)
            n7(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).frame(width: 6.0, height: 6.0, alignment: .center))
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview105: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskTagChip")
    }
}
#endif
