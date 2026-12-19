// cursor_ios.ComposerLiveTranscriptCaption / Body 0x4b79012 / getter 0x100bb3c8c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected276 {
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(n10(c).fixedSize())
    }
    static func n10(_ c: Projection) -> AnyView {
        c.candidate("Live transcript", "Text")
    }
}

#if DEBUG
struct BodyPreview276: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerLiveTranscriptCaption")
    }
}
#endif
