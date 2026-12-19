// cursor_ios.SendMessageCardCross / Body 0x4b44476 / getter 0x100a99688 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected197 {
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
        AnyView(n4(c).overlay { n8(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("ChatCellControlButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview197: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardCross")
    }
}
#endif
