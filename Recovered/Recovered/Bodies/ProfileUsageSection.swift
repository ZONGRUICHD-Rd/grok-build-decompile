// cursor_ios.ProfileUsageSection / Body 0x4bb9184 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected342 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n4(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n2(c)
            n3(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ProfileStatTile", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("ProfileStatTile", slots: [])
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ProfileActivityHeatmap", slots: [])
    }
}

#if DEBUG
struct BodyPreview342: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileUsageSection")
    }
}
#endif
