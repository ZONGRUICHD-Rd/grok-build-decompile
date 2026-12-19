// cursor_ios.CreateRepoSheet / Body 0x4b803e2 / getter 0x100beacfc / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected289 {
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
        c.first("CreateRepoSheet.3", false) ? n4(c) : n5(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n8(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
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
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n16(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        n17(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).padding())
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n20(c)
        })
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("CreateRepoSheet.20", true) ? n21(c) : n47(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n22(c)
            n26(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n23(c)
            n24(c)
        })
    }
    static func n23(_ c: Projection) -> AnyView {
        c.candidate("Create Repository", "Text")
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).fixedSize())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.candidate("Back", "Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n29(c)
            n31(c)
        })
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n30(c) })
    }
    static func n30(_ c: Projection) -> AnyView {
        c.render("MultipleChoiceOption", slots: [])
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(n32(c).padding())
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n33(c)
            n34(c)
        })
    }
    static func n33(_ c: Projection) -> AnyView {
        c.render("MultipleChoiceOption", slots: [])
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("CreateRepoSheet.34", true) ? n35(c) : AnyView(EmptyView())
    }
    static func n35(_ c: Projection) -> AnyView {
        AnyView(n36(c).padding())
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).background { n46(c) })
    }
    static func n39(_ c: Projection) -> AnyView {
        AnyView(n40(c).padding())
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).padding())
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        n44(c)
    }
    static func n44(_ c: Projection) -> AnyView {
        n45(c)
    }
    static func n45(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { TextField(c.diagnostics ? "⟦TextField⟧" : "", text: $0) })
    }
    static func n46(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
    static func n47(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n48(c)
            n49(c)
        })
    }
    static func n48(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).padding())
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n52(c)
            n53(c)
        })
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("MultipleChoiceOption", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        c.render("MultipleChoiceOption", slots: [])
    }
}

#if DEBUG
struct BodyPreview289: PreviewProvider {
    static var previews: some View {
        Projection().start("CreateRepoSheet")
    }
}
#endif
