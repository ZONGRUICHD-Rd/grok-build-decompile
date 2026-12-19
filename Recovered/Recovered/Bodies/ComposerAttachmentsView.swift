// cursor_ios.ComposerAttachmentsView / Body 0x4b78296 / getter 0x100b9d914 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected271 {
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
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
            n5(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(c.files?.items ?? []) { item in c.withItem(item) { c in n9(c) } })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Group {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ComposerAttachmentsView.11", true) ? n12(c) : n14(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("AttachmentTile", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("AttachmentTile", slots: [])
    }
}

#if DEBUG
struct BodyPreview271: PreviewProvider {
    static var previews: some View {
        Projection().start("ComposerAttachmentsView")
    }
}
#endif
