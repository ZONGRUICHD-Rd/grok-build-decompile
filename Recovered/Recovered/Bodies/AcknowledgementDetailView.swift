// cursor_ios.AcknowledgementDetailView / Body 0x4bbf6da / getter 0x100dd3c9c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected351 {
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
        AnyView(n4(c).navigationTitle(c.library?.name ?? ""))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).background(Color("BgElevated")))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).scrollIndicators(.hidden))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n11(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: c.library?.license ?? ""))
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).textSelection(.enabled))
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: c.library?.licenseText ?? ""))
    }
}

#if DEBUG
struct BodyPreview351: PreviewProvider {
    static var previews: some View {
        Projection().start("AcknowledgementDetailView")
    }
}
#endif
