// cursor_ios.ProfileTeamSection / Body 0x4bad50a / getter None / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected336 {
    static func n0(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n1(c)
            n3(c)
        })
    }
    static func n1(_ c: Projection) -> AnyView {
        c.render("SectionHeader", title: "Team", slots: [n2(c)])
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n3(_ c: Projection) -> AnyView {
        AnyView(n4(c).padding())
    }
    static func n4(_ c: Projection) -> AnyView {
        n5(c)
    }
    static func n5(_ c: Projection) -> AnyView {
        n6(c)
    }
    static func n6(_ c: Projection) -> AnyView {
        AnyView(n7(c).buttonStyle(.plain))
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(Menu { n9(c) } label: { n8(c) })
    }
    static func n8(_ c: Projection) -> AnyView {
        c.render("MenuCell", slots: [])
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(Section {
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
        AnyView(Button(action: {}) { n13(c) }.disabled(true))
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ProfileTeamSection.13", true) ? n14(c) : n17(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        AnyView(Label { n15(c) } icon: { n16(c) })
    }
    static func n15(_ c: Projection) -> AnyView {
        c.candidate("Team", "Text")
    }
    static func n16(_ c: Projection) -> AnyView {
        c.placeholder("Image")
    }
    static func n17(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview336: PreviewProvider {
    static var previews: some View {
        Projection().start("ProfileTeamSection")
    }
}
#endif
