// Questionnaire.QuestionnaireContent / Body 0x4c7c5e0 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected514 {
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
        c.render("HostInteractionSheetFrame", slots: [n4(c), n9(c), n23(c), n28(c)])
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n6(c)
            n7(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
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
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(ScrollView {
            n17(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(LazyHStack {
            n19(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n20(c) })
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("QuestionView", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n25(c)
        })
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n26(c) })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n30(c)
            n32(c)
        })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("QuestionnaireContent.30", true) ? n31(c) : AnyView(EmptyView())
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview514: PreviewProvider {
    static var previews: some View {
        Projection().start("QuestionnaireContent")
    }
}
#endif
