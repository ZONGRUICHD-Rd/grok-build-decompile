// cursor_ios.AppIconPickerSheet / Body 0x4adc910 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected11 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n1(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).toolbar { ToolbarItem { n16(c) } })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).navigationTitle("App Icon"))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).background(Color("BgElevated")))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding(.bottom, 20))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(VStack(spacing: 0) {
            n8(c)
            n14(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding(.horizontal, 20))
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(HStack(spacing: 16.0) {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(ForEach(IconSession.options, id: \.name) { option in c.forIcon(option) { c in n12(c) } })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("AppIconTile", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).padding(.horizontal, 20))
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("CursorButton", title: "Done", slots: [])
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.iconState?.cancel() }) { n17(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(Label { n18(c) } icon: { n19(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "Cancel"))
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 24.0)))
    }
}

#if DEBUG
struct BodyPreview11: PreviewProvider {
    static var previews: some View {
        Projection().start("AppIconPickerSheet")
    }
}
#endif
