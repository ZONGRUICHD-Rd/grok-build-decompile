// cursor_ios.PlanDetailTodoList / Body 0x4b3c0ae / getter 0x100a726c0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected180 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n2(c)])
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("PlanTodoMenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview180: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanDetailTodoList")
    }
}
#endif
