// cursor_ios.WorkspaceFolderCell / Body 0x4b5d042 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected244 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Group {
            n1(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.first("WorkspaceFolderCell.1", true) ? n2(c) : n3(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n3(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview244: PreviewProvider {
    static var previews: some View {
        Projection().start("WorkspaceFolderCell")
    }
}
#endif
