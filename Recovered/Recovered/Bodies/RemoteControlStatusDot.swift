// cursor_ios.RemoteControlStatusDot / Body 0x4b5ca1c / getter 0x100b25de4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected239 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).frame(width: 7.0, height: 7.0, alignment: .center))
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview239: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlStatusDot")
    }
}
#endif
