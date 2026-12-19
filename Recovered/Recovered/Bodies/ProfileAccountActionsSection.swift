// cursor_ios.ProfileAccountActionsSection / Body 0x4bb91b6 / getter 0x100da516c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected343 {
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
        AnyView(VStack {
            n4(c)
            n6(c)
            n39(c)
            n53(c)
            n60(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("ProfileAccountActionsSection.4", true) ? n5(c) : AnyView(EmptyView())
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("IntuneSettingsSection", slots: [])
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n7(c)
            n9(c)
            n36(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n8(c)])
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n15(c)
            n19(c)
            n24(c)
            n28(c)
            n32(c)
        })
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
        c.render("MenuCell", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).buttonStyle(.plain))
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n18(c) }.disabled(true))
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("ProfileAccountActionsSection.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).buttonStyle(.plain))
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n23(c) }.disabled(true))
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).buttonStyle(.plain))
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n27(c) }.disabled(true))
    }
    static func n27(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).buttonStyle(.plain))
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n31(c) }.disabled(true))
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(NavigationLink { n35(c) } label: { n34(c) })
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: "Acknowledgements", slots: [])
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("AcknowledgementsView", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).fixedSize())
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("ProfileAccountActionsSection.39", true) ? n40(c) : AnyView(EmptyView())
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n41(c)
            n43(c)
        })
    }
    static func n41(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("SectionHeader", title: "More", slots: [n42(c)]) : c.render("SectionHeader", slots: [n42(c)])
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).padding())
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n45(c)
            n47(c)
        })
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("ProfileAccountActionsSection.45", true) ? n46(c) : AnyView(EmptyView())
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("AppIconPickerRow", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("ProfileAccountActionsSection.47", true) ? n48(c) : AnyView(EmptyView())
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).buttonStyle(.plain))
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n52(c) }.disabled(true))
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        c.first("ProfileAccountActionsSection.53", true) ? n54(c) : AnyView(EmptyView())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n55(c)
            n57(c)
        })
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n56(c)])
    }
    static func n56(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).padding())
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n59(c)
        })
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("DeleteAccountRow", slots: [])
    }
    static func n60(_ c: Projection) -> AnyView {
        c.render("ProfileAppVersionFooter", slots: [])
    }
}

#if DEBUG
struct BodyPreview343: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileAccountActionsSection")
    }
}
#endif
