// cursor_ios.InboxLoadMoreRow / Body 0x4b02170 / getter 0x1008b3bb0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected64 {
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
        c.render("AgentListRowHighlightModifier", base: n5(c))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).buttonStyle(.plain))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n7(c) }.disabled(true))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n10(c)
            n13(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).frame(width: 22.0, height: 20.0, alignment: .center))
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).foregroundStyle(Color("IconTertiary")))
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 20.0)))
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.candidate("More", "Text")
    }
}

#if DEBUG
struct BodyPreview64: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxLoadMoreRow")
    }
}
#endif
