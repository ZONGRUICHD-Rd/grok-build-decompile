// cursor_ios.ComposerSlashPillBar / Body 0x4b7a7ea / getter 0x100bd4700 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected280 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ChipScrollRowModifier", base: n2(c))
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: true) {
            n3(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n5(c)
            n7(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n6(c) })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).frame(height: 36.0, alignment: .center))
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("CircleIconButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview280: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerSlashPillBar")
    }
}
#endif
