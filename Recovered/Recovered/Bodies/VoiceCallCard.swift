// cursor_ios.VoiceCallCard / Body 0x4bc1c50 / getter 0x100de615c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected356 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n34(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n5(c) }.disabled(true))
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n14(c)
            n20(c)
            n23(c)
            n26(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).overlay { n18(c) })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 12.0)))
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.candidate("View transcript", "Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).fixedSize())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.candidate("Voice chat", "Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("VoiceCallCard.30", true) ? n31(c) : n33(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n33(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("VoiceCallCard.34", true) ? n35(c) : AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(n36(c).fixedSize())
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n37(c)
            n38(c)
        })
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("CursorIconButton", slots: [])
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("CursorIconButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview356: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallCard")
    }
}
#endif
