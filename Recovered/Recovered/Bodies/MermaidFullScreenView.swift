// MarkdownRendering.MermaidFullScreenView / Body 0x4c74db8 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected503 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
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
        AnyView(n5(c).background { n19(c) })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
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
        AnyView(ScrollView(showsIndicators: false) {
            n12(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n13(c)
            n15(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(n16(c).overlay { n18(c) })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n18(_ c: Projection) -> AnyView {
        c.render("MermaidLiveView", slots: [])
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview503: PreviewProvider {
    static var previews: some View {
        Projection().start("MermaidFullScreenView")
    }
}
#endif
