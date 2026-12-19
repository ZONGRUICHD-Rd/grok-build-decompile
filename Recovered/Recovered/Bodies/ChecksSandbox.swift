// PullRequestReview.ChecksSandbox / Body 0x4c41978 / getter 0x1017023f0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected412 {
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
        AnyView(n4(c).listStyle(.insetGrouped))
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(List {
            n5(c)
            n10(c)
            n15(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Section {
            n6(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n7(c) })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n9(c) }.disabled(true))
    }
    static func n9(_ c: Projection) -> AnyView {
        c.candidate("Checks States", "Text")
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(Section {
            n11(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n12(c) })
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n14(c) }.disabled(true))
    }
    static func n14(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("ChecksSandbox.15", true) ? n16(c) : AnyView(EmptyView())
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(Section {
            n17(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview412: PreviewProvider {
    static var previews: some View {
        Projection().start("ChecksSandbox")
    }
}
#endif
