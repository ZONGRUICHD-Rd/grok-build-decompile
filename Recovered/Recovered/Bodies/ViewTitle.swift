// cursor_ios.ViewTitle / Body 0x4b598ee / getter 0x100b095a4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected227 {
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
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding(.top, 16.0))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack(alignment: .leading, spacing: 4.0) {
            n9(c)
            n12(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview227: PreviewProvider {
    static var previews: some View {
        Projection().start("ViewTitle")
    }
}
#endif
