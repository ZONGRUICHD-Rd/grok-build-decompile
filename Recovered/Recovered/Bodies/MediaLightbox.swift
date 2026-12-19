// cursor_ios.MediaLightbox / Body 0x4b59b2c / getter 0x100b0fbd8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected229 {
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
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
        AnyView(NavigationStack {
            n11(c)
        })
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
        AnyView(GeometryReader { _ in
            n16(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("NavigationBarFade", base: n17(c))
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n21(c)
            n23(c)
            n40(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        c.first("MediaLightbox.25", true) ? n26(c) : n31(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.first("MediaLightbox.26", true) ? n27(c) : n30(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        c.first("MediaLightbox.27", true) ? n28(c) : n29(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("ZoomableImageView", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("UnavailableMediaTile", slots: [])
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(TabView {
            n33(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n34(c) })
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.first("MediaLightbox.35", true) ? n36(c) : n39(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        c.first("MediaLightbox.36", true) ? n37(c) : n38(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        c.render("ZoomableImageView", slots: [])
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.render("UnavailableMediaTile", slots: [])
    }
    static func n40(_ c: Projection) -> AnyView {
        c.first("MediaLightbox.40", true) ? n41(c) : AnyView(EmptyView())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("MarkupEditor", slots: [])
    }
}

#if DEBUG
struct BodyPreview229: PreviewProvider {
    static var previews: some View {
        Projection().start("MediaLightbox")
    }
}
#endif
