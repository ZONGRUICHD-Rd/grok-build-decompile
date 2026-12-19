// PullRequestReview.StatusEmptyState / Body 0x4c64288 / getter 0x10182d0d8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected478 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n18(c)
            n23(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n8(c)
            n13(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).fixedSize())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Review", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).fixedSize())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("StatusEmptyState.18", true) ? n19(c) : AnyView(EmptyView())
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Review", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("StatusEmptyState.23", true) ? n24(c) : AnyView(EmptyView())
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview478: PreviewProvider {
    static var previews: some View {
        Projection().start("StatusEmptyState")
    }
}
#endif
