// PullRequestReview.FileDetailsPlaceholder / Body 0x4c46c8c / getter 0x101738ee4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected435 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n2(c))
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.first("FileDetailsPlaceholder.4", true) ? n5(c) : n15(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("FileDetailsPlaceholder.5", true) ? n6(c) : n9(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n7(c)
            n8(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("MotionAwareProgressView", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n10(c)
            n11(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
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
        c.first("FileDetailsPlaceholder.15", true) ? n16(c) : n20(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n17(c)
            n18(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).fixedSize())
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview435: PreviewProvider {
    static var previews: some View {
        Projection().start("FileDetailsPlaceholder")
    }
}
#endif
