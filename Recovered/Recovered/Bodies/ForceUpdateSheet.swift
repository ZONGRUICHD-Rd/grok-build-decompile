// cursor_ios.ForceUpdateSheet / Body 0x4b56dde / getter 0x100afe3e4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected224 {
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
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n13(c)
            n14(c)
            n30(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding())
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n16(c)
            n21(c)
            n28(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).frame(width: 64.0, height: 64.0, alignment: .center))
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).foregroundStyle(Color("IconInverted")))
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 24.0)))
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n22(c)
            n25(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).fixedSize())
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.candidate("Contradictory frame constraints specified.", "Text")
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).fixedSize())
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("CursorButton", title: "Update Grok Build", slots: [])
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview224: PreviewProvider {
    static var previews: some View {
        Projection().start("ForceUpdateSheet")
    }
}
#endif
