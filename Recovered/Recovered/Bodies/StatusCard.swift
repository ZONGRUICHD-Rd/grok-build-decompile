// PullRequestReview.StatusCard / Body 0x4c5f084 / getter 0x101818010 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected465 {
    static func n0(_ c: Projection) -> AnyView {
        c.render("ElevatedCard", base: n1(c))
    }
    static func n1(_ c: Projection) -> AnyView {
        AnyView(n2(c).padding())
    }
    static func n2(_ c: Projection) -> AnyView {
        n3(c)
    }
    static func n3(_ c: Projection) -> AnyView {
        n4(c)
    }
    static func n4(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n5(c)
            n155(c)
        })
    }
    static func n5(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n6(c)
            n36(c)
        })
    }
    static func n6(_ c: Projection) -> AnyView {
        c.first("StatusCard.6", true) ? n7(c) : n31(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        AnyView(ViewThatFits {
            n8(c)
            n20(c)
        })
    }
    static func n8(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n9(c)
            n14(c)
        })
    }
    static func n9(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n10(c)
        })
    }
    static func n10(_ c: Projection) -> AnyView {
        n11(c)
    }
    static func n11(_ c: Projection) -> AnyView {
        n12(c)
    }
    static func n12(_ c: Projection) -> AnyView {
        AnyView(n13(c).fixedSize())
    }
    static func n13(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        n16(c)
    }
    static func n16(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n17(c)
        })
    }
    static func n17(_ c: Projection) -> AnyView {
        n18(c)
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n20(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n21(c)
            n26(c)
        })
    }
    static func n21(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n22(c)
        })
    }
    static func n22(_ c: Projection) -> AnyView {
        n23(c)
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        AnyView(n25(c).fixedSize())
    }
    static func n25(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n28(c)
        })
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n32(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        AnyView(n35(c).fixedSize())
    }
    static func n35(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n36(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n37(c)
        })
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        c.first("StatusCard.39", false) ? n40(c) : n45(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        c.first("StatusCard.40", true) ? n41(c) : n44(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        c.first("StatusCard.41", true) ? n42(c) : AnyView(EmptyView())
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        c.render("MergedByRow", slots: [])
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("StatusCard.45", false) ? n46(c) : n67(c)
    }
    static func n46(_ c: Projection) -> AnyView {
        c.first("StatusCard.46", true) ? n47(c) : n61(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        c.first("StatusCard.47", true) ? n48(c) : n55(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        c.first("StatusCard.48", true) ? n49(c) : n53(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        AnyView(n51(c).buttonStyle(.plain))
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n52(c) }.disabled(true))
    }
    static func n52(_ c: Projection) -> AnyView {
        c.render("CompactReadyRow", slots: [])
    }
    static func n53(_ c: Projection) -> AnyView {
        n54(c)
    }
    static func n54(_ c: Projection) -> AnyView {
        c.render("CompactReadyRow", slots: [])
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        c.first("StatusCard.56", true) ? n57(c) : n60(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(n58(c).buttonStyle(.plain))
    }
    static func n58(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n59(c) }.disabled(true))
    }
    static func n59(_ c: Projection) -> AnyView {
        c.render("CompactReadyRow", slots: [])
    }
    static func n60(_ c: Projection) -> AnyView {
        c.render("CompactReadyRow", slots: [])
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        c.first("StatusCard.62", true) ? n63(c) : n66(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        AnyView(n64(c).buttonStyle(.plain))
    }
    static func n64(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n65(c) }.disabled(true))
    }
    static func n65(_ c: Projection) -> AnyView {
        c.render("CompactReadyRow", slots: [])
    }
    static func n66(_ c: Projection) -> AnyView {
        c.render("CompactReadyRow", slots: [])
    }
    static func n67(_ c: Projection) -> AnyView {
        c.first("StatusCard.67", true) ? n68(c) : AnyView(EmptyView())
    }
    static func n68(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n69(c)
            n78(c)
            n92(c)
            n128(c)
            n142(c)
        })
    }
    static func n69(_ c: Projection) -> AnyView {
        c.first("StatusCard.69", true) ? n70(c) : AnyView(EmptyView())
    }
    static func n70(_ c: Projection) -> AnyView {
        AnyView(Group {
            n71(c)
            n76(c)
        })
    }
    static func n71(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n72(c)
        })
    }
    static func n72(_ c: Projection) -> AnyView {
        n73(c)
    }
    static func n73(_ c: Projection) -> AnyView {
        n74(c)
    }
    static func n74(_ c: Projection) -> AnyView {
        n75(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        c.render("MergeQueueRow", slots: [])
    }
    static func n76(_ c: Projection) -> AnyView {
        c.first("StatusCard.76", true) ? n77(c) : AnyView(EmptyView())
    }
    static func n77(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
    static func n78(_ c: Projection) -> AnyView {
        c.first("StatusCard.78", true) ? n79(c) : AnyView(EmptyView())
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(Group {
            n80(c)
            n90(c)
        })
    }
    static func n80(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n81(c)
        })
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        n83(c)
    }
    static func n83(_ c: Projection) -> AnyView {
        c.first("StatusCard.83", true) ? n84(c) : n88(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        n85(c)
    }
    static func n85(_ c: Projection) -> AnyView {
        AnyView(n86(c).buttonStyle(.plain))
    }
    static func n86(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n87(c) }.disabled(true))
    }
    static func n87(_ c: Projection) -> AnyView {
        c.render("ApprovalRequirementRow", slots: [])
    }
    static func n88(_ c: Projection) -> AnyView {
        n89(c)
    }
    static func n89(_ c: Projection) -> AnyView {
        c.render("ApprovalRequirementRow", slots: [])
    }
    static func n90(_ c: Projection) -> AnyView {
        c.first("StatusCard.90", true) ? n91(c) : AnyView(EmptyView())
    }
    static func n91(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
    static func n92(_ c: Projection) -> AnyView {
        c.first("StatusCard.92", true) ? n93(c) : AnyView(EmptyView())
    }
    static func n93(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n94(c)
        })
    }
    static func n94(_ c: Projection) -> AnyView {
        n95(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        n96(c)
    }
    static func n96(_ c: Projection) -> AnyView {
        c.first("StatusCard.96", true) ? n97(c) : AnyView(EmptyView())
    }
    static func n97(_ c: Projection) -> AnyView {
        c.first("StatusCard.97", false) ? n98(c) : n100(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        n99(c)
    }
    static func n99(_ c: Projection) -> AnyView {
        c.render("MergeQueueChecksRow", slots: [])
    }
    static func n100(_ c: Projection) -> AnyView {
        c.first("StatusCard.100", true) ? n101(c) : n127(c)
    }
    static func n101(_ c: Projection) -> AnyView {
        c.first("StatusCard.101", true) ? n102(c) : n119(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        c.first("StatusCard.102", true) ? n103(c) : n111(c)
    }
    static func n103(_ c: Projection) -> AnyView {
        n104(c)
    }
    static func n104(_ c: Projection) -> AnyView {
        c.first("StatusCard.104", true) ? n105(c) : n109(c)
    }
    static func n105(_ c: Projection) -> AnyView {
        AnyView(n106(c).buttonStyle(.plain))
    }
    static func n106(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n107(c) }.disabled(true))
    }
    static func n107(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n108(c)])
    }
    static func n108(_ c: Projection) -> AnyView {
        c.render("SuccessCheckBadge", slots: [])
    }
    static func n109(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n110(c)])
    }
    static func n110(_ c: Projection) -> AnyView {
        c.render("SuccessCheckBadge", slots: [])
    }
    static func n111(_ c: Projection) -> AnyView {
        n112(c)
    }
    static func n112(_ c: Projection) -> AnyView {
        c.first("StatusCard.112", true) ? n113(c) : n117(c)
    }
    static func n113(_ c: Projection) -> AnyView {
        AnyView(n114(c).buttonStyle(.plain))
    }
    static func n114(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n115(c) }.disabled(true))
    }
    static func n115(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n116(c)])
    }
    static func n116(_ c: Projection) -> AnyView {
        c.render("ChecksProgressRing", slots: [])
    }
    static func n117(_ c: Projection) -> AnyView {
        c.render("StatusRow", slots: [n118(c)])
    }
    static func n118(_ c: Projection) -> AnyView {
        c.render("ChecksProgressRing", slots: [])
    }
    static func n119(_ c: Projection) -> AnyView {
        c.first("StatusCard.119", true) ? n120(c) : n126(c)
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        c.first("StatusCard.121", true) ? n122(c) : n125(c)
    }
    static func n122(_ c: Projection) -> AnyView {
        AnyView(n123(c).buttonStyle(.plain))
    }
    static func n123(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n124(c) }.disabled(true))
    }
    static func n124(_ c: Projection) -> AnyView {
        c.render("ActionRequiredChecksRow", slots: [])
    }
    static func n125(_ c: Projection) -> AnyView {
        c.render("ActionRequiredChecksRow", slots: [])
    }
    static func n126(_ c: Projection) -> AnyView {
        c.render("FailingChecksList", slots: [])
    }
    static func n127(_ c: Projection) -> AnyView {
        AnyView(EmptyView())
    }
    static func n128(_ c: Projection) -> AnyView {
        c.first("StatusCard.128", true) ? n129(c) : AnyView(EmptyView())
    }
    static func n129(_ c: Projection) -> AnyView {
        AnyView(Group {
            n130(c)
            n132(c)
        })
    }
    static func n130(_ c: Projection) -> AnyView {
        c.first("StatusCard.130", true) ? n131(c) : AnyView(EmptyView())
    }
    static func n131(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
    static func n132(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n133(c)
        })
    }
    static func n133(_ c: Projection) -> AnyView {
        n134(c)
    }
    static func n134(_ c: Projection) -> AnyView {
        n135(c)
    }
    static func n135(_ c: Projection) -> AnyView {
        c.first("StatusCard.135", true) ? n136(c) : n140(c)
    }
    static func n136(_ c: Projection) -> AnyView {
        n137(c)
    }
    static func n137(_ c: Projection) -> AnyView {
        AnyView(n138(c).buttonStyle(.plain))
    }
    static func n138(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n139(c) }.disabled(true))
    }
    static func n139(_ c: Projection) -> AnyView {
        c.render("ReviewerSummaryRow", slots: [])
    }
    static func n140(_ c: Projection) -> AnyView {
        n141(c)
    }
    static func n141(_ c: Projection) -> AnyView {
        c.render("ReviewerSummaryRow", slots: [])
    }
    static func n142(_ c: Projection) -> AnyView {
        c.first("StatusCard.142", true) ? n143(c) : AnyView(EmptyView())
    }
    static func n143(_ c: Projection) -> AnyView {
        AnyView(Group {
            n144(c)
            n146(c)
        })
    }
    static func n144(_ c: Projection) -> AnyView {
        c.first("StatusCard.144", true) ? n145(c) : AnyView(EmptyView())
    }
    static func n145(_ c: Projection) -> AnyView {
        c.render("PaddedDivider", slots: [])
    }
    static func n146(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n147(c)
        })
    }
    static func n147(_ c: Projection) -> AnyView {
        n148(c)
    }
    static func n148(_ c: Projection) -> AnyView {
        n149(c)
    }
    static func n149(_ c: Projection) -> AnyView {
        c.first("StatusCard.149", true) ? n150(c) : n154(c)
    }
    static func n150(_ c: Projection) -> AnyView {
        n151(c)
    }
    static func n151(_ c: Projection) -> AnyView {
        AnyView(n152(c).buttonStyle(.plain))
    }
    static func n152(_ c: Projection) -> AnyView {
        AnyView(Button(action: {}) { n153(c) }.disabled(true))
    }
    static func n153(_ c: Projection) -> AnyView {
        c.render("PotentialIssuesRow", slots: [])
    }
    static func n154(_ c: Projection) -> AnyView {
        c.render("PotentialIssuesRow", slots: [])
    }
    static func n155(_ c: Projection) -> AnyView {
        c.first("StatusCard.155", true) ? n156(c) : AnyView(EmptyView())
    }
    static func n156(_ c: Projection) -> AnyView {
        n157(c)
    }
    static func n157(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n158(c)
            n162(c)
            n166(c)
        })
    }
    static func n158(_ c: Projection) -> AnyView {
        c.first("StatusCard.158", true) ? n159(c) : AnyView(EmptyView())
    }
    static func n159(_ c: Projection) -> AnyView {
        n160(c)
    }
    static func n160(_ c: Projection) -> AnyView {
        n161(c)
    }
    static func n161(_ c: Projection) -> AnyView {
        Projection.environment["RECOVER_LABEL_ORDER"] == "1" ? c.render("CursorButton", title: "Review", slots: []) : c.render("CursorButton", slots: [])
    }
    static func n162(_ c: Projection) -> AnyView {
        c.first("StatusCard.162", true) ? n163(c) : AnyView(EmptyView())
    }
    static func n163(_ c: Projection) -> AnyView {
        n164(c)
    }
    static func n164(_ c: Projection) -> AnyView {
        n165(c)
    }
    static func n165(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n166(_ c: Projection) -> AnyView {
        AnyView(ForEach(0..<1, id: \.self) { _ in n167(c) })
    }
    static func n167(_ c: Projection) -> AnyView {
        n168(c)
    }
    static func n168(_ c: Projection) -> AnyView {
        n169(c)
    }
    static func n169(_ c: Projection) -> AnyView {
        n170(c)
    }
    static func n170(_ c: Projection) -> AnyView {
        n171(c)
    }
    static func n171(_ c: Projection) -> AnyView {
        n172(c)
    }
    static func n172(_ c: Projection) -> AnyView {
        n173(c)
    }
    static func n173(_ c: Projection) -> AnyView {
        c.render("CursorButton", slots: [])
    }
}

#if DEBUG
struct BodyPreview465: PreviewProvider {
    static var previews: some View {
        Projection().start("StatusCard")
    }
}
#endif
