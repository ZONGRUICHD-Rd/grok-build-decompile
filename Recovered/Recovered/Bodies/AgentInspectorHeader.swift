// cursor_ios.AgentInspectorHeader / Body 0x4afee14 / getter 0x10087d0fc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected55 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n4(c)
            n25(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n19(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("AgentInspectorHeader.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("AgentInspectorHeader.7", true) ? n8(c) : n14(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).buttonStyle(.plain))
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n12(c) }.disabled(true))
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("ProjectWorkerActivityIcon", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).buttonStyle(.plain))
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n17(c) }.disabled(true))
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("ProjectWorkerActivityIcon", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("CopyableMetadataValueModifier", base: n20(c))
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
        c.placeholder("Text")
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n26(c)
            n27(c)
            n29(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("AgentInspectorHeader.27", true) ? n28(c) : AnyView(EmptyView())
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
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
        c.render("CircleIconDisc", slots: [])
    }
}

#if DEBUG
struct BodyPreview55: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentInspectorHeader")
    }
}
#endif
