// Billing.PlanActivePaidConfirmationAlert / Body 0x4c25c06 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected397 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n3(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("PlanActivePaidConfirmationAlert.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("DelayedSpinner", slots: [])
    }
}

#if DEBUG
struct BodyPreview397: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanActivePaidConfirmationAlert")
    }
}
#endif
