// cursor_ios.UnifyPendingMergeUnknownNotice / Body 0x4baed86 / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected340 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n3(c)
            n6(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).foregroundStyle(Color("IconYellow")))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 15.0)))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).fixedSize())
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "We can't check your account status right now."))
    }
}

#if DEBUG
struct BodyPreview340: PreviewProvider {
    static var previews: some View {
        Projection().start("UnifyPendingMergeUnknownNotice")
    }
}
#endif
