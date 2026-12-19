// cursor_ios.ConfigurableSheetHero / Body 0x4aecb4c / getter 0x10040b0d0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected43 {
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
        AnyView(n4(c).overlay { n7(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ConfigurableSheetHero.7", false) ? n8(c) : n13(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.first("ConfigurableSheetHero.8", true) ? n9(c) : n12(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n14(c)
        })
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
}

#if DEBUG
struct BodyPreview43: PreviewProvider {
    static var previews: some View {
        Projection().start("ConfigurableSheetHero")
    }
}
#endif
