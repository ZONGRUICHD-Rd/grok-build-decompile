// CursorUI.GradientMask / Body 0x4c84380 / getter 0x101aef224 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected551 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("GradientMask.0", true) ? n1(c) : n22(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("GradientMask.1", false) ? n2(c) : n5(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("GradientMask.5", true) ? n6(c) : n14(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n7(c)
            n10(c)
            n11(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("GradientMask.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("GradientMask.11", true) ? n12(c) : AnyView(EmptyView())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n15(c)
            n18(c)
            n19(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("GradientMask.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("GradientMask.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("GradientMask.22", true) ? n23(c) : n31(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n24(c)
            n27(c)
            n28(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("GradientMask.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n28(_ c: Projection) -> AnyView {
        c.first("GradientMask.28", true) ? n29(c) : AnyView(EmptyView())
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n32(c)
            n35(c)
            n36(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("GradientMask.32", true) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("GradientMask.36", true) ? n37(c) : AnyView(EmptyView())
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
}

#if DEBUG
struct BodyPreview551: PreviewProvider {
    static var previews: some View {
        Projection().start("GradientMask")
    }
}
#endif
