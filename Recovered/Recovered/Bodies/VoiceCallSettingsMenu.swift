// cursor_ios.VoiceCallSettingsMenu / Body 0x4bc5c02 / getter 0x100df7b98 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected361 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("VoiceCallSettingsMenu.0", true) ? n1(c) : n23(c)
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
        AnyView(Menu { n7(c) } label: { n6(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("CircleIconDisc", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Group {
            n9(c)
            n12(c)
            n14(c)
            n16(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("VoiceCallSettingsMenu.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MenuCellMenuPicker", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("MenuCellMenuPicker", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("MenuCellMenuPicker", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Menu { n19(c) } label: { n18(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        c.candidate("Settings", "Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n20(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { state in Toggle(isOn: state) { n22(c) } })
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview361: PreviewProvider {
    static var previews: some View {
        Projection().start("VoiceCallSettingsMenu")
    }
}
#endif
