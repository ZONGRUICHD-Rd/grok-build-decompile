// CursorUI.MenuCellStatusIndicatorView / Body 0x4c87a36 / getter 0x101b13638 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected579 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MenuCellStatusIndicatorView.0", true) ? n1(c) : n15(c)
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
        AnyView(n5(c).buttonStyle(.plain))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n6(c) }.disabled(true))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n7(c)
            n12(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("MenuCellStatusIndicatorView.7", false) ? n8(c) : n10(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("MenuCellStatusIndicatorView.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n18(c)
            n23(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.first("MenuCellStatusIndicatorView.18", false) ? n19(c) : n21(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n23(_ c: Projection) -> AnyView {
        c.first("MenuCellStatusIndicatorView.23", true) ? n24(c) : AnyView(EmptyView())
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview579: PreviewProvider {
    static var previews: some View {
        Projection().start("MenuCellStatusIndicatorView")
    }
}
#endif
