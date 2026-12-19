// cursor_ios.SpendLimitSlider / Body 0x4ba0e48 / getter 0x100d0b1c0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected317 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Group {
            n3(c)
            n4(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.candidate("Monthly spend limit", "Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview317: PreviewProvider {
    static var previews: some View {
        Projection().start("SpendLimitSlider")
    }
}
#endif
