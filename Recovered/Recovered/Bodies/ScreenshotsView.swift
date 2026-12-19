// cursor_ios.ScreenshotsView / Body 0x4b9b852 / getter 0x100cd6df8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected311 {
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).safeAreaInset(edge: .bottom) { n14(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n12(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ScreenshotsView.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("SelectablePhotoItem", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("ScreenshotsView.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("PhotoSelectionActions", slots: [])
    }
}

#if DEBUG
struct BodyPreview311: PreviewProvider {
    static var previews: some View {
        Projection().start("ScreenshotsView")
    }
}
#endif
