// cursor_ios.LiveWorkedSection / Body 0x4b25988 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected143 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("LiveWorkedSection.0", false) ? n1(c) : n8(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).buttonStyle(.plain))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n4(c) }.disabled(true))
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
        c.render("ShinyText", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n9(c)
            n24(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("LiveWorkedSection.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).buttonStyle(.plain))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n14(c) }.disabled(true))
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n17(c)
            n18(c)
            n20(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("ShinyText", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("LiveWorkedSection.18", true) ? n19(c) : AnyView(EmptyView())
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("LiveWorkedSection.20", true) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).foregroundStyle(Color("IconTertiary")))
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("LiveWorkedSection.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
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
        AnyView(n31(c).fixedSize())
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n32(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n33(c) })
    }
    static func n33(_ c: Projection) -> AnyView {
        c.first("LiveWorkedSection.33", false) ? n34(c) : n37(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).padding())
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("LiveWorkedSection.37", true) ? n38(c) : n42(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).buttonStyle(.plain))
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n41(c) }.disabled(true))
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("ToolDetailRow", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("ToolDetailRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview143: PreviewProvider {
    static var previews: some View {
        Projection().start("LiveWorkedSection")
    }
}
#endif
