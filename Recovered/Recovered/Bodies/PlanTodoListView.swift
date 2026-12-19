// cursor_ios.PlanTodoListView / Body 0x4b3b594 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected176 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n2(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("PlanTodoRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview176: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanTodoListView")
    }
}
#endif
