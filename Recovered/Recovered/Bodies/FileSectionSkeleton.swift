// PullRequestReview.FileSectionSkeleton / Body 0x4c48264 / getter 0x101742738 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected438 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
            n8(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n9(c)
            n10(c)
            n28(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n11(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Group {
            n12(c)
            n14(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("FileSectionSkeleton.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n17(c)
            n20(c)
            n22(c)
            n23(c)
            n24(c)
            n25(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0))) : c.render("CursorIconView", slots: [])
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0))) : c.render("CursorIconView", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 20.0))) : c.render("CursorIconView", slots: [])
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
}

#if DEBUG
struct BodyPreview438: PreviewProvider {
    static var previews: some View {
        Projection().start("FileSectionSkeleton")
    }
}
#endif
