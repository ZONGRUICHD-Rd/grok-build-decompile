// Questionnaire.MultipleChoiceOption / Body 0x4c7aaf2 / getter 0x101aa0018 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected512 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("MultipleChoiceOption.0", false) ? n1(c) : n39(c)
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
        AnyView(n6(c).padding())
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).padding())
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n9(c)
            n12(c)
            n36(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("MultipleChoiceLetter", slots: [])
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("MultipleChoiceOption.12", false) ? n13(c) : n24(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).padding())
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        n20(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).padding())
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n26(c)
            n32(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n27(c)
            n30(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).fixedSize())
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("MultipleChoiceOption.30", true) ? n31(c) : AnyView(EmptyView())
    }
    static func n31(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("MultipleChoiceOption.32", true) ? n33(c) : AnyView(EmptyView())
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).fixedSize())
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n42(c) }.disabled(true))
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(n45(c).padding())
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(n46(c).padding())
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n48(c)
            n49(c)
            n73(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.render("MultipleChoiceLetter", slots: [])
    }
    static func n49(_ c: Projection) -> AnyView {
        c.first("MultipleChoiceOption.49", false) ? n50(c) : n61(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).padding())
    }
    static func n51(_ c: Projection) -> AnyView {
        n52(c)
    }
    static func n52(_ c: Projection) -> AnyView {
        n53(c)
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        n55(c)
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        n60(c)
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(n62(c).padding())
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n63(c)
            n69(c)
        })
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n64(c)
            n67(c)
        })
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(n65(c).fixedSize())
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n67(_ c: Projection) -> AnyView {
        c.first("MultipleChoiceOption.67", true) ? n68(c) : AnyView(EmptyView())
    }
    static func n68(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n69(_ c: Projection) -> AnyView {
        c.first("MultipleChoiceOption.69", true) ? n70(c) : AnyView(EmptyView())
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(n72(c).fixedSize())
    }
    static func n72(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
}

#if DEBUG
struct BodyPreview512: PreviewProvider {
    static var previews: some View {
        Projection().start("MultipleChoiceOption")
    }
}
#endif
