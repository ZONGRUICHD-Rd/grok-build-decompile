// cursor_ios.TodoCard / Body 0x4b3b30c / getter 0x100a6d714 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected174 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n2(c)])
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
            n6(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n4(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("PlanTodoMenuCell", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("TodoCard.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("TodoCard.7", true) ? n8(c) : n11(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ConversationCardCollapseRow", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ConversationCardOverflowRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview174: PreviewProvider {
    static var previews: some View {
        Projection().start("TodoCard")
    }
}
#endif
