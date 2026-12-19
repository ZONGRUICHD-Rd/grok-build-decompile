// cursor_ios.ProfileAccountsSection / Body 0x4ba92f0 / getter 0x100d6516c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected326 {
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
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n5(c)])
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n8(c)
            n47(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n12(c)
            n36(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).buttonStyle(.plain))
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n16(c) }.disabled(true))
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n18(c)
            n19(c)
            n35(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("AvatarView", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n20(c)
            n32(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n21(c)
            n23(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.candidate("Couldn't add account", "Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n26(c)
            n29(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0))) : c.render("CursorIconView", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("ProfileAccountsSection.32", true) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.candidate("OK", "Text")
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(Menu { n42(c) } label: { n38(c) })
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0))) : c.render("CursorIconView", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n44(c) }.disabled(true))
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(Label { n45(c) } icon: { n46(c) })
    }
    static func n45(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n46(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("ProfileAccountsSection.47", true) ? n48(c) : AnyView(EmptyView())
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        AnyView(n50(c).buttonStyle(.plain))
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n51(c) }.disabled(true))
    }
    static func n51(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview326: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileAccountsSection")
    }
}
#endif
