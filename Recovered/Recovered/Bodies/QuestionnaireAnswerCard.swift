// cursor_ios.QuestionnaireAnswerCard / Body 0x4b3ceec / getter 0x100a7c518 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected186 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        c.render("ConversationCard", slots: [n3(c)])
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n4(c) })
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
}

#if DEBUG
struct BodyPreview186: PreviewProvider {
    static var previews: some View {
        Projection().start("QuestionnaireAnswerCard")
    }
}
#endif
