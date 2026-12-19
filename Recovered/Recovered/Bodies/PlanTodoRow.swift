// cursor_ios.PlanTodoRow / Body 0x4b3b5f0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected177 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n1(c)
            n4(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).frame(width: 14.0, height: 14.0, alignment: .center))
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("PlanTodoStatusMarker", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).fixedSize())
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview177: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanTodoRow")
    }
}
#endif
