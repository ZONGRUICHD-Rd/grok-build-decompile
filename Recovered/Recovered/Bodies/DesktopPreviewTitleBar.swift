// cursor_ios.DesktopPreviewTitleBar / Body 0x4b06004 / getter 0x1008bdb78 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected69 {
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
        AnyView(HStack {
            n4(c)
            n7(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n5(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview69: PreviewProvider {
    static var previews: some View {
        Projection().start("DesktopPreviewTitleBar")
    }
}
#endif
