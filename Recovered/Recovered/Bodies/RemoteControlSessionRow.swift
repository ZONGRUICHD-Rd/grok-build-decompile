// cursor_ios.RemoteControlSessionRow / Body 0x4aea9f2 / getter 0x1003c2aa4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected39 {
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
        AnyView(n5(c).overlay { n25(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n9(c)
            n12(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("AgentLeadingIcon", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n13(c)
            n23(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n15(c)
            n19(c)
        })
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
        c.placeholder("Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionRow.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Group {
            n21(c)
            n22(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("AgentRowTimestamp", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("RemoteControlSessionRow.23", true) ? n24(c) : AnyView(EmptyView())
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("AgentStatusView", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("HoverFadingDivider", slots: [])
    }
}

#if DEBUG
struct BodyPreview39: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlSessionRow")
    }
}
#endif
