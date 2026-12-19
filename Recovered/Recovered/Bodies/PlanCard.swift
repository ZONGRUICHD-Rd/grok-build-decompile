// Billing.PlanCard / Body 0x4c245e2 / getter 0x10107dd34 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected393 {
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
        AnyView(n4(c).overlay { n38(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n9(c)
            n26(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n23(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n20(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n12(c)
            n13(c)
            n14(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("PlanCard.14", true) ? n15(c) : AnyView(EmptyView())
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n21(c)
            n22(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).fixedSize())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n27(c)
            n30(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).fixedSize())
    }
    static func n29(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n31(c)
        })
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n32(c) })
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n33(c)
            n35(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(n34(c).foregroundStyle(Color("IconSecondary")))
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0)))
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(n37(c).fixedSize())
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview393: PreviewProvider {
    static var previews: some View {
        Projection().start("PlanCard")
    }
}
#endif
