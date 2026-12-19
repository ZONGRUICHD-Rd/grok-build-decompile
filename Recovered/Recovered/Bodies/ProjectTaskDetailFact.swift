// cursor_ios.ProjectTaskDetailFact / Body 0x4b18790 / getter 0x100944e28 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected104 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack(alignment: .firstTextBaseline, spacing: 12.0) {
            n2(c)
            n4(c)
            n8(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).frame(width: 64.0, alignment: .leading))
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview104: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskDetailFact")
    }
}
#endif
