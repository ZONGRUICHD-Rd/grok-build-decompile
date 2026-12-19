// cursor_ios.SendMessageCardRow / Body 0x4b40772 / getter 0x100a8bf2c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected194 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).overlay { n15(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).padding(.vertical, 10.0))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding(.horizontal, 8.0))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack(spacing: 12.0) {
            n7(c)
            n12(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).overlay { n10(c) })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("SendMessageCardMarker", slots: [])
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("SendMessageCardRow.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ChatCellControlButton", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("SendMessageCardRow.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("ChatCellControlButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview194: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardRow")
    }
}
#endif
