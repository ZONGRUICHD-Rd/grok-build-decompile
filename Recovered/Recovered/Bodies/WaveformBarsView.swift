// cursor_ios.WaveformBarsView / Body 0x4ba80da / getter 0x100d54414 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected323 {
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
        n4(c)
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
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n11(c) })
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.placeholder("RoundedRectangle")
    }
}

#if DEBUG
struct BodyPreview323: PreviewProvider {
    static var previews: some View {
        Projection().start("WaveformBarsView")
    }
}
#endif
