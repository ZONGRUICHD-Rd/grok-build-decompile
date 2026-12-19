// PullRequestReview.DeploymentsList / Body 0x4c43264 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected416 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n4(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Group {
            n5(c)
            n12(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("DeploymentsList.5", true) ? n6(c) : n10(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).buttonStyle(.plain))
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
        c.first("DeploymentsList.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview416: PreviewProvider {
    static var previews: some View {
        Projection().start("DeploymentsList")
    }
}
#endif
