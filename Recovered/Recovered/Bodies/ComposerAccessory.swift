// cursor_ios.ComposerAccessory / Body 0x4b75976 / getter 0x100b91430 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected269 {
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
        AnyView(ZStack {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("ComposerAccessory.5", true) ? n6(c) : AnyView(EmptyView())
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
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n13(c)
            n42(c)
        })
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
        AnyView(Group {
            n17(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("ComposerAccessory.17", true) ? n18(c) : n35(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("ComposerAccessory.18", false) ? n19(c) : n27(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).fixedSize())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("ComposerAccessory.22", true) ? n23(c) : n26(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n24(c)
            n25(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("VoiceCallReturnChip", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n26(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).fixedSize())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("ComposerAccessory.30", true) ? n31(c) : n34(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n32(c)
            n33(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        c.render("VoiceCallReturnChip", slots: [])
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("PlanTrayCard", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("PlanTrayCard", slots: [])
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n38(c)
            n39(c)
        })
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("QuickActionBar", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("ComposerAccessory.39", true) ? n40(c) : AnyView(EmptyView())
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("ChatScrollToLatestButton", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview269: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerAccessory")
    }
}
#endif
