// MarkupEditor.CommentInput / Body 0x4c30ddc / getter 0x1012ea8b8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected407 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).overlay { n26(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n10(c)
            n11(c)
            n18(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("CommentMarker", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).textFieldStyle(.plain))
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n21(c) }.disabled(true))
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).frame(width: 36.0, height: 36.0, alignment: .center))
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
    static func n26(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview407: PreviewProvider {
    static var previews: some View {
        Projection().start("CommentInput")
    }
}
#endif
