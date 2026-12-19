// CursorUI.MenuSections / Body 0x4c85a14 / getter 0x101b084c4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected567 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).scrollIndicators(.hidden))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding(.bottom, 12.0))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding(.top, 12.0))
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack(alignment: .leading) {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview567: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuSections")
    }
}
#endif
