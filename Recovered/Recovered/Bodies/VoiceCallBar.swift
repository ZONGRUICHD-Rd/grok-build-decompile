// cursor_ios.VoiceCallBar / Body 0x4bc04ce / getter 0x100dddc1c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected354 {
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
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("VoiceCallBar.9", false) ? n10(c) : n14(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).padding())
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("CommunicationHeader", slots: [n12(c), n13(c)])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("CommunicationDismissButton", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n15(c)
            n42(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n21(c)
            n40(c)
            n41(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(Group {
            n27(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("VoiceCallBar.27", true) ? n28(c) : n36(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n29(c)
            n33(c)
        })
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).fixedSize())
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n31(c)
            n32(c)
        })
    }
    static func n31(_ c: Projection) -> AnyView {
        c.candidate("Voice chat", "Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n34(c)
            n35(c)
        })
    }
    static func n34(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n37(c)
            n38(c)
        })
    }
    static func n37(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n38(_ c: Projection) -> AnyView {
        c.first("VoiceCallBar.38", true) ? n39(c) : AnyView(EmptyView())
    }
    static func n39(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n41(_ c: Projection) -> AnyView {
        c.render("VoiceCallInputWaveform", slots: [])
    }
    static func n42(_ c: Projection) -> AnyView {
        AnyView(n43(c).padding())
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n44(c)
            n45(c)
            n46(c)
        })
    }
    static func n44(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
    }
    static func n45(_ c: Projection) -> AnyView {
        c.render("VoiceCallSettingsMenu", slots: [])
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview354: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallBar")
    }
}
#endif
