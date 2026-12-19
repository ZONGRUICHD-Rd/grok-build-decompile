// cursor_ios.ComposerHost / Body 0x4b78804 / getter 0x100ba37e0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected273 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).background { n42(c) })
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
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).safeAreaInset(edge: .bottom) { n26(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).overlay { n18(c) })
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
        c.slot(0)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("ComposerHost.18", true) ? n19(c) : AnyView(EmptyView())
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
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("ComposerHostBar", slots: [n27(c), n41(c)])
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).background { n40(c) })
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).padding())
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.first("ComposerHost.33", false) ? n34(c) : n37(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("ComposerStack", slots: [n35(c), n36(c)])
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("ComposerAccessory", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("Composer", slots: [])
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n38(c)
            n39(c)
        })
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("ComposerAccessory", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.render("Composer", slots: [])
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("SafeAreaBarDriftHealer", slots: [])
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("ReadOnlyScrollToLatestDock", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("WindowReader", slots: [])
    }
}

#if DEBUG
struct BodyPreview273: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerHost")
    }
}
#endif
