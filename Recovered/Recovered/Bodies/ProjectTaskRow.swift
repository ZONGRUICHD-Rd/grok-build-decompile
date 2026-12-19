// cursor_ios.ProjectTaskRow / Body 0x4b188c6 / getter 0x10094851c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected106 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).buttonStyle(.plain))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(NavigationLink(destination: EmptyView()) { n4(c) }.disabled(true))
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview106: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskRow")
    }
}
#endif
