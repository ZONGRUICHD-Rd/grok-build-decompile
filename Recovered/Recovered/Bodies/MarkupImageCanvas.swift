// MarkupEditor.MarkupImageCanvas / Body 0x4c32736 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected410 {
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
        AnyView(n5(c).padding())
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n16(c)
            n18(c)
            n19(c)
            n21(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("DrawingOverlay", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("MarkupImageCanvas.19", true) ? n20(c) : AnyView(EmptyView())
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("CropOverlay", slots: [])
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("CommentMarkersOverlay", slots: [])
    }
}

#if DEBUG
struct BodyPreview410: PreviewProvider {
    static var previews: some View {
        Projection().start("MarkupImageCanvas")
    }
}
#endif
