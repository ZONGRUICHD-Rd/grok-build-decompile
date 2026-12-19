// MarkupEditor.DraggableCommentMarker / Body 0x4c2f35a / getter 0x1012d3d8c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected403 {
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
        c.render("CommentMarker", slots: [])
    }
}

#if DEBUG
struct BodyPreview403: PreviewProvider {
    static var previews: some View {
        Projection().start("DraggableCommentMarker")
    }
}
#endif
