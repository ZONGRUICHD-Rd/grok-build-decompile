// cursor_ios.ProjectInviteSheet / Body 0x4b14092 / getter 0x100926384 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected91 {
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetNavigationStack", slots: [n6(c)])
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
        c.render("MenuSections", slots: [n11(c)])
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Group {
            n12(c)
            n36(c)
            n42(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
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
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Group {
            n21(c)
            n23(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n22(c) })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("ProjectInviteChipView", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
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
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n36(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n37(c), n38(c)])
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("ProjectInviteCandidate")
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
        c.render("ProjectInviteCandidateRow", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.first("ProjectInviteSheet.42", true) ? n43(c) : AnyView(EmptyView())
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).padding())
    }
    static func n45(_ c: Projection) -> AnyView {
        c.candidate("Invite to Project", "Text")
    }
}

#if DEBUG
struct BodyPreview91: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectInviteSheet")
    }
}
#endif
