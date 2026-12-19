// cursor_ios.AcknowledgementsView / Body 0x4bbf48e / getter 0x100dd2f50 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected350 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).navigationTitle("Acknowledgements"))
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("MenuSections", slots: [n3(c)])
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(Group {
            n4(c)
            n8(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "Grok Build is built on open source. Thanks to the projects below for making it possible. Tap any one to read its license."))
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("MenuSection", slots: [AnyView(EmptyView()), AnyView(ForEach(Projection.libraries, id: \.name) { item in n9(c.withLibrary(item)) })])
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(NavigationLink { n12(c) } label: { n11(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("AcknowledgementDetailView", slots: [])
    }
}

#if DEBUG
struct BodyPreview350: PreviewProvider {
    static var previews: some View {
        Projection().start("AcknowledgementsView")
    }
}
#endif
