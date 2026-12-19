// cursor_ios.BlockingCommunicationPanel / Body 0x4b613ee / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected252 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("BlockerActionPresenters", base: n2(c))
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).background { n6(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.base
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("WindowReader", slots: [])
    }
}

#if DEBUG
struct BodyPreview252: PreviewProvider {
    static var previews: some View {
        Projection().start("BlockingCommunicationPanel")
    }
}
#endif
