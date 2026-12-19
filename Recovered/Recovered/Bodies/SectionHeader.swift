// CursorUI.SectionHeader / Body 0x4c8956e / getter 0x101b2c7bc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected594 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack(alignment: .center, spacing: 8.0) {
            n3(c)
            n33(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("SectionHeader.3", true) ? n4(c) : n18(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n7(c)
            n10(c)
            n14(c)
            n16(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("SectionHeader.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("SectionHeader.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("SectionHeader.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n22(c)
            n25(c)
            n29(c)
            n31(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("SectionHeader.25", true) ? n26(c) : AnyView(EmptyView())
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("SectionHeader.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.title.map { AnyView(Text(verbatim: $0)) } ?? c.placeholder("Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        c.first("SectionHeader.31", true) ? n32(c) : AnyView(EmptyView())
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n33(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview594: PreviewProvider {
    static var previews: some View {
        Projection().start("SectionHeader")
    }
}
#endif
