// cursor_ios.IconColorPickerSheet / Body 0x4b57b32 / getter 0x100b02d00 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected225 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.first("IconColorPickerSheet.2", false) ? n3(c) : n4(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        AnyView(n11(c).toolbar { ToolbarItem { RecoveredDismiss(glyph: "", fontName: "CursorIcons16-Regular", points: 22.0, title: "Close", identifier: "iconColorPicker.close") } })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).navigationTitle("Icon"))
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { query in n14(c).searchable(text: query, prompt: Text(verbatim: "Icons...")) })
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.vertical, showsIndicators: true) {
            n15(c)
        })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("IconColorPickerSheet.15", false) ? n16(c) : n19(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        c.candidate("Icon", "Text")
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(n20(c).padding())
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(n21(c).padding())
    }
    static func n21(_ c: Projection) -> AnyView {
        n22(c)
    }
    static func n22(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n23(c) })
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).buttonStyle(.plain))
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n26(c) }.disabled(true))
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).background { n30(c) })
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("_ShapeView")
    }
}

#if DEBUG
struct BodyPreview225: PreviewProvider {
    static var previews: some View {
        Projection().start("IconColorPickerSheet")
    }
}
#endif
