// cursor_ios.SendMessageCardImageTiles / Body 0x4b3d176 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected188 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(ScrollViewReader { _ in
            n1(c)
        })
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
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).fixedSize())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("SendMessageCardOptionElement", slots: [n14(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("SendMessageCardImageTile", slots: [])
    }
}

#if DEBUG
struct BodyPreview188: PreviewProvider {
    static var previews: some View {
        Projection().start("SendMessageCardImageTiles")
    }
}
#endif
