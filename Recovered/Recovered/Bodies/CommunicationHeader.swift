// cursor_ios.CommunicationHeader / Body 0x4b621ba / getter 0x100b48fcc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected255 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(HStack(spacing: 12.0) {
            n1(c)
            n10(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack(alignment: .leading, spacing: 4.0) {
            n3(c)
            n4(c)
            n7(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.slot(0)
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("CommunicationHeader.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(n9(c).fixedSize())
    }
    static func n9(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        c.slot(1)
    }
}

#if DEBUG
struct BodyPreview255: PreviewProvider {
    static var previews: some View {
        Projection().start("CommunicationHeader")
    }
}
#endif
