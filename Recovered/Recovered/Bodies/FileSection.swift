// PullRequestReview.FileSection / Body 0x4c47398 / getter 0x10173acf4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected436 {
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
        c.first("FileSection.3", true) ? n4(c) : n27(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n12(c)
            n17(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n10(c)])
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorTextButton", title: "Expand All", slots: []) : c.render("CursorTextButton", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("FileSection.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("FileDetailsPlaceholder", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(LazyVStack(spacing: 0.0) {
            n18(c)
            n19(c)
            n26(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n20(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Group {
            n21(c)
            n23(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("FileSection.21", true) ? n22(c) : AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(Section {
            n24(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("FileSection.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("LazyNativeDiffSectionBody", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n28(c)
            n34(c)
            n39(c)
        })
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).padding())
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n32(c)])
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorTextButton", title: "Expand All", slots: []) : c.render("CursorTextButton", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("FileSection.34", true) ? n35(c) : AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).padding())
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("FileDetailsPlaceholder", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n40(c)
            n41(c)
            n47(c)
        })
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n42(c) })
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(Group {
            n43(c)
            n45(c)
        })
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("FileSection.43", true) ? n44(c) : AnyView(EmptyView())
    }
    static func n44(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("ReviewDiffCard", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
}

#if DEBUG
struct BodyPreview436: PreviewProvider {
    static var previews: some View {
        Projection().start("FileSection")
    }
}
#endif
