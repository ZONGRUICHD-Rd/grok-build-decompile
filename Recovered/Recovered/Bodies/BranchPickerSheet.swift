// cursor_ios.BranchPickerSheet / Body 0x4b5d276 / getter 0x100b2af30 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected245 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n4(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("BranchPickerContent", slots: [])
    }
}

#if DEBUG
struct BodyPreview245: PreviewProvider {
    static var previews: some View {
        Projection().start("BranchPickerSheet")
    }
}
#endif
