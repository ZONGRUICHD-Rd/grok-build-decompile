// cursor_ios.ChatRowContent / Body 0x4b21f2a / getter 0x1009ea234 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected139 {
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
        AnyView(n9(c).padding())
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.10", true) ? n11(c) : n97(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.11", true) ? n12(c) : n90(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.12", true) ? n13(c) : n88(c)
    }
    static func n13(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.13", true) ? n14(c) : n70(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.14", false) ? n15(c) : n32(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.15", true) ? n16(c) : n29(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(n17(c).padding())
    }
    static func n17(_ c: Projection) -> AnyView {
        AnyView(n18(c).padding())
    }
    static func n18(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n19(c)
            n24(c)
        })
    }
    static func n19(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.19", true) ? n20(c) : n23(c)
    }
    static func n20(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.20", true) ? n21(c) : n22(c)
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("PlanBuildBubble", slots: [])
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("QuickActionBubble", slots: [])
    }
    static func n23(_ c: Projection) -> AnyView {
        c.render("UserMessageBubble", slots: [])
    }
    static func n24(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.24", true) ? n25(c) : AnyView(EmptyView())
    }
    static func n25(_ c: Projection) -> AnyView {
        n26(c)
    }
    static func n26(_ c: Projection) -> AnyView {
        AnyView(n27(c).padding())
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(n28(c).padding())
    }
    static func n28(_ c: Projection) -> AnyView {
        c.render("MessageReactionsRow", slots: [])
    }
    static func n29(_ c: Projection) -> AnyView {
        AnyView(n30(c).padding())
    }
    static func n30(_ c: Projection) -> AnyView {
        AnyView(n31(c).padding())
    }
    static func n31(_ c: Projection) -> AnyView {
        c.render("SimulatedContextRow", slots: [])
    }
    static func n32(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.32", false) ? n33(c) : n47(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.33", true) ? n34(c) : n43(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.34", false) ? n35(c) : n36(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        c.render("ServerNoticeRow", slots: [])
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(Group {
            n37(c)
            n39(c)
        })
    }
    static func n37(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.37", true) ? n38(c) : AnyView(EmptyView())
    }
    static func n38(_ c: Projection) -> AnyView {
        c.render("AssistantReplyRow", slots: [])
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.39", true) ? n40(c) : AnyView(EmptyView())
    }
    static func n40(_ c: Projection) -> AnyView {
        AnyView(n41(c).padding())
    }
    static func n41(_ c: Projection) -> AnyView {
        AnyView(n42(c).padding())
    }
    static func n42(_ c: Projection) -> AnyView {
        c.render("SendMessageCardView", slots: [])
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n44(c)
            n46(c)
        })
    }
    static func n44(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.44", true) ? n45(c) : AnyView(EmptyView())
    }
    static func n45(_ c: Projection) -> AnyView {
        c.render("AssistantReplyRow", slots: [])
    }
    static func n46(_ c: Projection) -> AnyView {
        c.render("EnvSetupActionsCard", slots: [])
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.47", true) ? n48(c) : n64(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.48", false) ? n49(c) : n56(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.49", true) ? n50(c) : n53(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).padding())
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(n52(c).padding())
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("QuestionnaireAnswerCard", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(n54(c).padding())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).padding())
    }
    static func n55(_ c: Projection) -> AnyView {
        c.render("McpAuthCard", slots: [])
    }
    static func n56(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.56", true) ? n57(c) : n61(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        n58(c)
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(n59(c).buttonStyle(.plain))
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n60(c) }.disabled(true))
    }
    static func n60(_ c: Projection) -> AnyView {
        c.render("ToolCallRow", slots: [])
    }
    static func n61(_ c: Projection) -> AnyView {
        AnyView(n62(c).padding())
    }
    static func n62(_ c: Projection) -> AnyView {
        AnyView(n63(c).padding())
    }
    static func n63(_ c: Projection) -> AnyView {
        c.render("SubagentCard", slots: [])
    }
    static func n64(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.64", true) ? n65(c) : n69(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(n67(c).buttonStyle(.plain))
    }
    static func n67(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n68(c) }.disabled(true))
    }
    static func n68(_ c: Projection) -> AnyView {
        c.render("ToolCallRow", slots: [])
    }
    static func n69(_ c: Projection) -> AnyView {
        c.render("ToolCallRow", slots: [])
    }
    static func n70(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.70", false) ? n71(c) : n80(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.71", true) ? n72(c) : n75(c)
    }
    static func n72(_ c: Projection) -> AnyView {
        AnyView(n73(c).padding())
    }
    static func n73(_ c: Projection) -> AnyView {
        AnyView(n74(c).padding())
    }
    static func n74(_ c: Projection) -> AnyView {
        c.render("SubagentCard", slots: [])
    }
    static func n75(_ c: Projection) -> AnyView {
        AnyView(n76(c).padding())
    }
    static func n76(_ c: Projection) -> AnyView {
        AnyView(n77(c).padding())
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        c.render("ShinyText", slots: [])
    }
    static func n80(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.80", true) ? n81(c) : n86(c)
    }
    static func n81(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.81", true) ? n82(c) : n84(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(n83(c).padding())
    }
    static func n83(_ c: Projection) -> AnyView {
        c.render("ProjectCoordinatorStatusRow", slots: [])
    }
    static func n84(_ c: Projection) -> AnyView {
        AnyView(n85(c).padding())
    }
    static func n85(_ c: Projection) -> AnyView {
        c.render("LiveWorkedSection", slots: [])
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(n87(c).padding())
    }
    static func n87(_ c: Projection) -> AnyView {
        c.render("ToolStatusLine", slots: [])
    }
    static func n88(_ c: Projection) -> AnyView {
        AnyView(n89(c).padding())
    }
    static func n89(_ c: Projection) -> AnyView {
        c.render("ChatEndCard", slots: [])
    }
    static func n90(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.90", true) ? n91(c) : n94(c)
    }
    static func n91(_ c: Projection) -> AnyView {
        AnyView(n92(c).padding())
    }
    static func n92(_ c: Projection) -> AnyView {
        AnyView(n93(c).padding())
    }
    static func n93(_ c: Projection) -> AnyView {
        c.render("TodoCard", slots: [])
    }
    static func n94(_ c: Projection) -> AnyView {
        AnyView(n95(c).padding())
    }
    static func n95(_ c: Projection) -> AnyView {
        AnyView(n96(c).padding())
    }
    static func n96(_ c: Projection) -> AnyView {
        c.render("ConversationTerminalErrorView", slots: [])
    }
    static func n97(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.97", true) ? n98(c) : n105(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        c.first("ChatRowContent.98", true) ? n99(c) : n102(c)
    }
    static func n99(_ c: Projection) -> AnyView {
        AnyView(n100(c).padding())
    }
    static func n100(_ c: Projection) -> AnyView {
        AnyView(n101(c).padding())
    }
    static func n101(_ c: Projection) -> AnyView {
        c.render("ChatEventLine", slots: [])
    }
    static func n102(_ c: Projection) -> AnyView {
        AnyView(n103(c).padding())
    }
    static func n103(_ c: Projection) -> AnyView {
        AnyView(n104(c).padding())
    }
    static func n104(_ c: Projection) -> AnyView {
        c.render("EarlierTurnsRow", slots: [])
    }
    static func n105(_ c: Projection) -> AnyView {
        c.render("VoiceCallCard", slots: [])
    }
}

#if DEBUG
struct BodyPreview139: PreviewProvider {
    static var previews: some View {
        Projection().start("ChatRowContent")
    }
}
#endif
