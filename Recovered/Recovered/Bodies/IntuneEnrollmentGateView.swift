// cursor_ios.IntuneEnrollmentGateView / Body 0x4add50a / getter 0x1001f09d8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected14 {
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
        AnyView(VStack {
            n5(c)
            n6(c)
            n34(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n9(c)
            n14(c)
            n20(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).frame(width: 64.0, height: 64.0, alignment: .center))
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).foregroundStyle(Color("IconInverted")))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 24.0)))
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n15(c)
            n17(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.candidate("Grok Build can't protect work data", "Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).fixedSize())
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.candidate("Removing work data", "Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("IntuneEnrollmentGateView.20", true) ? n21(c) : n32(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.first("IntuneEnrollmentGateView.21", false) ? n22(c) : n25(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.first("IntuneEnrollmentGateView.22", true) ? n23(c) : AnyView(EmptyView())
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Group {
            n26(c)
            n29(c)
            n31(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("IntuneSignInDetails", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview14: PreviewProvider {
    static var previews: some View {
        Projection().start("IntuneEnrollmentGateView")
    }
}
#endif
