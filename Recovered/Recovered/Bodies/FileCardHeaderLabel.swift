// CursorUI.FileCardHeaderLabel / Body 0x4c82660 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected543 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("EdgeFadeScrollView", slots: [n1(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.1", false) ? n2(c) : n15(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n5(c)
            n7(c)
            n8(c)
            n10(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.8", true) ? n9(c) : AnyView(EmptyView())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Group {
            n12(c)
            n14(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).buttonStyle(.plain))
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n18(c) }.disabled(true))
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n22(c)
            n24(c)
            n25(c)
            n27(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.22", true) ? n23(c) : AnyView(EmptyView())
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.25", true) ? n26(c) : AnyView(EmptyView())
    }
    static func n26(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.27", true) ? n28(c) : AnyView(EmptyView())
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(Group {
            n29(c)
            n31(c)
        })
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("FileCardHeaderLabel.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview543: PreviewProvider {
    static var previews: some View {
        Projection().start("FileCardHeaderLabel")
    }
}
#endif
