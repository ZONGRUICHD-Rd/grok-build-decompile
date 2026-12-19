// cursor_ios.ToolDetailRow / Body 0x4b2733e / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected149 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n12(c)
            n20(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ToolDetailRow.2", true) ? n3(c) : AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n5(c)
            n6(c)
            n10(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ToolDetailRow.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ToolDetailRow.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("EditDiffStatsBadge", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ToolDetailRow.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n18(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n19(c) })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("ToolDetailRow.20", true) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).padding())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("PlanTodoListView", slots: [])
    }
}

#if DEBUG
struct BodyPreview149: PreviewProvider {
    static var previews: some View {
        Projection().start("ToolDetailRow")
    }
}
#endif
