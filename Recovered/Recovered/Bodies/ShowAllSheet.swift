// cursor_ios.ShowAllSheet / Body 0x4b28eda / getter 0x100a1f5e8 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected154 {
    static func n0(_ c: Projection) -> AnyView {
        c.first("ShowAllSheet.0", false) ? n1(c) : n2(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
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
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(NavigationStack {
            n7(c)
        })
    }
    static func n7(_ c: Projection) -> AnyView {
        n8(c)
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
        AnyView(n12(c).background(Color("BgElevated")))
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(n14(c).listStyle(.plain))
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        AnyView(List {
            n16(c)
        })
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n17(c) })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(n19(c).buttonStyle(.plain))
    }
    static func n19(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n20(c) }.disabled(true))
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
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        c.candidate("All messages", "Text")
    }
}

#if DEBUG
struct BodyPreview154: PreviewProvider {
    static var previews: some View {
        Projection().start("ShowAllSheet")
    }
}
#endif
