// cursor_ios.ProfileStatTile / Body 0x4bace1c / getter 0x100d7ae94 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected335 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ProfileStatTile.0", true) ? n1(c) : n18(c)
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
        AnyView(VStack {
            n6(c)
            n8(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ProfileStatTile.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("Loading", "Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n9(c)
            n11(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ProfileStatTile.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Text")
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
        AnyView(VStack {
            n22(c)
            n24(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("ProfileStatTile.22", true) ? n23(c) : AnyView(EmptyView())
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n25(c)
            n27(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("ProfileStatTile.27", true) ? n28(c) : AnyView(EmptyView())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview335: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileStatTile")
    }
}
#endif
