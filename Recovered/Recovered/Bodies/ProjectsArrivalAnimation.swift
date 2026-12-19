// cursor_ios.ProjectsArrivalAnimation / Body 0x4b1b2ec / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected120 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.base
    }
}

#if DEBUG
struct BodyPreview120: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectsArrivalAnimation")
    }
}
#endif
