// cursor_ios.HostAskFooter / Body 0x4bbc42e / getter 0x100dc5eac / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected347 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack(spacing: 12.0) {
            n1(c)
            n16(c)
        })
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
        c.first("HostAskFooter.4", false) ? n5(c) : n10(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("HostAskFooter.5", true) ? n6(c) : n7(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n12(c)
            n14(c)
        })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.placeholder("Text")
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
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.slot(1)
    }
}

#if DEBUG
struct BodyPreview347: PreviewProvider {
    static var previews: some View {
        Projection().start("HostAskFooter")
    }
}
#endif
