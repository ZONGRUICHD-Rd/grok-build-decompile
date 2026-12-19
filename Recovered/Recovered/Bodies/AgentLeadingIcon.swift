// cursor_ios.AgentLeadingIcon / Body 0x4afffdc / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected58 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("AgentLeadingIcon.1", true) ? n2(c) : n13(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("AgentLeadingIcon.2", false) ? n3(c) : n8(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("AgentLeadingIcon.3", true) ? n4(c) : n6(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("AgentLeadingIcon.8", false) ? n9(c) : n11(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 20.0))) : c.render("CursorIconView", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("AgentLeadingIcon.13", true) ? n14(c) : n18(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("AgentLeadingIcon.14", true) ? n15(c) : n16(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("WorkingDotsView", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_ICON_ORDER"] == "1" ? AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 20.0))) : c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview58: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentLeadingIcon")
    }
}
#endif
