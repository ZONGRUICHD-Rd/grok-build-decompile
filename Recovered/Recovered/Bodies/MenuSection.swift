// CursorUI.MenuSection / Body 0x4c85912 / getter 0x101b06a84 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected566 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MenuSection.0", true) ? n1(c) : AnyView(EmptyView())
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n3(c)
            n6(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("MenuSection.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n5(c)])
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("MenuSection.6", true) ? n7(c) : n19(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(LazyVStack(alignment: .center, spacing: 0.0) {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("MenuSection.9", false) ? n10(c) : n14(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("MenuSection.10", true) ? n11(c) : n13(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MenuSectionErrorRow", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n15(c) })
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
        c.slot(1)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n21(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("MenuSection.21", false) ? n22(c) : n26(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("MenuSection.22", true) ? n23(c) : n25(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("MenuSectionErrorRow", slots: [])
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n27(c) })
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.slot(1)
    }
}

#if DEBUG
struct BodyPreview566: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuSection")
    }
}
#endif
