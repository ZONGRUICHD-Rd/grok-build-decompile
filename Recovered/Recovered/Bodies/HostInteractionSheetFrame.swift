// Questionnaire.HostInteractionSheetFrame / Body 0x4c79e0a / getter 0x101a9c1f4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected511 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("HostInteractionSheetFrame.1", false) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetNavigationStack", slots: [n4(c)])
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
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack(alignment: .center, spacing: 0.0) {
            n9(c)
            n10(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.slot(1)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding(.vertical, 12.0))
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding(.horizontal, 20.0))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(HStack(alignment: .center, spacing: 0.0) {
            n14(c)
            n15(c)
            n16(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        c.slot(2)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.slot(3)
    }
}

#if DEBUG
struct BodyPreview511: PreviewProvider {
    static var previews: some View {
        Projection().start("HostInteractionSheetFrame")
    }
}
#endif
