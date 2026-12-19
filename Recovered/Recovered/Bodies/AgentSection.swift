// cursor_ios.AgentSection / Body 0x4b02064 / getter 0x1008b1750 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected63 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
            n41(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("AgentSection.1", true) ? n2(c) : AnyView(EmptyView())
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("AgentSection.2", true) ? n3(c) : n24(c)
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
        c.first("AgentSection.6", true) ? n7(c) : n16(c)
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
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n15(c)])
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).padding())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n23(c)])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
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
        c.first("AgentSection.27", true) ? n28(c) : n35(c)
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
        AnyView(n32(c).padding())
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).padding())
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n34(c)])
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).padding())
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).padding())
    }
    static func n39(_ c: Projection) -> AnyView {
        c.render("SectionHeader", slots: [n40(c)])
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n41(_ c: Projection) -> AnyView {
        c.first("AgentSection.41", true) ? n42(c) : AnyView(EmptyView())
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n43(c) })
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        c.slot(1)
    }
}

#if DEBUG
struct BodyPreview63: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentSection")
    }
}
#endif
