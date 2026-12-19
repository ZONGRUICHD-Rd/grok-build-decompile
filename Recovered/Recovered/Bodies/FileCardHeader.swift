// CursorUI.FileCardHeader / Body 0x4c824b2 / getter 0x101ad6ec0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected541 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n17(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n15(c)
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
        AnyView(HStack {
            n7(c)
            n8(c)
            n10(c)
            n11(c)
            n13(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("FileCardDisclosureChevron", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("FileCardHeaderLabel", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("FileCardHeader.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("FileCardGeneratedBadge", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("FileCardHeader.13", true) ? n14(c) : AnyView(EmptyView())
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("Diff", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("FileCardMenu", slots: [])
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("FileCardHeader.17", true) ? n18(c) : AnyView(EmptyView())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("FileCardHairline", slots: [])
    }
}

#if DEBUG
struct BodyPreview541: PreviewProvider {
    static var previews: some View {
        Projection().start("FileCardHeader")
    }
}
#endif
