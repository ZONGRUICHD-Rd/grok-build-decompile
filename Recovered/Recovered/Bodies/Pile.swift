// Avatars.Pile / Body 0x4c65528 / getter 0x10188a32c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected480 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(HStack(alignment: .center) {
            n1(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.slot(0)
    }
}

#if DEBUG
struct BodyPreview480: PreviewProvider {
    static var previews: some View {
        Projection().start("Pile")
    }
}
#endif
