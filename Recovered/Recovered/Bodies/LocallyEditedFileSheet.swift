// cursor_ios.LocallyEditedFileSheet / Body 0x4b2fb84 / getter 0x100a38804 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected161 {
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
        AnyView(NavigationStack {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("LocallyEditedFilePage", slots: [])
    }
}

#if DEBUG
struct BodyPreview161: PreviewProvider {
    static var previews: some View {
        Projection().start("LocallyEditedFileSheet")
    }
}
#endif
