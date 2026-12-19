// cursor_ios.ProjectTasksRefreshBanner / Body 0x4b19276 / getter 0x100950ca4 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected110 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).padding())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n4(c)
            n7(c)
            n8(c)
            n9(c)
        })
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).foregroundStyle(Color("IconTertiary")))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 13.0)))
    }
    static func n7(_ c: Projection) -> AnyView {
        c.candidate("Couldn’t refresh tasks.", "Text")
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(n11(c).buttonStyle(.plain))
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        n13(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n14(c) }.disabled(true))
    }
    static func n14(_ c: Projection) -> AnyView {
        c.candidate("Retry", "Text")
    }
}

#if DEBUG
struct BodyPreview110: PreviewProvider {
    static var previews: some View {
        Projection().start("ProjectTasksRefreshBanner")
    }
}
#endif
