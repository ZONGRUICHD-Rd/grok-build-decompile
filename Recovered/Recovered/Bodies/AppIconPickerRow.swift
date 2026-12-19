// cursor_ios.AppIconPickerRow / Body 0x4adc7c8 / getter 0x1001e2c84 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected10 {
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
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { n4(c) }.accessibilityIdentifier("__isSheetPresented").sheet(isPresented: shown) { n5(c) } })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MenuCell", title: "App Icon", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("AppIconPickerSheet", slots: [])
    }
}

#if DEBUG
struct BodyPreview10: PreviewProvider {
    static var previews: some View {
        Projection().start("AppIconPickerRow")
    }
}
#endif
