// cursor_ios.ProjectTasksDoneGroup / Body 0x4b1933a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected112 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n7(c)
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
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        c.render("SectionHeader", title: "Done", slots: [n6(c)])
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n7(_ c: Projection) -> AnyView {
        c.first("ProjectTasksDoneGroup.7", true) ? n8(c) : AnyView(EmptyView())
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n9(c) })
    }
    static func n9(_ c: Projection) -> AnyView {
        c.render("ProjectTaskSectionView", slots: [])
    }
}

#if DEBUG
struct BodyPreview112: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTasksDoneGroup")
    }
}
#endif
