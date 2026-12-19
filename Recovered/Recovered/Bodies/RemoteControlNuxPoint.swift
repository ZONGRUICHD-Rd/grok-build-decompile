// cursor_ios.RemoteControlNuxPoint / Body 0x4ae1ffc / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected22 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(Label { n1(c) } icon: { n2(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(n3(c).frame(width: 24.0, alignment: .center))
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).foregroundStyle(Color("IconPrimary")))
    }
    static func n4(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
}

#if DEBUG
struct BodyPreview22: PreviewProvider {
    static var previews: some View {
        Projection().start("RemoteControlNuxPoint")
    }
}
#endif
