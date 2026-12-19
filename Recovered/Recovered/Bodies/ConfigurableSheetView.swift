// cursor_ios.ConfigurableSheetView / Body 0x4aec2b0 / getter 0x1004092a4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected42 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ConfigurableSheetView.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n14(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).overlay { n12(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ConfigurableSheetHero", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n17(c)
            n23(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).fixedSize())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n20(c)
            n21(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.candidate("Close", "Text")
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("ConfigurableSheetView.21", true) ? n22(c) : AnyView(EmptyView())
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview42: PreviewProvider {
    static var previews: some View {
        Projection().start("ConfigurableSheetView")
    }
}
#endif
