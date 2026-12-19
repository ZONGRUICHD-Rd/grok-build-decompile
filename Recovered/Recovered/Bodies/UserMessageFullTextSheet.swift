// cursor_ios.UserMessageFullTextSheet / Body 0x4b4e340 / getter 0x100ace420 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected208 {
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
        AnyView(NavigationStack {
            n9(c)
        })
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
        AnyView(n14(c).background(Color("BgElevated")))
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("UserMessageFullTextSheet.14", true) ? n15(c) : n27(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("UserMessageFullTextSheet.15", true) ? n16(c) : n24(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n18(c)
        })
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(n23(c).textSelection(.enabled))
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("FullTextView", slots: [])
    }
}

#if DEBUG
struct BodyPreview208: PreviewProvider {
    static var previews: some View {
        Projection().start("UserMessageFullTextSheet")
    }
}
#endif
