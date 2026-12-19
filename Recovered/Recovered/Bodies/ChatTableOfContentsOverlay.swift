// cursor_ios.ChatTableOfContentsOverlay / Body 0x4b280e2 / getter 0x100a17e34 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected153 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n5(c)
            n6(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        c.slot(1)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("ChatTableOfContentsOverlay.6", true) ? n7(c) : AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n10(c)
            n12(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("LinearGradient")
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
        AnyView(n16(c).padding())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n17(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n18(c) })
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(n22(c).padding())
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).padding())
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n24(c)
            n25(c)
            n29(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        n31(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview153: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatTableOfContentsOverlay")
    }
}
#endif
