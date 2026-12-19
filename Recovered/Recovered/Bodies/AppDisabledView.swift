// cursor_ios.AppDisabledView / Body 0x4b4f6cc / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected210 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n7(c)
            n8(c)
            n32(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n16(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).frame(width: 64.0, height: 64.0, alignment: .center))
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).foregroundStyle(Color("IconInverted")))
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 24.0)))
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n19(c)
            n24(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n20(c)
            n21(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.candidate("Contradictory frame constraints specified.", "Text")
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).fixedSize())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("AppDisabledView.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n26(c)
            n29(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n27(c) })
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("AppDisabledSwitchTeamButton", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.first("AppDisabledView.29", true) ? n30(c) : AnyView(EmptyView())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview210: PreviewProvider {
    static var previews: some View {
        Projection().start("AppDisabledView")
    }
}
#endif
