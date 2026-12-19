// cursor_ios.ProjectTaskDetailLinkRow / Body 0x4b181b4 / getter 0x10094568c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected103 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).buttonStyle(.plain))
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n3(c) }.disabled(true))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview103: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskDetailLinkRow")
    }
}
#endif
