// cursor_ios.AppIconTile / Body 0x4adceee / getter 0x1001e5288 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected12 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).buttonStyle(.plain))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Button(action: { c.chooseIcon() }) { n4(c) }.accessibilityLabel(Text(verbatim: c.option?.key ?? "")))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).overlay { n7(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).aspectRatio(1, contentMode: .fit))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Color.clear)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { proxy in c.measured(proxy.size.width) { c in n8(c) } })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).overlay { n12(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).padding(c.iconInset))
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).clipShape(RoundedRectangle(cornerRadius: c.iconRadius)))
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("AppIconPreviewImage", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(RoundedRectangle(cornerRadius: c.iconRadius + 2 * c.iconInset).strokeBorder(c.iconSelected ? Color.primary.opacity(0.25) : Color.clear, lineWidth: 2))
    }
}

#if DEBUG
struct BodyPreview12: PreviewProvider {
    static var previews: some View {
        Projection().start("AppIconTile")
    }
}
#endif
