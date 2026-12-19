// cursor_ios.GitHubRepoAccessNote / Body 0x4b89900 / getter 0x100c508d8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected293 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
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
        AnyView(n8(c).buttonStyle(.plain))
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n9(c) }.disabled(true))
    }
    static func n9(_ c: Projection) -> AnyView {
        c.candidate("Only repositories the ", "Text")
    }
}

#if DEBUG
struct BodyPreview293: PreviewProvider {
    static var previews: some View {
        Projection().start("GitHubRepoAccessNote")
    }
}
#endif
