// AuthenticatedWebView.CommerceWebviewOverlayBackButton / Body 0x4b27f02 / getter 0x100fa2b48 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected385 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n3(c) }.disabled(true))
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(n5(c).frame(width: 44.0, height: 44.0, alignment: .center))
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(n6(c).foregroundStyle(Color("IconPrimary")))
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 24.0)))
    }
}

#if DEBUG
struct BodyPreview385: PreviewProvider {
    static var previews: some View {
        Projection().start("CommerceWebviewOverlayBackButton")
    }
}
#endif
