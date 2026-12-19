// CursorUI.FileCardMenu / Body 0x4c826f6 / getter 0x101adb1f8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected545 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).buttonStyle(.plain))
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Menu { n9(c)
            n14(c)
            n19(c) } label: { n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("PointerHoverHighlightModifier", base: n5(c))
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
        c.render("CursorIconView", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("FileCardMenu.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n11(c) } })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(Label { n12(c) } icon: { n13(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("File Options", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("FileCardMenu.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n16(c) } })
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Label { n17(c) } icon: { n18(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.candidate("Wrap", "Text")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Section {
            n20(c)
            n24(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n21(c) }.disabled(true))
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Label { n22(c) } icon: { n23(c) })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.candidate("Show Line Numbers", "Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n25(c) }.disabled(true))
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Label { n26(c) } icon: { n27(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        c.candidate("Copy File Name", "Text")
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
}

#if DEBUG
struct BodyPreview545: PreviewProvider {
    static var previews: some View {
        Projection().start("FileCardMenu")
    }
}
#endif
