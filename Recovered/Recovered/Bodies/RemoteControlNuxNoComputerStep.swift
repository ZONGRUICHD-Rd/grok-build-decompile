// cursor_ios.RemoteControlNuxNoComputerStep / Body 0x4ae1e86 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected19 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("RemoteControlNuxStepLayout", slots: [n1(c), n5(c)])
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n3(c)
            n4(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("RemoteControlNuxPoint", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("RemoteControlNuxPoint", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("RemoteControlNuxPoint", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("RemoteControlNuxButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview19: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlNuxNoComputerStep")
    }
}
#endif
