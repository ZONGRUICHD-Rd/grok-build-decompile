// cursor_ios.SideChatsSheet / Body 0x4b1c37a / getter 0x1009712e8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected126 {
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
        c.first("SideChatsSheet.3", false) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        c.first("SideChatsSheet.9", true) ? n10(c) : n43(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("SideChatsSheet.10", true) ? n11(c) : n42(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).scrollIndicators(.hidden))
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
        AnyView(n17(c).listStyle(.plain))
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(List {
            n18(c)
            n37(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("SideChatsSheet.18", true) ? n19(c) : AnyView(EmptyView())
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
        AnyView(n24(c).buttonStyle(.plain))
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n25(c) }.disabled(true))
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).padding())
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n29(c)
            n32(c)
            n36(c)
        })
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).frame(width: 24.0, height: 24.0, alignment: .center))
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n33(c)
            n35(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.candidate("Side Chats", "Text")
    }
    static func n35(_ c: Projection) -> AnyView {
        c.candidate("New Side Chat", "Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n38(c) })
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
        c.render("AgentCell", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("SideChatsSheet.43", true) ? n44(c) : n45(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        c.render("EmptyStateView", slots: [])
    }
    static func n45(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
}

#if DEBUG
struct BodyPreview126: PreviewProvider {
    static var previews: some View {
        Projection().start("SideChatsSheet")
    }
}
#endif
