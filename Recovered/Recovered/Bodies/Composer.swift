// cursor_ios.Composer / Body 0x4b6252a / getter 0x100b4ffe0 / parsed
import SwiftUI
import Foundation

@MainActor
enum Reflected257 {
    static func n0(_ c: Projection) -> AnyView {
        n1(c)
    }
    static func n1(_ c: Projection) -> AnyView {
        n2(c)
    }
    static func n2(_ c: Projection) -> AnyView {
        AnyView(VStack(alignment: .center, spacing: 10.0) {
            n3(c)
            n5(c)
            n8(c)
        })
    }
    static func n3(_ c: Projection) -> AnyView {
        c.first("Composer.3", true) ? n4(c) : AnyView(EmptyView())
    }
    static func n4(_ c: Projection) -> AnyView {
        c.render("ComposerRecoveryControls", slots: [])
    }
    static func n5(_ c: Projection) -> AnyView {
        c.first("Composer.5", true) ? n6(c) : AnyView(EmptyView())
    }
    static func n6(_ c: Projection) -> AnyView {
        n7(c)
    }
    static func n7(_ c: Projection) -> AnyView {
        c.render("ComposerAgentMentionMenu", slots: [])
    }
    static func n8(_ c: Projection) -> AnyView {
        n9(c)
    }
    static func n9(_ c: Projection) -> AnyView {
        n10(c)
    }
    static func n10(_ c: Projection) -> AnyView {
        c.render("ComposerSlashCatalogLifecycleModifier", base: n11(c))
    }
    static func n11(_ c: Projection) -> AnyView {
        c.render("ComposerCatalogObserversModifier", base: n12(c))
    }
    static func n12(_ c: Projection) -> AnyView {
        c.render("ComposerStartupTasksModifier", base: n13(c))
    }
    static func n13(_ c: Projection) -> AnyView {
        n14(c)
    }
    static func n14(_ c: Projection) -> AnyView {
        n15(c)
    }
    static func n15(_ c: Projection) -> AnyView {
        c.render("SpokenTextDraftBridge", base: n16(c))
    }
    static func n16(_ c: Projection) -> AnyView {
        c.render("RecordingTranscriptBridge", base: n17(c))
    }
    static func n17(_ c: Projection) -> AnyView {
        c.render("ComposerDraftObserversModifier", base: n18(c))
    }
    static func n18(_ c: Projection) -> AnyView {
        n19(c)
    }
    static func n19(_ c: Projection) -> AnyView {
        c.render("ComposerFocusAndSheetObserversModifier", base: n20(c))
    }
    static func n20(_ c: Projection) -> AnyView {
        c.render("ComposerFeedbackModifier", base: n21(c))
    }
    static func n21(_ c: Projection) -> AnyView {
        c.render("ComposerAppearanceModifier", base: n22(c))
    }
    static func n22(_ c: Projection) -> AnyView {
        c.render("ComposerRootSheetsModifier", base: n23(c))
    }
    static func n23(_ c: Projection) -> AnyView {
        n24(c)
    }
    static func n24(_ c: Projection) -> AnyView {
        n25(c)
    }
    static func n25(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n26(c)
            n31(c)
            n190(c)
            n221(c)
        })
    }
    static func n26(_ c: Projection) -> AnyView {
        n27(c)
    }
    static func n27(_ c: Projection) -> AnyView {
        n28(c)
    }
    static func n28(_ c: Projection) -> AnyView {
        n29(c)
    }
    static func n29(_ c: Projection) -> AnyView {
        n30(c)
    }
    static func n30(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n31(_ c: Projection) -> AnyView {
        AnyView(VStack {
            n32(c)
            n45(c)
            n114(c)
            n120(c)
            n122(c)
            n133(c)
        })
    }
    static func n32(_ c: Projection) -> AnyView {
        n33(c)
    }
    static func n33(_ c: Projection) -> AnyView {
        n34(c)
    }
    static func n34(_ c: Projection) -> AnyView {
        n35(c)
    }
    static func n35(_ c: Projection) -> AnyView {
        n36(c)
    }
    static func n36(_ c: Projection) -> AnyView {
        n37(c)
    }
    static func n37(_ c: Projection) -> AnyView {
        n38(c)
    }
    static func n38(_ c: Projection) -> AnyView {
        n39(c)
    }
    static func n39(_ c: Projection) -> AnyView {
        n40(c)
    }
    static func n40(_ c: Projection) -> AnyView {
        n41(c)
    }
    static func n41(_ c: Projection) -> AnyView {
        n42(c)
    }
    static func n42(_ c: Projection) -> AnyView {
        n43(c)
    }
    static func n43(_ c: Projection) -> AnyView {
        AnyView(n44(c).frame(width: 36.0, height: 6.0, alignment: .center))
    }
    static func n44(_ c: Projection) -> AnyView {
        AnyView(RoundedRectangle(cornerRadius: 3.0).fill(Color("BgTertiary")))
    }
    static func n45(_ c: Projection) -> AnyView {
        c.first("Composer.45", true) ? n46(c) : AnyView(EmptyView())
    }
    static func n46(_ c: Projection) -> AnyView {
        n47(c)
    }
    static func n47(_ c: Projection) -> AnyView {
        n48(c)
    }
    static func n48(_ c: Projection) -> AnyView {
        n49(c)
    }
    static func n49(_ c: Projection) -> AnyView {
        n50(c)
    }
    static func n50(_ c: Projection) -> AnyView {
        n51(c)
    }
    static func n51(_ c: Projection) -> AnyView {
        AnyView(n52(c).fixedSize())
    }
    static func n52(_ c: Projection) -> AnyView {
        AnyView(n53(c).padding())
    }
    static func n53(_ c: Projection) -> AnyView {
        AnyView(n54(c).padding())
    }
    static func n54(_ c: Projection) -> AnyView {
        AnyView(n55(c).padding())
    }
    static func n55(_ c: Projection) -> AnyView {
        n56(c)
    }
    static func n56(_ c: Projection) -> AnyView {
        n57(c)
    }
    static func n57(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n58(c)
            n74(c)
            n109(c)
            n113(c)
        })
    }
    static func n58(_ c: Projection) -> AnyView {
        n59(c)
    }
    static func n59(_ c: Projection) -> AnyView {
        AnyView(n60(c).buttonStyle(.plain))
    }
    static func n60(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { n61(c) }.accessibilityIdentifier("composer.repoBranchButton").sheet(isPresented: shown) { n72(c) } })
    }
    static func n61(_ c: Projection) -> AnyView {
        n62(c)
    }
    static func n62(_ c: Projection) -> AnyView {
        n63(c)
    }
    static func n63(_ c: Projection) -> AnyView {
        n64(c)
    }
    static func n64(_ c: Projection) -> AnyView {
        n65(c)
    }
    static func n65(_ c: Projection) -> AnyView {
        n66(c)
    }
    static func n66(_ c: Projection) -> AnyView {
        AnyView(Group {
            n67(c)
            n68(c)
            n70(c)
        })
    }
    static func n67(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n68(_ c: Projection) -> AnyView {
        c.first("Composer.68", true) ? n69(c) : AnyView(EmptyView())
    }
    static func n69(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n70(_ c: Projection) -> AnyView {
        n71(c)
    }
    static func n71(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n72(_ c: Projection) -> AnyView {
        c.first("Composer.72", true) ? n73(c) : AnyView(EmptyView())
    }
    static func n73(_ c: Projection) -> AnyView {
        c.render("RepoPickerSheet", slots: [])
    }
    static func n74(_ c: Projection) -> AnyView {
        n75(c)
    }
    static func n75(_ c: Projection) -> AnyView {
        c.first("Composer.75", true) ? n76(c) : n93(c)
    }
    static func n76(_ c: Projection) -> AnyView {
        n77(c)
    }
    static func n77(_ c: Projection) -> AnyView {
        n78(c)
    }
    static func n78(_ c: Projection) -> AnyView {
        n79(c)
    }
    static func n79(_ c: Projection) -> AnyView {
        AnyView(n80(c).buttonStyle(.plain))
    }
    static func n80(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { n81(c) }.accessibilityIdentifier("composer.workerPickerButton").sheet(isPresented: shown) { n92(c) } })
    }
    static func n81(_ c: Projection) -> AnyView {
        n82(c)
    }
    static func n82(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n83(c)
            n85(c)
            n87(c)
            n89(c)
        })
    }
    static func n83(_ c: Projection) -> AnyView {
        n84(c)
    }
    static func n84(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n85(_ c: Projection) -> AnyView {
        n86(c)
    }
    static func n86(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n87(_ c: Projection) -> AnyView {
        c.first("Composer.87", true) ? n88(c) : AnyView(EmptyView())
    }
    static func n88(_ c: Projection) -> AnyView {
        c.render("RemoteControlStatusDot", slots: [])
    }
    static func n89(_ c: Projection) -> AnyView {
        c.first("Composer.89", true) ? n90(c) : AnyView(EmptyView())
    }
    static func n90(_ c: Projection) -> AnyView {
        n91(c)
    }
    static func n91(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n92(_ c: Projection) -> AnyView {
        c.render("RuntimeSheet", slots: [])
    }
    static func n93(_ c: Projection) -> AnyView {
        n94(c)
    }
    static func n94(_ c: Projection) -> AnyView {
        n95(c)
    }
    static func n95(_ c: Projection) -> AnyView {
        AnyView(n96(c).buttonStyle(.plain))
    }
    static func n96(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { n97(c) }.accessibilityIdentifier("composer.workerPickerButton").sheet(isPresented: shown) { n108(c) } })
    }
    static func n97(_ c: Projection) -> AnyView {
        n98(c)
    }
    static func n98(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n99(c)
            n101(c)
            n103(c)
            n105(c)
        })
    }
    static func n99(_ c: Projection) -> AnyView {
        n100(c)
    }
    static func n100(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n101(_ c: Projection) -> AnyView {
        n102(c)
    }
    static func n102(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n103(_ c: Projection) -> AnyView {
        c.first("Composer.103", true) ? n104(c) : AnyView(EmptyView())
    }
    static func n104(_ c: Projection) -> AnyView {
        c.render("RemoteControlStatusDot", slots: [])
    }
    static func n105(_ c: Projection) -> AnyView {
        c.first("Composer.105", true) ? n106(c) : AnyView(EmptyView())
    }
    static func n106(_ c: Projection) -> AnyView {
        n107(c)
    }
    static func n107(_ c: Projection) -> AnyView {
        c.render("CursorIconView", slots: [])
    }
    static func n108(_ c: Projection) -> AnyView {
        c.render("RuntimeSheet", slots: [])
    }
    static func n109(_ c: Projection) -> AnyView {
        c.first("Composer.109", true) ? n110(c) : AnyView(EmptyView())
    }
    static func n110(_ c: Projection) -> AnyView {
        n111(c)
    }
    static func n111(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Group { c.render("ComposerOsPill").allowsHitTesting(false) }.contentShape(Rectangle()).onTapGesture { shown.wrappedValue = true }.accessibilityIdentifier("__showsOsPickerSheet").sheet(isPresented: shown) { n112(c) } })
    }
    static func n112(_ c: Projection) -> AnyView {
        c.render("OsPickerSheet", slots: [])
    }
    static func n113(_ c: Projection) -> AnyView {
        AnyView(Spacer())
    }
    static func n114(_ c: Projection) -> AnyView {
        n115(c)
    }
    static func n115(_ c: Projection) -> AnyView {
        n116(c)
    }
    static func n116(_ c: Projection) -> AnyView {
        n117(c)
    }
    static func n117(_ c: Projection) -> AnyView {
        n118(c)
    }
    static func n118(_ c: Projection) -> AnyView {
        n119(c)
    }
    static func n119(_ c: Projection) -> AnyView {
        c.files?.items.isEmpty == false ? c.render("ComposerAttachmentsView") : AnyView(EmptyView())
    }
    static func n120(_ c: Projection) -> AnyView {
        n121(c)
    }
    static func n121(_ c: Projection) -> AnyView {
        c.placeholder("Color")
    }
    static func n122(_ c: Projection) -> AnyView {
        c.first("Composer.122", true) ? n123(c) : AnyView(EmptyView())
    }
    static func n123(_ c: Projection) -> AnyView {
        n124(c)
    }
    static func n124(_ c: Projection) -> AnyView {
        AnyView(n125(c).padding())
    }
    static func n125(_ c: Projection) -> AnyView {
        AnyView(n126(c).padding())
    }
    static func n126(_ c: Projection) -> AnyView {
        n127(c)
    }
    static func n127(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n128(c)
            n131(c)
        })
    }
    static func n128(_ c: Projection) -> AnyView {
        n129(c)
    }
    static func n129(_ c: Projection) -> AnyView {
        n130(c)
    }
    static func n130(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n131(_ c: Projection) -> AnyView {
        n132(c)
    }
    static func n132(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n133(_ c: Projection) -> AnyView {
        n134(c)
    }
    static func n134(_ c: Projection) -> AnyView {
        n135(c)
    }
    static func n135(_ c: Projection) -> AnyView {
        n136(c)
    }
    static func n136(_ c: Projection) -> AnyView {
        n137(c)
    }
    static func n137(_ c: Projection) -> AnyView {
        n138(c)
    }
    static func n138(_ c: Projection) -> AnyView {
        n139(c)
    }
    static func n139(_ c: Projection) -> AnyView {
        n140(c)
    }
    static func n140(_ c: Projection) -> AnyView {
        n141(c)
    }
    static func n141(_ c: Projection) -> AnyView {
        n142(c)
    }
    static func n142(_ c: Projection) -> AnyView {
        AnyView(n143(c).padding())
    }
    static func n143(_ c: Projection) -> AnyView {
        n144(c)
    }
    static func n144(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n145(c)
            n188(c)
        })
    }
    static func n145(_ c: Projection) -> AnyView {
        c.first("Composer.145", false) ? n146(c) : n149(c)
    }
    static func n146(_ c: Projection) -> AnyView {
        n147(c)
    }
    static func n147(_ c: Projection) -> AnyView {
        AnyView(n148(c).padding())
    }
    static func n148(_ c: Projection) -> AnyView {
        c.render("ComposerSlashPillBar", slots: [])
    }
    static func n149(_ c: Projection) -> AnyView {
        n150(c)
    }
    static func n150(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n151(c)
            n154(c)
            n174(c)
        })
    }
    static func n151(_ c: Projection) -> AnyView {
        c.first("Composer.151", true) ? n152(c) : AnyView(EmptyView())
    }
    static func n152(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Button(action: { shown.wrappedValue = true }) { AnyView(Text(verbatim: "").font(.custom("CursorIcons16-Regular", size: 18.0))).accessibilityLabel("Add context") }.accessibilityIdentifier("composer.addContextButton").sheet(isPresented: shown) { n153(c) } })
    }
    static func n153(_ c: Projection) -> AnyView {
        c.render("UnifiedComposerContextSheet", slots: [])
    }
    static func n154(_ c: Projection) -> AnyView {
        n155(c)
    }
    static func n155(_ c: Projection) -> AnyView {
        n156(c)
    }
    static func n156(_ c: Projection) -> AnyView {
        n157(c)
    }
    static func n157(_ c: Projection) -> AnyView {
        AnyView(n158(c).padding())
    }
    static func n158(_ c: Projection) -> AnyView {
        c.render("ChipScrollRowModifier", base: n159(c))
    }
    static func n159(_ c: Projection) -> AnyView {
        n160(c)
    }
    static func n160(_ c: Projection) -> AnyView {
        n161(c)
    }
    static func n161(_ c: Projection) -> AnyView {
        AnyView(ScrollView(.horizontal, showsIndicators: true) {
            n162(c)
        })
    }
    static func n162(_ c: Projection) -> AnyView {
        AnyView(n163(c).padding())
    }
    static func n163(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n164(c)
            n166(c)
        })
    }
    static func n164(_ c: Projection) -> AnyView {
        c.first("Composer.164", true) ? n165(c) : AnyView(EmptyView())
    }
    static func n165(_ c: Projection) -> AnyView {
        c.render("Chip", slots: [])
    }
    static func n166(_ c: Projection) -> AnyView {
        c.first("Composer.166", true) ? n167(c) : n172(c)
    }
    static func n167(_ c: Projection) -> AnyView {
        c.first("Composer.167", true) ? n168(c) : n170(c)
    }
    static func n168(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Group { c.render("Chip").allowsHitTesting(false) }.contentShape(Rectangle()).onTapGesture { shown.wrappedValue = true }.accessibilityIdentifier("composer.modelButton").sheet(isPresented: shown) { n169(c) } })
    }
    static func n169(_ c: Projection) -> AnyView {
        c.render("ModelsSheet", slots: [])
    }
    static func n170(_ c: Projection) -> AnyView {
        n171(c)
    }
    static func n171(_ c: Projection) -> AnyView {
        c.render("CursorTextButton", slots: [])
    }
    static func n172(_ c: Projection) -> AnyView {
        n173(c)
    }
    static func n173(_ c: Projection) -> AnyView {
        c.render("AgentModelIndicator", slots: [])
    }
    static func n174(_ c: Projection) -> AnyView {
        n175(c)
    }
    static func n175(_ c: Projection) -> AnyView {
        n176(c)
    }
    static func n176(_ c: Projection) -> AnyView {
        n177(c)
    }
    static func n177(_ c: Projection) -> AnyView {
        n178(c)
    }
    static func n178(_ c: Projection) -> AnyView {
        n179(c)
    }
    static func n179(_ c: Projection) -> AnyView {
        n180(c)
    }
    static func n180(_ c: Projection) -> AnyView {
        AnyView(n181(c).fixedSize())
    }
    static func n181(_ c: Projection) -> AnyView {
        AnyView(LocalBinding(false) { shown in Group { c.render("ComposerUsageReadout").allowsHitTesting(false) }.contentShape(Rectangle()).onTapGesture { shown.wrappedValue = true }.accessibilityIdentifier("__showsUsageSheet").sheet(isPresented: shown) { n182(c) } })
    }
    static func n182(_ c: Projection) -> AnyView {
        n183(c)
    }
    static func n183(_ c: Projection) -> AnyView {
        n184(c)
    }
    static func n184(_ c: Projection) -> AnyView {
        c.first("Composer.184", false) ? n185(c) : n186(c)
    }
    static func n185(_ c: Projection) -> AnyView {
        c.placeholder("AnyView")
    }
    static func n186(_ c: Projection) -> AnyView {
        c.render("AdaptiveSheetNavigationStack", slots: [n187(c)])
    }
    static func n187(_ c: Projection) -> AnyView {
        c.render("PlanUsageView", slots: [])
    }
    static func n188(_ c: Projection) -> AnyView {
        n189(c)
    }
    static func n189(_ c: Projection) -> AnyView {
        c.render("ComposerSubmitButton", slots: [])
    }
    static func n190(_ c: Projection) -> AnyView {
        n191(c)
    }
    static func n191(_ c: Projection) -> AnyView {
        n192(c)
    }
    static func n192(_ c: Projection) -> AnyView {
        AnyView(n193(c).padding())
    }
    static func n193(_ c: Projection) -> AnyView {
        AnyView(n194(c).padding())
    }
    static func n194(_ c: Projection) -> AnyView {
        AnyView(n195(c).padding())
    }
    static func n195(_ c: Projection) -> AnyView {
        n196(c)
    }
    static func n196(_ c: Projection) -> AnyView {
        AnyView(LocalBinding("") { draft in c.withDraft(draft) { c in ZStack {
            n197(c)
            n202(c)
            n210(c)
            n213(c)
        } } })
    }
    static func n197(_ c: Projection) -> AnyView {
        n198(c)
    }
    static func n198(_ c: Projection) -> AnyView {
        n199(c)
    }
    static func n199(_ c: Projection) -> AnyView {
        n200(c)
    }
    static func n200(_ c: Projection) -> AnyView {
        n201(c)
    }
    static func n201(_ c: Projection) -> AnyView {
        c.render("PasteAwareTextView", slots: [])
    }
    static func n202(_ c: Projection) -> AnyView {
        (c.draft?.wrappedValue.isEmpty ?? true) ? n203(c) : AnyView(EmptyView())
    }
    static func n203(_ c: Projection) -> AnyView {
        n204(c)
    }
    static func n204(_ c: Projection) -> AnyView {
        n205(c)
    }
    static func n205(_ c: Projection) -> AnyView {
        n206(c)
    }
    static func n206(_ c: Projection) -> AnyView {
        n207(c)
    }
    static func n207(_ c: Projection) -> AnyView {
        AnyView(n208(c).padding())
    }
    static func n208(_ c: Projection) -> AnyView {
        n209(c)
    }
    static func n209(_ c: Projection) -> AnyView {
        AnyView(Text(verbatim: Projection.environment["RECOVER_DRAFT_MODE"] == "1" ? "Draft a task, message..." : "Plan, ask, build...").allowsHitTesting(false))
    }
    static func n210(_ c: Projection) -> AnyView {
        c.first("Composer.210", false) ? n211(c) : AnyView(EmptyView())
    }
    static func n211(_ c: Projection) -> AnyView {
        n212(c)
    }
    static func n212(_ c: Projection) -> AnyView {
        c.render("ComposerLiveTranscriptCaption", slots: [])
    }
    static func n213(_ c: Projection) -> AnyView {
        c.first("Composer.213", false) ? n214(c) : AnyView(EmptyView())
    }
    static func n214(_ c: Projection) -> AnyView {
        n215(c)
    }
    static func n215(_ c: Projection) -> AnyView {
        AnyView(n216(c).padding())
    }
    static func n216(_ c: Projection) -> AnyView {
        n217(c)
    }
    static func n217(_ c: Projection) -> AnyView {
        n218(c)
    }
    static func n218(_ c: Projection) -> AnyView {
        n219(c)
    }
    static func n219(_ c: Projection) -> AnyView {
        n220(c)
    }
    static func n220(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n221(_ c: Projection) -> AnyView {
        n222(c)
    }
    static func n222(_ c: Projection) -> AnyView {
        n223(c)
    }
    static func n223(_ c: Projection) -> AnyView {
        n224(c)
    }
    static func n224(_ c: Projection) -> AnyView {
        n225(c)
    }
    static func n225(_ c: Projection) -> AnyView {
        n226(c)
    }
    static func n226(_ c: Projection) -> AnyView {
        n227(c)
    }
    static func n227(_ c: Projection) -> AnyView {
        AnyView(n228(c).padding())
    }
    static func n228(_ c: Projection) -> AnyView {
        AnyView(n229(c).padding())
    }
    static func n229(_ c: Projection) -> AnyView {
        n230(c)
    }
    static func n230(_ c: Projection) -> AnyView {
        n231(c)
    }
    static func n231(_ c: Projection) -> AnyView {
        AnyView(HStack {
            n232(c)
        })
    }
    static func n232(_ c: Projection) -> AnyView {
        c.first("Composer.232", false) ? n233(c) : n240(c)
    }
    static func n233(_ c: Projection) -> AnyView {
        AnyView(Group {
            n234(c)
            n237(c)
        })
    }
    static func n234(_ c: Projection) -> AnyView {
        n235(c)
    }
    static func n235(_ c: Projection) -> AnyView {
        n236(c)
    }
    static func n236(_ c: Projection) -> AnyView {
        AnyView(ProgressView())
    }
    static func n237(_ c: Projection) -> AnyView {
        n238(c)
    }
    static func n238(_ c: Projection) -> AnyView {
        n239(c)
    }
    static func n239(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
    static func n240(_ c: Projection) -> AnyView {
        AnyView(Group {
            n241(c)
            n243(c)
        })
    }
    static func n241(_ c: Projection) -> AnyView {
        c.first("Composer.241", true) ? n242(c) : AnyView(EmptyView())
    }
    static func n242(_ c: Projection) -> AnyView {
        c.render("AttachmentTile", slots: [])
    }
    static func n243(_ c: Projection) -> AnyView {
        AnyView(ZStack {
            n244(c)
        })
    }
    static func n244(_ c: Projection) -> AnyView {
        n245(c)
    }
    static func n245(_ c: Projection) -> AnyView {
        n246(c)
    }
    static func n246(_ c: Projection) -> AnyView {
        n247(c)
    }
    static func n247(_ c: Projection) -> AnyView {
        n248(c)
    }
    static func n248(_ c: Projection) -> AnyView {
        n249(c)
    }
    static func n249(_ c: Projection) -> AnyView {
        n250(c)
    }
    static func n250(_ c: Projection) -> AnyView {
        c.placeholder("Text")
    }
}

#if DEBUG
struct BodyPreview257: PreviewProvider {
    static var previews: some View {
        Projection().start("Composer")
    }
}
#endif
