// cursor_ios.RemoveFromPickerMenu / Body 0x4b8b396 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected296 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("RemoveFromPickerMenu.0", true) ? n1(c) : n4(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.base
    }
    static func n4(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview296: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoveFromPickerMenu")
    }
}
#endif
