// cursor_ios.PlanDetailContent / Body 0x4b3b74a / getter 0x100a7068c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected179 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("PlanDetailContent.3", false) ? n4(c) : n12(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ScrollView {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n8(c)
            n10(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("PlanDetailContent.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("PlanDetailTodoList", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("PlanDetailContent.12", false) ? n13(c) : n21(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("PlanDetailContent.13", true) ? n14(c) : n19(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(ScrollView {
            n16(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("PlanDetailContent.21", false) ? n22(c) : n25(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("PlanDetailContent.25", false) ? n26(c) : n28(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview179: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanDetailContent")
    }
}
#endif
