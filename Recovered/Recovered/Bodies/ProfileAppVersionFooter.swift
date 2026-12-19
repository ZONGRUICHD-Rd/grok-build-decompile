// cursor_ios.ProfileAppVersionFooter / Body 0x4bba108 / getter 0x100da9c68 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected345 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).foregroundStyle(Color("TextTertiary")))
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.candidate("App version ", "Text")
    }
}

#if DEBUG
struct BodyPreview345: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileAppVersionFooter")
    }
}
#endif
