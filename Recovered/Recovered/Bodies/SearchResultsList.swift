// cursor_ios.SearchResultsList / Body 0x4b1bdd8 / getter 0x100968608 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected124 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).overlay { n12(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).scrollIndicators(.hidden))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).background(Color("BgElevated")))
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).listStyle(.plain))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(List {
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
        c.render("AgentCell", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("SearchResultsList.12", true) ? n13(c) : AnyView(EmptyView())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("SearchEmptyState", slots: [])
    }
}

#if DEBUG
struct BodyPreview124: PreviewProvider {
    static var previews: some View {
        Projection().start("SearchResultsList")
    }
}
#endif
