// MarkdownRendering.InlineVisualizationPlaceholderCard / Body 0x4c6a3ac / getter 0x1018c11e8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected487 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n5(c))
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
            n10(c)
            n13(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 20.0)))
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n12(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.candidate("Visualization not available. Open in the ", "Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.candidate("Visualization not available", "Text")
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview487: PreviewProvider {
    static var previews: some View {
        Projection().start("InlineVisualizationPlaceholderCard")
    }
}
#endif
