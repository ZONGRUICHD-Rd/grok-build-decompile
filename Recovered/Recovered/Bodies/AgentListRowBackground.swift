// cursor_ios.AgentListRowBackground / Body 0x4afd98e / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected50 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("AgentListRowBackground.0", true) ? n1(c) : n4(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("AgentListRowBackground.1", true) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("AgentRowSelectionBackground", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("AgentRowSelectionBackground", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview50: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentListRowBackground")
    }
}
#endif
