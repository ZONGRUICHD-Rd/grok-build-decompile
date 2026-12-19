// cursor_ios.ComposerOsPill / Body 0x4b7928e / getter 0x100bb5380 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected277 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("ComposerOsPill.1", true) ? n2(c) : n13(c)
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
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
            n10(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "OS"))
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ComposerOsPill.10", true) ? n11(c) : AnyView(EmptyView())
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).buttonStyle(.plain))
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n16(c) }.disabled(true))
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n18(c)
            n20(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "OS"))
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("ComposerOsPill.20", true) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
}

#if DEBUG
struct BodyPreview277: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerOsPill")
    }
}
#endif
