// cursor_ios.AppIconPreviewImage / Body 0x4add2b6 / getter 0x1001e5f20 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected13 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("AppIconPreviewImage.2", true) ? n3(c) : n6(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Image(c.option?.preview ?? IconSession.options[0].preview).resizable().scaledToFit())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Color.clear)
    }
}

#if DEBUG
struct BodyPreview13: PreviewProvider {
    static var previews: some View {
        Projection().start("AppIconPreviewImage")
    }
}
#endif
