// cursor_ios.InboxStatusTileGrid / Body 0x4bfc430 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected380 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("InboxStatusTileGrid.3", true) ? n4(c) : n7(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n6(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("InboxTile", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Group {
            n11(c)
            n12(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("InboxTile", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("InboxStatusTileGrid.12", true) ? n13(c) : n14(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("InboxTile", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview380: PreviewProvider {
    static var previews: some View {
        Projection().start("InboxStatusTileGrid")
    }
}
#endif
