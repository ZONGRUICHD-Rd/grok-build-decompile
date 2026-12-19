// cursor_ios.VercelPublishSheet / Body 0x4ba5992 / getter 0x100d4c634 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected322 {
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
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("VercelPublishSheet.6", false) ? n7(c) : n8(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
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
        AnyView(Group {
            n17(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("VercelPublishSheet.17", false) ? n18(c) : n19(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("PortalWebView", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).padding())
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n24(c)
            n52(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("VercelPublishSheet.24", true) ? n25(c) : n43(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("VercelPublishSheet.25", false) ? n26(c) : n31(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n28(c)
            n29(c)
        })
    }
    static func n28(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).fixedSize())
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n33(c)
            n34(c)
            n36(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).fixedSize())
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("VercelPublishSheet.36", true) ? n37(c) : AnyView(EmptyView())
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).padding())
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n40(c)
            n42(c)
        })
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n42(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n43(_ c: Projection) -> AnyView {
        c.first("VercelPublishSheet.43", false) ? n44(c) : n47(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).fixedSize())
    }
    static func n46(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n49(c)
            n50(c)
        })
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).fixedSize())
    }
    static func n51(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview322: PreviewProvider {
    static var previews: some View {
        Projection().start("VercelPublishSheet")
    }
}
#endif
