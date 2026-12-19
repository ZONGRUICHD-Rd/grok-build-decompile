// PullRequestReview.ChecksView / Body 0x4c42aa6 / getter 0x1017064dc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected413 {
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
        AnyView(NavigationStack {
            n4(c)
        })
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
        AnyView(Group {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("ChecksView.8", true) ? n9(c) : n13(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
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
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n20(c)])
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("ChecksView.20", false) ? n21(c) : n26(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.candidate("Checks", "Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n27(c) })
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n29(c), n30(c)])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.placeholder("PRCheck")
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).buttonStyle(.plain))
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n33(c) }.disabled(true))
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview413: PreviewProvider {
    static var previews: some View {
        Projection().start("ChecksView")
    }
}
#endif
