// PullRequestReview.FailingChecksList / Body 0x4c6382c / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected477 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n14(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n2(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
            n12(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("FailingChecksList.4", true) ? n5(c) : n10(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).buttonStyle(.plain))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("ListItem", slots: [n9(c)])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("OutcomeStatusIndicator", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ListItem", slots: [n11(c)])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("OutcomeStatusIndicator", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("FailingChecksList.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("FailingChecksList.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("FailingChecksList.18", true) ? n19(c) : n22(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).buttonStyle(.plain))
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n21(c) }.disabled(true))
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview477: PreviewProvider {
    static var previews: some View {
        Projection().start("FailingChecksList")
    }
}
#endif
