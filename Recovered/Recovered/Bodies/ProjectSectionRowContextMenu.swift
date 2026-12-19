// cursor_ios.ProjectSectionRowContextMenu / Body 0x4b1768a / getter 0x10093e1d4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected98 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
            n7(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ProjectSectionRowContextMenu.1", true) ? n2(c) : AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n4(c) }.disabled(true))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Label { n5(c) } icon: { n6(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.candidate("Unpin", "Text")
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ProjectSectionRowContextMenu.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Group {
            n9(c)
            n38(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Menu { n14(c)
            n21(c)
            n32(c)
            n33(c) } label: { n11(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Label { n12(c) } icon: { n13(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Pin", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n16(c) }.disabled(true))
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("ProjectSectionRowContextMenu.16", true) ? n17(c) : n20(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Label { n18(c) } icon: { n19(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.candidate("Projects", "Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.candidate("Move to Section", "Text")
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("ProjectSectionRowContextMenu.21", true) ? n22(c) : AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(Group {
            n23(c)
            n24(c)
        })
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(Divider())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n25(c) })
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n27(c) }.disabled(true))
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("ProjectSectionRowContextMenu.27", true) ? n28(c) : n31(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(Label { n29(c) } icon: { n30(c) })
    }
    static func n29(_ c: Projection) -> AnyView {
        c.candidate("Remove from Section", "Text")
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(Divider())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n35(c) }.disabled(true))
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Label { n36(c) } icon: { n37(c) })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("ProjectSectionRowContextMenu.38", true) ? n39(c) : AnyView(EmptyView())
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n41(c) }.disabled(true))
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(Label { n42(c) } icon: { n43(c) })
    }
    static func n42(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n43(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
}

#if DEBUG
struct BodyPreview98: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectSectionRowContextMenu")
    }
}
#endif
