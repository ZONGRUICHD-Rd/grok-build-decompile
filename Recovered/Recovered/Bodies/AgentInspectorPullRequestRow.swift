// cursor_ios.AgentInspectorPullRequestRow / Body 0x4adc842 / getter 0x10087ed34 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected57 {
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
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview57: PreviewProvider {
    static var previews: some View {
        Projection().start("AgentInspectorPullRequestRow")
    }
}
#endif
