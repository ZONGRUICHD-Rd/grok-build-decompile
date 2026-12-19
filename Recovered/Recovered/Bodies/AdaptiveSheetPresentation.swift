// CursorUI.AdaptiveSheetPresentation / Body 0x4c88bf6 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected584 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).background { n13(c) })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).background { n11(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("AdaptiveSheetPresentation.4", true) ? n5(c) : n8(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.base
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.base
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("VerticalOnlySheetPanInstaller", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("SheetWindowSizeClassReader", slots: [])
    }
}

#if DEBUG
struct BodyPreview584: PreviewProvider {
    static var previews: some View {
        Projection().start("AdaptiveSheetPresentation")
    }
}
#endif
