// cursor_ios.InboxRemoteControlRows / Body 0x4bfb536 / getter 0x100f15134 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected377 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
            n11(c)
        })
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
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n9(c)])
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("CursorIconButton", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("InboxRemoteControlRows.11", false) ? n12(c) : n25(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("InboxRemoteControlRows.12", false) ? n13(c) : n19(c)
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
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("InlineLoadingRow", slots: [])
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
        c.render("MenuCell", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("InboxRemoteControlRows.25", false) ? n26(c) : n32(c)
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
        c.render("MenuCell", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n33(c) })
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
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
        AnyView(n42(c).buttonStyle(.plain))
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n43(c) }.disabled(true))
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("RemoteControlComputerCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview377: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxRemoteControlRows")
    }
}
#endif
