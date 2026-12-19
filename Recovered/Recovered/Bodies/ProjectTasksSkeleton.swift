// cursor_ios.ProjectTasksSkeleton / Body 0x4b19ccc / getter 0x100955b08 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected115 {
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
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n7(c)
            n15(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(n8(c).padding())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n10(c) })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n11(c)
            n12(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n13(c)
            n14(c)
        })
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.render("SkeletonBar", slots: [])
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview115: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTasksSkeleton")
    }
}
#endif
