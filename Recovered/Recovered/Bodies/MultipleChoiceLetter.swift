// Questionnaire.MultipleChoiceLetter / Body 0x4c7b5e6 / getter 0x101a9f7ac / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected513 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(n1(c).background { n3(c) })
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).frame(width: 28.0, height: 28.0, alignment: .center))
    }
    static func n2(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n3(_ c: Projection) -> AnyView {
        c.placeholder("StrokeBorderShapeView")
    }
}

#if DEBUG
struct BodyPreview513: PreviewProvider {
    static var previews: some View {
        Projection().start("MultipleChoiceLetter")
    }
}
#endif
