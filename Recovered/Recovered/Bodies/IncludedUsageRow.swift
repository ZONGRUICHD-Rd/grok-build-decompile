// cursor_ios.IncludedUsageRow / Body 0x4ba8ca8 / getter 0x100d60f0c / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected325 {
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
        AnyView(VStack {
            n5(c)
            n9(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n7(c)
            n8(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.candidate("Included usage", "Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        c.first("IncludedUsageRow.9", true) ? n10(c) : AnyView(EmptyView())
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Group {
            n11(c)
            n15(c)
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
        AnyView(ProgressView())
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("IncludedUsageRow.16", true) ? n17(c) : AnyView(EmptyView())
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview325: PreviewProvider {
    static var previews: some View {
        Projection().start("IncludedUsageRow")
    }
}
#endif
