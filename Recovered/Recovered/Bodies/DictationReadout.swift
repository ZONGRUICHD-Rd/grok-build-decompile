// cursor_ios.DictationReadout / Body 0x4b7fb0c / getter 0x100be0ee0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected285 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
            n4(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("WaveformBarsView", slots: [])
    }
}

#if DEBUG
struct BodyPreview285: PreviewProvider {
    static var previews: some View {
        Projection().start("DictationReadout")
    }
}
#endif
