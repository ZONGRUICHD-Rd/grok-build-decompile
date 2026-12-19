// cursor_ios.ToolStatusLine / Body 0x4b258fe / getter 0x1009f46bc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected142 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).buttonStyle(.plain))
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n3(c) }.disabled(true))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n7(c)
            n11(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ShinyText", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ToolStatusLine.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ToolStatusLine.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview142: PreviewProvider {
    static var previews: some View {
        Projection().start("ToolStatusLine")
    }
}
#endif
