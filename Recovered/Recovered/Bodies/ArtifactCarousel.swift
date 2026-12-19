// cursor_ios.ArtifactCarousel / Body 0x4b506e8 / getter 0x100ae3160 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected212 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(Group {
            n2(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("ArtifactCarousel.2", false) ? n3(c) : n12(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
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
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ArtifactThumbnailTile", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(GeometryReader { _ in
            n15(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: false) {
            n20(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(LazyHStack(alignment: .center) {
            n22(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n23(c) })
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        c.render("ArtifactThumbnailTile", slots: [])
    }
}

#if DEBUG
struct BodyPreview212: PreviewProvider {
    static var previews: some View {
        Projection().start("ArtifactCarousel")
    }
}
#endif
