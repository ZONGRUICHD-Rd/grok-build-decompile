// cursor_ios.ProfileChartEmptyState / Body 0x4bac4ca / getter 0x100d74e3c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected331 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).frame(height: 160.0, alignment: .center))
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.candidate("No activity yet", "Text")
    }
}

#if DEBUG
struct BodyPreview331: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileChartEmptyState")
    }
}
#endif
