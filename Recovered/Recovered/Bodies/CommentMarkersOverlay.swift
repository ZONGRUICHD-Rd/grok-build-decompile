// MarkupEditor.CommentMarkersOverlay / Body 0x4c2f2f6 / getter 0x1012d4b20 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected404 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n3(c) })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("DraggableCommentMarker", slots: [])
    }
}

#if DEBUG
struct BodyPreview404: PreviewProvider {
    static var previews: some View {
        Projection().start("CommentMarkersOverlay")
    }
}
#endif
