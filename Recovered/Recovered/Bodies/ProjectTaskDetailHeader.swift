// cursor_ios.ProjectTaskDetailHeader / Body 0x4b180f0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected102 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).padding())
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n2(c)
            n5(c)
            n12(c)
            n20(c)
        })
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).fixedSize())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.candidate("Status", "Text")
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        c.render("ProjectTaskDetailFact", slots: [n7(c)])
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n8(c)
            n11(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n11(_ c: Projection) -> AnyView {
        c.candidate("Owner", "Text")
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.render("ProjectTaskDetailFact", slots: [n14(c)])
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("ProjectTaskDetailHeader.14", true) ? n15(c) : n19(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n16(c)
            n18(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("ProjectTaskOwnerAvatar", slots: [])
    }
    static func n18(_ c: Projection) -> AnyView {
        c.candidate("Tags", "Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        c.candidate("Unassigned", "Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("ProjectTaskDetailHeader.20", true) ? n21(c) : AnyView(EmptyView())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("ProjectTaskDetailFact", slots: [n23(c)])
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n24(c)
        })
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n25(c) })
    }
    static func n25(_ c: Projection) -> AnyView {
        c.render("ProjectTaskTagChip", slots: [])
    }
}

#if DEBUG
struct BodyPreview102: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTaskDetailHeader")
    }
}
#endif
