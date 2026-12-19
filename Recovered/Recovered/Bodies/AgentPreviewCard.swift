// cursor_ios.AgentPreviewCard / Body 0x4b01582 / getter 0x1008ae298 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected61 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n9(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("AgentPreviewCard.9", true) ? n10(c) : n25(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("AgentPreviewCard.10", true) ? n11(c) : n19(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n16(c)
            n17(c)
            n18(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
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
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).fixedSize())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
}

#if DEBUG
struct BodyPreview61: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentPreviewCard")
    }
}
#endif
