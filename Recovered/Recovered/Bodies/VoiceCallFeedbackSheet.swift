// cursor_ios.VoiceCallFeedbackSheet / Body 0x4bc3974 / getter 0x100defc6c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected360 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("VoiceCallFeedbackSheet.0", false) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "voiceCall.feedback.close") } })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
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
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n15(c)
            n17(c)
            n39(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).fixedSize())
    }
    static func n16(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? AnyView(Text(verbatim: "Slow or cut off")) : c.candidate("Voice chat feedback", "Text")
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n19(c) })
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n22(c) }.disabled(true))
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).overlay { n37(c) })
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).overlay { n34(c) })
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(n26(c).background { n32(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(n29(c).padding())
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).fixedSize())
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? AnyView(Text(verbatim: "Slow or cut off")) : c.candidate("What went wrong in this voice chat?", "Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("VoiceCallFeedbackSheet.32", true) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        c.placeholder("StrokeShapeView")
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).overlay { n48(c) })
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(n43(c).padding())
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).padding())
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        n46(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview360: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallFeedbackSheet")
    }
}
#endif
