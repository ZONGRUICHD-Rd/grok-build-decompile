// cursor_ios.LocallyEditedFilePage / Body 0x4b30600 / getter 0x100a39620 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected162 {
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
        AnyView(n4(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "locallyEditedFile.sheet.close") } })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(ScrollViewReader { _ in
            n9(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n11(c)
            n16(c)
        })
    }
    static func n11(_ c: Projection) -> AnyView {
        AnyView(n12(c).padding())
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).padding())
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(n15(c).textSelection(.enabled))
    }
    static func n15(_ c: Projection) -> AnyView {
        c.candidate("File too large to preview", "Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.first("LocallyEditedFilePage.16", false) ? n17(c) : n30(c)
    }
    static func n17(_ c: Projection) -> AnyView {
        c.first("LocallyEditedFilePage.17", false) ? n18(c) : n22(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        n21(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        AnyView(n24(c).padding())
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).padding())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n27(c)
            n28(c)
        })
    }
    static func n27(_ c: Projection) -> AnyView {
        c.candidate("Copy the file contents to view them in an editor.", "Text")
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.candidate("Copy", "Text")
    }
    static func n30(_ c: Projection) -> AnyView {
        c.first("LocallyEditedFilePage.30", true) ? n31(c) : n36(c)
    }
    static func n31(_ c: Projection) -> AnyView {
        n32(c)
    }
    static func n32(_ c: Projection) -> AnyView {
        AnyView(n33(c).padding())
    }
    static func n33(_ c: Projection) -> AnyView {
        AnyView(n34(c).padding())
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("MarkdownText", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        AnyView(n38(c).overlay { n41(c) })
    }
    static func n38(_ c: Projection) -> AnyView {
        AnyView(n39(c).fixedSize())
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.render("CodeBlockView", slots: [])
    }
    static func n41(_ c: Projection) -> AnyView {
        c.first("LocallyEditedFilePage.41", true) ? n42(c) : AnyView(EmptyView())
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
        AnyView(n46(c).padding())
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
}

#if DEBUG
struct BodyPreview162: PreviewProvider {
    static var previews: some View {
        Projection().start("LocallyEditedFilePage")
    }
}
#endif
