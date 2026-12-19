// cursor_ios.RemoteControlDestinationView / Body 0x4ae5344 / getter 0x1003be890 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected30 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("RemoteControlDestinationView.0", true) ? n1(c) : n4(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("RemoteControlDestinationView.1", true) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("RemoteControlSessionListView", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("RemoteControlComputerNotFoundView", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("RemoteControlLinkUnableToPairView", slots: [])
    }
}

#if DEBUG
struct BodyPreview30: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlDestinationView")
    }
}
#endif
