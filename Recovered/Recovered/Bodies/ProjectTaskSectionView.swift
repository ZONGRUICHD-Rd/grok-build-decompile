// cursor_ios.ProjectTaskSectionView / Body 0x4b1930a / getter 0x10094f744 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected111 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [n3(c), n4(c)])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("TrackedTask")
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ProjectTaskRow", slots: [])
    }
}

#if DEBUG
struct BodyPreview111: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskSectionView")
    }
}
#endif
