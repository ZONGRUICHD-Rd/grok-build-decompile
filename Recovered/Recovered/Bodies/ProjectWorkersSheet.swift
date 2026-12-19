// cursor_ios.ProjectWorkersSheet / Body 0x4b1a12a / getter 0x10095c158 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected119 {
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ProjectWorkersSheet.5", false) ? n6(c) : n7(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetNavigationStack", slots: [n8(c)])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ProjectWorkersSheet.10", true) ? n11(c) : n25(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ProjectWorkersSheet.11", true) ? n12(c) : n24(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).scrollIndicators(.hidden))
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).listStyle(.plain))
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(List {
            n18(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n19(c) })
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
        c.render("AgentCell", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("ProjectWorkersSheet.25", true) ? n26(c) : n27(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
}

#if DEBUG
struct BodyPreview119: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectWorkersSheet")
    }
}
#endif
