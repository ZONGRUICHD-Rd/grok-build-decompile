// cursor_ios.UnifyPendingMergeCard / Body 0x4baec64 / getter 0x100d863a8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected339 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n3(c))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n14(c)
            n19(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).overlay { n13(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(Image("UnifyBanner"))
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n16(c)
            n17(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.candidate("UnifyBanner", "Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).fixedSize())
    }
    static func n18(_ c: Projection) -> AnyView {
        c.candidate("Contact Support", "Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("UnifyPendingMergeCard.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).buttonStyle(.plain))
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).padding())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n28(c) }.disabled(true))
    }
    static func n28(_ c: Projection) -> AnyView {
        c.candidate("Your accounts are being merged", "Text")
    }
}

#if DEBUG
struct BodyPreview339: PreviewProvider {
    static var previews: some View {
        Projection().start("UnifyPendingMergeCard")
    }
}
#endif
