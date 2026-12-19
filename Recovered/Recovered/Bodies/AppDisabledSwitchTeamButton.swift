// cursor_ios.AppDisabledSwitchTeamButton / Body 0x4adc748 / getter 0x100ae12d8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected211 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview211: PreviewProvider {
    static var previews: some View {
        Projection().start("AppDisabledSwitchTeamButton")
    }
}
#endif
