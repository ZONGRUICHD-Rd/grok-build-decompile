
/* ============================================================
 * SYMBOL: _main
 * matches: 1
 * ============================================================ */

/* ---- _main @ 1000aa188 ---- */

undefined8 entry(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar1 = func_0x0001000aa1d8(0);
  uVar2 = func_0x0001000bc1c8(&__s10cursor_ios0a1_B3AppVAC7SwiftUI0C0AAWL,
                              &__s10cursor_ios0a1_B3AppVMa,&__s10cursor_ios0a1_B3AppV7SwiftUI0C0AAMc
                             );
  __s7SwiftUI3AppPAAE4mainyyFZ(uVar1,uVar2);
  return 0;
}



/* ============================================================
 * SYMBOL: _$s10cursor_ios18GrokBuildBrandSyncO5startyyFZ
 * matches: 1
 * ============================================================ */

/* ---- _$s10cursor_ios18GrokBuildBrandSyncO5startyyFZ @ 10006ac8c ---- */

void __s10cursor_ios18GrokBuildBrandSyncO5startyyFZ
               (undefined8 param_1,undefined8 param_2,byte param_3)

{
  undefined *puVar1;
  int iVar2;
  long lVar3;
  ulong uVar4;
  long lVar5;
  undefined8 uVar6;
  undefined8 extraout_x1;
  undefined8 *puVar7;
  long extraout_x8;
  long extraout_x12;
  undefined1 *puVar8;
  long lVar9;
  long lVar10;
  long lVar11;
  undefined8 uVar12;
  long lVar13;
  ulong uVar14;
  long lVar15;
  undefined1 auVar16 [16];
  undefined1 auStack_b0 [16];
  undefined1 auStack_a0 [16];
  byte bStack_90;
  undefined8 uStack_80;
  undefined8 uStack_78;
  undefined1 auStack_70 [16];
  
  lVar3 = func_0x00010001e744(&__sScPSgMd,&__sScPSgMR);
  (*(code *)PTR____chkstk_darwin_105a5e008)
            (*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar8 = auStack_b0 + -extraout_x8;
  lVar3 = func_0x00010001e744(&__sScSyytGMd,&__sScSyytGMR);
  lVar15 = *(long *)(lVar3 + -8);
  lVar11 = *(long *)(lVar15 + 0x40);
  (*(code *)PTR____chkstk_darwin_105a5e008)();
  lVar10 = (long)puVar8 - (lVar11 + 0xfU & 0xfffffffffffffff0);
  (*(code *)PTR____chkstk_darwin_105a5e008)();
  lVar9 = lVar10 - extraout_x12;
  func_0x00010197cb6c(lVar9);
  uVar4 = func_0x00010197cc74();
  if ((uVar4 & 1) == 0) {
    func_0x000101977594();
    auVar16 = func_0x000101b7e630();
    _swift_bridgeObjectRelease(extraout_x1);
    if (auVar16._0_8_ != 0) {
      bStack_90 = param_3 & 1;
      auStack_a0 = auVar16;
      func_0x000101966a60(9,&
                            __s10cursor_ios18GrokBuildBrandSyncO5apply33_89274D58CF1B8F5D9D511D14574EFEFDLLyyFZSSyXEfu_TA
                          ,auStack_b0);
      _swift_bridgeObjectRelease(auVar16._8_8_);
      _swift_bridgeObjectRelease(auVar16._0_8_);
    }
  }
  lVar5 = __sScPMa(0);
  lVar13 = *(long *)(lVar5 + -8);
  (**(code **)(lVar13 + 0x38))(puVar8,1,1,lVar5);
  (**(code **)(lVar15 + 0x10))(lVar10,lVar9,lVar3);
  __sScMMa(0);
  uVar6 = __sScM6sharedScMvgZ();
  uVar4 = (ulong)*(byte *)(lVar15 + 0x50);
  uVar14 = uVar4 + 0x20 & (uVar4 ^ 0xffffffffffffffff);
  lVar11 = _swift_allocObject(&UNK_105592c20,uVar14 + lVar11,uVar4 | 7);
  puVar1 = PTR___sScMScAsWP_105a666b8;
  *(undefined8 *)(lVar11 + 0x10) = uVar6;
  *(undefined **)(lVar11 + 0x18) = puVar1;
  (**(code **)(lVar15 + 0x20))(lVar11 + uVar14,lVar10,lVar3);
  iVar2 = (**(code **)(lVar13 + 0x30))(puVar8,1,lVar5);
  if (iVar2 == 1) {
    uVar4 = 0x1c00;
    lVar10 = *(long *)(lVar11 + 0x10);
  }
  else {
    uVar4 = __sScP8rawValues5UInt8Vvg();
    uVar4 = uVar4 & 0xff | 0x1c00;
    lVar10 = *(long *)(lVar11 + 0x10);
  }
  if (lVar10 == 0) {
    auVar16 = ZEXT816(0);
  }
  else {
    uVar12 = *(undefined8 *)(lVar11 + 0x18);
    uVar6 = _swift_getObjectType(lVar10);
    _swift_unknownObjectRetain(lVar10);
    auVar16 = __sScA15unownedExecutorScevgTj(uVar6,uVar12);
    _swift_unknownObjectRelease(lVar10);
  }
  lVar10 = _swift_allocObject(&UNK_105592c48,0x20,7);
  *(undefined **)(lVar10 + 0x10) = &__s10cursor_ios18GrokBuildBrandSyncO5startyyFZyyYacfU_TATu;
  *(long *)(lVar10 + 0x18) = lVar11;
  if (auVar16._8_8_ == 0 && auVar16._0_8_ == 0) {
    puVar7 = (undefined8 *)0x0;
  }
  else {
    uStack_80 = 0;
    uStack_78 = 0;
    puVar7 = &uStack_80;
    auStack_70 = auVar16;
  }
  _swift_task_create(uVar4,puVar7,PTR___sytN_105a65ac0 + 8,
                     &__sxIeAgHr_xs5Error_pIegHrzo_s8SendableRzs5NeverORs_r0_lTRyt_Tg5TATu,lVar10);
  func_0x00010005904c(puVar8);
  _swift_release_x20();
  (**(code **)(lVar15 + 8))(lVar9,lVar3);
  return;
}



/* ============================================================
 * SYMBOL: _$s10cursor_ios12AppBootstrapO27keepSharedHTTPStateInMemory10protectionyAA0C21ProtectionCoordinatorC_tFZ
 * matches: 1
 * ============================================================ */

/* ---- _$s10cursor_ios12AppBootstrapO27keepSharedHTTPStateInMemory10protectionyAA0C21ProtectionCoordinatorC_tFZ @ 100035b94 ---- */

void __s10cursor_ios12AppBootstrapO27keepSharedHTTPStateInMemory10protectionyAA0C21ProtectionCoordinatorC_tFZ
               (long param_1)

{
  char cVar1;
  int iVar2;
  long lVar3;
  undefined8 uVar4;
  ulong uVar5;
  long lVar6;
  long extraout_x8;
  long extraout_x8_00;
  long extraout_x8_01;
  undefined1 *puVar7;
  long lVar8;
  long lVar9;
  long lVar10;
  undefined1 auVar11 [16];
  undefined8 uStack_70;
  undefined1 auStack_68 [24];
  
  lVar3 = func_0x00010001e744(&__sScPSgMd,&__sScPSgMR);
  (*(code *)PTR____chkstk_darwin_105a5e008)
            (*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  puVar7 = auStack_68 + (-8 - extraout_x8);
  lVar3 = func_0x00010001e744(&__s10Foundation3URLVSgMd,&__s10Foundation3URLVSgMR);
  (*(code *)PTR____chkstk_darwin_105a5e008)
            (*(long *)(*(long *)(lVar3 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar9 = (long)puVar7 - extraout_x8_00;
  lVar3 = __s10Foundation4UUIDVMa(0);
  lVar10 = *(long *)(lVar3 + -8);
  (*(code *)PTR____chkstk_darwin_105a5e008)(*(undefined8 *)(lVar10 + 0x40));
  lVar8 = lVar9 - (extraout_x8_01 + 0xfU & 0xfffffffffffffff0);
  cVar1 = *(char *)(param_1 + 0x68);
  _swift_retain_x19();
  if ((cVar1 == '\x01') && (cVar1 = func_0x0001000c7178(), cVar1 != '\0')) {
    auVar11 = func_0x0001000c6ebc();
    uVar4 = _swift_getObjectType();
    uVar5 = (**(code **)(auVar11._8_8_ + 0x20))(uVar4,auVar11._8_8_);
    _swift_unknownObjectRelease(auVar11._0_8_);
    if ((uVar5 & 1) != 0) {
      _objc_opt_self(PTR__OBJC_CLASS___NSNotificationCenter_105a5d318);
      func_0x000104407840();
      uVar4 = _objc_retainAutoreleasedReturnValue();
      uVar4 = func_0x0001000edb30(&
                                  __s10cursor_ios12AppBootstrapO27keepSharedHTTPStateInMemory10protectionyAA0C21ProtectionCoordinatorC_tFZSbyYbScMYccfU_TA
                                  ,param_1,uVar4,
                                  &
                                  __s10cursor_ios15SharedCookieJarO16emptyWhenLeaving18whileHoldingPolicy6center0F0SaySo8NSObject_pGSbyYbScMYcc_So20NSNotificationCenterCyyYbScMYcctFZfA1_yyYbScMYccfU_
                                  ,0);
      _objc_release_x20();
      _swift_bridgeObjectRelease(uVar4);
      uVar4 = _objc_opt_self(PTR__OBJC_CLASS___NSURLCache_105a5d390);
      func_0x00010004ad8c(0,&__sSo10NSURLCacheCML,&PTR__OBJC_CLASS___NSURLCache_105a5d390);
      lVar3 = __s10Foundation3URLVMa(0);
      (**(code **)(*(long *)(lVar3 + -8) + 0x38))(lVar9,1,1,lVar3);
      auVar11 = __sSo10NSURLCacheC10FoundationE14memoryCapacity04diskD09directoryABSi_SiAC3URLVSgtcfC
                          (0x400000,0,lVar9);
      func_0x000104414f00(uVar4,auVar11._8_8_,auVar11._0_8_);
      _objc_release_x20();
      __sScP7utilityScPvgZ(puVar7);
      lVar3 = __sScPMa(0);
      lVar9 = *(long *)(lVar3 + -8);
      (**(code **)(lVar9 + 0x38))(puVar7,0,1,lVar3);
      lVar8 = _swift_allocObject(&UNK_105591b98,0x20,7);
      *(undefined8 *)(lVar8 + 0x10) = 0;
      *(undefined8 *)(lVar8 + 0x18) = 0;
      iVar2 = (**(code **)(lVar9 + 0x30))(puVar7,1,lVar3);
      if (iVar2 == 1) {
        uVar5 = 0x1000;
      }
      else {
        uVar5 = __sScP8rawValues5UInt8Vvg();
        uVar5 = uVar5 & 0xff | 0x1000;
      }
      lVar3 = _swift_allocObject(&UNK_105591bc0,0x20,7);
      *(undefined **)(lVar3 + 0x10) =
           &
           __s10cursor_ios12AppBootstrapO25deleteSharedURLCacheFiles33_01F68726FBA60A90B7EDDD4722870E2CLLyyFZyyYacfU_TATu
      ;
      *(long *)(lVar3 + 0x18) = lVar8;
      _swift_task_create(uVar5,0,PTR___sytN_105a65ac0 + 8,
                         &__sxIeAgHr_xs5Error_pIegHrzo_s8SendableRzs5NeverORs_r0_lTRyt_Tg5TA_389Tu,
                         lVar3);
      _swift_release_x19();
      _swift_release_x20();
      func_0x000100049e4c(puVar7,&__sScPSgMd,&__sScPSgMR);
      return;
    }
  }
  lVar9 = _swift_allocObject(&UNK_105591b20,0x11,7);
  *(undefined1 *)(lVar9 + 0x10) = 0;
  lVar6 = _swift_allocObject(&UNK_105591b48,0x30,7);
  *(long *)(lVar6 + 0x10) = lVar9;
  *(long *)(lVar6 + 0x18) = param_1;
  *(undefined **)(lVar6 + 0x20) =
       &
       __s10cursor_ios12AppBootstrapO27keepSharedHTTPStateInMemory10protectionyAA0C21ProtectionCoordinatorC_tFZSbyYbScMYccfU_TA
  ;
  *(long *)(lVar6 + 0x28) = param_1;
  _swift_retain_n(param_1,2);
  _swift_retain_x21();
  __s10Foundation4UUIDVACycfC(lVar8);
  lVar9 = _swift_allocObject(&UNK_105591b70,0x20,7);
  *(undefined **)(lVar9 + 0x10) =
       &
       __s10cursor_ios12AppBootstrapO27keepSharedHTTPStateInMemory10protectionyAA0C21ProtectionCoordinatorC_tFZyyYbScMYccfU0_TA
  ;
  *(long *)(lVar9 + 0x18) = lVar6;
  _swift_beginAccess(param_1 + 0x80,auStack_68,0x21,0);
  _swift_retain_x24();
  _swift_retain_x25();
  uVar4 = _swift_isUniquelyReferenced_nonNull_native(*(undefined8 *)(param_1 + 0x80));
  uStack_70 = *(undefined8 *)(param_1 + 0x80);
  func_0x0001000b3334(&__sIegh_ytIeghr_TRTA,lVar9,lVar8,uVar4);
  _swift_release_x25();
  *(undefined8 *)(param_1 + 0x80) = uStack_70;
  _swift_endAccess(auStack_68);
  _swift_release_x19();
  _swift_release_x24();
  (**(code **)(lVar10 + 8))(lVar8,lVar3);
  _swift_weakInit(auStack_68,param_1);
  _swift_weakDestroy();
  _swift_release_x21();
  return;
}



/* ============================================================
 * SYMBOL: _$s10cursor_ios16AnalyticsFactoryO8makeLive0C00C8Tracking_pyFZ
 * matches: 1
 * ============================================================ */

/* ---- _$s10cursor_ios16AnalyticsFactoryO8makeLive0C00C8Tracking_pyFZ @ 10001ffe8 ---- */

/* WARNING: Removing unreachable block (ram,0x0001000200ec) */
/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __s10cursor_ios16AnalyticsFactoryO8makeLive0C00C8Tracking_pyFZ(undefined8 *param_1)

{
  long lVar1;
  long lVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  long extraout_x8;
  long extraout_x8_00;
  long lVar5;
  undefined1 *puVar6;
  long lVar7;
  long lVar8;
  undefined1 auVar9 [16];
  undefined1 auVar10 [16];
  undefined8 auStack_270 [2];
  undefined1 auStack_260 [8];
  long lStack_258;
  undefined8 uStack_250;
  undefined1 auStack_248 [40];
  undefined *puStack_220;
  undefined8 uStack_218;
  undefined *puStack_208;
  undefined **ppuStack_200;
  undefined1 auStack_1f8 [24];
  undefined *puStack_1e0;
  undefined **ppuStack_1d8;
  undefined1 auStack_1c8 [128];
  undefined1 auStack_148 [232];
  
  lVar1 = __s10Foundation4UUIDVMa(0);
  lVar8 = *(long *)(lVar1 + -8);
  (*(code *)PTR____chkstk_darwin_105a5e008)(*(undefined8 *)(lVar8 + 0x40));
  puVar6 = auStack_260 + -(extraout_x8 + 0xfU & 0xfffffffffffffff0);
  lVar2 = __s10Foundation4DateVMa(0);
  lVar5 = *(long *)(lVar2 + -8);
  (*(code *)PTR____chkstk_darwin_105a5e008)(*(undefined8 *)(lVar5 + 0x40));
  lVar7 = (long)puVar6 - (extraout_x8_00 + 0xfU & 0xfffffffffffffff0);
  uVar3 = _swift_getKeyPath(&UNK_10442c770);
  uVar4 = func_0x00010001e744(&__s10ClientInfo0aB8Provider_pMd,&__s10ClientInfo0aB8Provider_pMR);
  *(undefined8 *)(lVar7 + -0x10) = 0x14;
  *(undefined8 *)(lVar7 + -8) = uVar4;
  func_0x00010424a110(auStack_1c8,uVar3,"cursor_ios/AnalyticsDependencies.swift",0x26,2,
                      "mobile/src/ios/cursor-ios/Analytics/AnalyticsDependencies.swift",0x3f,2,0x24)
  ;
  uStack_250 = func_0x00010002057c();
  lStack_258 = lVar2;
  uVar3 = func_0x00010130f46c(0);
  puStack_1e0 = &__s10cursor_ios17BatchEventEncoderVN;
  ppuStack_1d8 = &__s10cursor_ios17BatchEventEncoderV9Analytics0fC8EncodingAAWP;
  if (___s10cursor_ios15CursorRPCClientO16analyticsService_Wz != -1) {
    _swift_once(&__s10cursor_ios15CursorRPCClientO16analyticsService_Wz,
                &__s10cursor_ios15CursorRPCClientO16analyticsService_WZ);
  }
  puStack_208 = &__s10cursor_ios25AnalyticsBackendIngestionVN;
  ppuStack_200 = &__s10cursor_ios25AnalyticsBackendIngestionV0C00C9IngestingAAWP;
  puStack_220 = &
                __s10cursor_ios25AnalyticsBackendIngestionV6clientAC56CursorProtosGenerated_schema_aiserver_v1_analytics_proto012Aiserver_V1_C13ServiceClientC_tcfc7Connect15ResponseMessageVyAE0o1_p6_BatchT0VGAE0o1_p1_V7RequestV_SDySSSaySSGGtYaYbYCcfU_TATu
  ;
  uStack_218 = 
  ___s10cursor_ios15CursorRPCClientO16analyticsService0c35ProtosGenerated_schema_aiserver_v1_E6_proto021Aiserver_V1_AnalyticsF6ClientCvpZ
  ;
  _swift_retain_x8();
  func_0x00010001e744(&__s12Dependencies10DependencyVy10ClientInfo0cD8Provider_pGMd,
                      &__s12Dependencies10DependencyVy10ClientInfo0cD8Provider_pGMR);
  func_0x00010424a230(auStack_248);
  func_0x00010002107c(auStack_148,auStack_248,0,0,0,0);
  func_0x000100020e20(auStack_248);
  __s10Foundation4DateVACycfC(lVar7);
  func_0x000101b50670(puVar6,lVar7);
  auVar9 = __s10Foundation4UUIDV10uuidStringSSvg();
  (**(code **)(lVar8 + 8))(puVar6,lVar1);
  auVar10 = __sSS10lowercasedSSyF(auVar9._0_8_,auVar9._8_8_);
  _swift_bridgeObjectRelease(auVar9._8_8_);
  (**(code **)(lVar5 + 8))(lVar7,lStack_258);
  *(undefined8 *)(lVar7 + -0x10) = 0;
  *(undefined8 *)(lVar7 + -8) = 0;
  uVar4 = func_0x0001013093d8(uStack_250,auStack_1f8,&puStack_220,auStack_148,
                              &
                              __s10cursor_ios16AnalyticsFactoryO8makeLive0C00C8Tracking_pyFZSbyYbcfU_
                              ,0,auVar10._0_8_,auVar10._8_8_);
  func_0x000100021030(auStack_1c8,&__s12Dependencies10DependencyVy10ClientInfo0cD8Provider_pGMd,
                      &__s12Dependencies10DependencyVy10ClientInfo0cD8Provider_pGMR);
  param_1[3] = uVar3;
  param_1[4] = &__s9AnalyticsAACAA0A8TrackingAAWP;
  *param_1 = uVar4;
  return;
}



/* ============================================================
 * SYMBOL: _$s10cursor_ios17AppDeepLinkRouterC4openyyAA0C10OpenTargetVF
 * matches: 1
 * ============================================================ */

/* ---- _$s10cursor_ios17AppDeepLinkRouterC4openyyAA0C10OpenTargetVF @ 10004d2b0 ---- */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __s10cursor_ios17AppDeepLinkRouterC4openyyAA0C10OpenTargetVF(undefined8 *param_1)

{
  long *plVar1;
  long lVar2;
  code *pcVar3;
  uint5 uVar4;
  byte bVar5;
  uint5 uVar6;
  undefined *puVar7;
  undefined8 uVar8;
  undefined8 uVar9;
  int iVar10;
  long lVar11;
  ulong uVar12;
  long lVar13;
  long lVar14;
  undefined8 uVar15;
  undefined8 *puVar16;
  long extraout_x8;
  long extraout_x8_00;
  undefined8 uVar17;
  undefined4 uVar18;
  byte bVar19;
  long unaff_x20;
  code *pcVar20;
  undefined8 uVar21;
  undefined8 uVar22;
  undefined8 uVar23;
  undefined1 auVar24 [16];
  code *pcStack_1f0;
  long lStack_1e8;
  undefined8 uStack_1e0;
  undefined8 uStack_1d8;
  undefined8 uStack_1d0;
  undefined8 uStack_1c8;
  undefined8 uStack_1c0;
  undefined8 uStack_1b8;
  undefined8 uStack_1b0;
  undefined8 uStack_1a8;
  undefined8 uStack_1a0;
  undefined8 uStack_198;
  undefined8 uStack_190;
  undefined8 uStack_188;
  undefined8 uStack_180;
  long lStack_178;
  long lStack_170;
  undefined8 uStack_168;
  long lStack_160;
  undefined8 uStack_158;
  undefined8 uStack_150;
  undefined1 auStack_148 [16];
  undefined1 auStack_138 [72];
  undefined8 uStack_f0;
  undefined8 uStack_e8;
  undefined8 uStack_e0;
  undefined1 uStack_d8;
  undefined7 uStack_d7;
  undefined1 uStack_d0;
  undefined7 uStack_cf;
  undefined1 uStack_c8;
  undefined7 uStack_c7;
  undefined8 uStack_c0;
  undefined5 uStack_b8;
  undefined3 uStack_b3;
  undefined5 uStack_b0;
  undefined8 uStack_ab;
  undefined8 uStack_a0;
  undefined8 uStack_98;
  undefined8 uStack_90;
  undefined8 uStack_88;
  undefined8 uStack_80;
  undefined1 uStack_78;
  
  uStack_188 = param_1[1];
  uStack_190 = *param_1;
  uStack_168 = param_1[3];
  lStack_170 = param_1[2];
  lStack_178 = param_1[4];
  uStack_180 = param_1[5];
  lVar2 = param_1[6];
  lVar14 = param_1[7];
  uVar6 = *(uint5 *)(param_1 + 8);
  uVar4 = *(uint5 *)(param_1 + 8);
  lVar11 = func_0x00010001e744(&__sScPSgMd,&__sScPSgMR);
  (*(code *)PTR____chkstk_darwin_105a5e008)
            (*(long *)(*(long *)(lVar11 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lStack_160 = (long)&pcStack_1f0 - extraout_x8;
  lVar11 = func_0x00010001e744(&__s12CursorModels17InAppSwitchPromptVSgMd,
                               &__s12CursorModels17InAppSwitchPromptVSgMR);
  (*(code *)PTR____chkstk_darwin_105a5e008)
            (*(long *)(*(long *)(lVar11 + -8) + 0x40) + 0xfU & 0xfffffffffffffff0);
  lVar11 = ((long)&pcStack_1f0 - extraout_x8) - extraout_x8_00;
  puVar16 = (undefined8 *)
            (unaff_x20 +
            ___s10cursor_ios17AppDeepLinkRouterC14scopeSwitching33_7D01082A05F6932EC79A950889779AEDLLAC05ScopeH0VSgvpWvd
            );
  pcVar20 = (code *)*puVar16;
  if (pcVar20 != (code *)0x0) {
    uVar15 = puVar16[1];
    uStack_1a0 = puVar16[2];
    uStack_198 = puVar16[3];
    uStack_1a8 = puVar16[4];
    uStack_1c8 = puVar16[5];
    uStack_1b0 = puVar16[6];
    uStack_1d0 = puVar16[7];
    uStack_1b8 = puVar16[8];
    uStack_1d8 = puVar16[9];
    uStack_1c0 = puVar16[10];
    uStack_1e0 = puVar16[0xb];
    _swift_retain_x23();
    uVar12 = (*pcVar20)();
    _swift_release_x23();
    if ((uVar12 & 1) != 0) {
      lVar13 = func_0x000101b641d8(0);
      (**(code **)(*(long *)(lVar13 + -8) + 0x38))(lVar11,1,1,lVar13);
      func_0x00010004baa8(lVar11);
      puVar7 = PTR___sytN_105a65ac0;
      lStack_1e8 = 
      ___s10cursor_ios17AppDeepLinkRouterC18teamResolutionTask33_7D01082A05F6932EC79A950889779AEDLLScTyyts5NeverOGSgvpWvd
      ;
      lVar11 = *(long *)(unaff_x20 +
                        ___s10cursor_ios17AppDeepLinkRouterC18teamResolutionTask33_7D01082A05F6932EC79A950889779AEDLLScTyyts5NeverOGSgvpWvd
                        );
      if (lVar11 != 0) {
        _swift_retain_x20();
        __sScT6cancelyyF(lVar11,puVar7 + 8,PTR___ss5NeverON_105a65658,
                         PTR___ss5NeverOs5ErrorsWP_105a65660);
        _swift_release_x20();
      }
      uStack_80 = 0;
      uStack_98 = 0;
      uStack_a0 = 0;
      uStack_88 = 0;
      uStack_90 = 0;
      uStack_78 = 0xfe;
      func_0x00010004b43c(&uStack_a0);
      plVar1 = (long *)(unaff_x20 +
                       ___s10cursor_ios17AppDeepLinkRouterC14installedScope33_7D01082A05F6932EC79A950889779AEDLLAA04UserH8IdentityVSgvpWvd
                       );
      lVar11 = plVar1[1];
      if (((lVar11 == 0) ||
          (((*plVar1 != lVar2 || (lVar11 != lVar14)) &&
           (uVar12 = __ss27_stringCompareWithSmolCheck__9expectingSbs11_StringGutsV_ADs01_G16ComparisonResultOtF
                               (*plVar1,lVar11,lVar2,lVar14,0), (uVar12 & 1) == 0)))) ||
         ((uVar4 >> 0x20 != 1 &&
          ((*(char *)((long)plVar1 + 0x14) == '\x01' || ((int)plVar1[2] != (int)uVar6)))))) {
        pcVar3 = *(code **)(unaff_x20 +
                           ___s10cursor_ios17AppDeepLinkRouterC18hasActiveVoiceCallSbyYbScMYccvpWvd)
        ;
        _swift_retain_x20();
        uVar12 = (*pcVar3)();
        _swift_release_x20();
        if ((uVar12 & 1) != 0) {
          func_0x00010004db4c();
          return;
        }
      }
      puVar16 = (undefined8 *)
                (unaff_x20 +
                ___s10cursor_ios17AppDeepLinkRouterC14teamScopeState33_7D01082A05F6932EC79A950889779AEDLLAC04TeamhI0AELLOvpWvd
                );
      bVar19 = *(byte *)((long)puVar16 + 0x4c);
      bVar5 = bVar19 >> 6;
      if (bVar5 < 2) {
        if (bVar5 == 0) {
          uVar18 = *(undefined4 *)puVar16;
          bVar19 = (byte)*(undefined4 *)((long)puVar16 + 4);
        }
        else {
          uVar18 = *(undefined4 *)((long)puVar16 + 0x3c);
          bVar19 = *(byte *)(puVar16 + 8);
        }
      }
      else if (bVar5 == 2) {
        uVar18 = 0;
        bVar19 = 1;
      }
      else {
        uVar18 = *(undefined4 *)(puVar16 + 9);
      }
      uStack_c0 = puVar16[6];
      uStack_c8 = (undefined1)puVar16[5];
      uStack_c7 = (undefined7)((ulong)puVar16[5] >> 8);
      uStack_d0 = (undefined1)puVar16[4];
      uStack_cf = (undefined7)((ulong)puVar16[4] >> 8);
      uStack_b8 = (undefined5)puVar16[7];
      uStack_ab = *(undefined8 *)((long)puVar16 + 0x45);
      uStack_b3 = (undefined3)*(undefined8 *)((long)puVar16 + 0x3d);
      uStack_b0 = (undefined5)((ulong)*(undefined8 *)((long)puVar16 + 0x3d) >> 0x18);
      uStack_e8 = puVar16[1];
      uStack_f0 = *puVar16;
      uStack_e0 = puVar16[2];
      uStack_d8 = (undefined1)puVar16[3];
      uStack_d7 = (undefined7)((ulong)puVar16[3] >> 8);
      puVar16[1] = uStack_188;
      *puVar16 = uStack_190;
      puVar16[3] = uStack_168;
      puVar16[2] = lStack_170;
      puVar16[4] = lStack_178;
      puVar16[5] = uStack_180;
      puVar16[6] = lVar2;
      puVar16[7] = lVar14;
      puVar16[8] = (ulong)uVar4 & 0x1ffffffff;
      *(undefined4 *)(puVar16 + 9) = uVar18;
      *(byte *)((long)puVar16 + 0x4c) = bVar19 & 1 | 0xc0;
      pcStack_1f0 = pcVar20;
      func_0x0001000536b4(param_1,auStack_138);
      func_0x000100052d88(&uStack_f0);
      lStack_178 = __sScPMa(0);
      lStack_170 = *(long *)(lStack_178 + -8);
      (**(code **)(lStack_170 + 0x38))(lStack_160,1,1,lStack_178);
      lVar14 = _swift_allocObject(&UNK_1055922a0,0x18,7);
      _swift_weakInit(lVar14 + 0x10);
      __sScMMa(0);
      func_0x0001000536b4(param_1,auStack_138);
      _swift_retain_x23();
      _swift_retain_x8(uStack_198);
      uVar9 = uStack_1c8;
      _swift_retain_x24();
      uVar8 = uStack_1d0;
      _swift_retain_x28();
      uVar17 = uStack_1d8;
      uStack_180 = uVar15;
      _swift_retain_x23();
      uVar15 = uStack_1e0;
      _swift_retain_x21();
      _swift_retain_x27();
      lVar11 = __sScM6sharedScMvgZ();
      lVar13 = _swift_allocObject(&UNK_105592390,0xd0,7);
      lVar2 = lStack_160;
      puVar7 = PTR___sScMScAsWP_105a666b8;
      *(long *)(lVar13 + 0x10) = lVar11;
      *(undefined **)(lVar13 + 0x18) = puVar7;
      uVar21 = param_1[4];
      uVar23 = param_1[7];
      uVar22 = param_1[6];
      *(undefined8 *)(lVar13 + 0x48) = param_1[5];
      *(undefined8 *)(lVar13 + 0x40) = uVar21;
      *(undefined8 *)(lVar13 + 0x58) = uVar23;
      *(undefined8 *)(lVar13 + 0x50) = uVar22;
      *(undefined8 *)(lVar13 + 0x5d) = *(undefined8 *)((long)param_1 + 0x3d);
      uVar23 = *param_1;
      uVar22 = param_1[3];
      uVar21 = param_1[2];
      *(undefined8 *)(lVar13 + 0x28) = param_1[1];
      *(undefined8 *)(lVar13 + 0x20) = uVar23;
      *(undefined8 *)(lVar13 + 0x38) = uVar22;
      *(undefined8 *)(lVar13 + 0x30) = uVar21;
      *(code **)(lVar13 + 0x68) = pcStack_1f0;
      *(undefined8 *)(lVar13 + 0x70) = uStack_180;
      *(undefined8 *)(lVar13 + 0x78) = uStack_1a0;
      *(undefined8 *)(lVar13 + 0x80) = uStack_198;
      *(undefined8 *)(lVar13 + 0x88) = uStack_1a8;
      *(undefined8 *)(lVar13 + 0x90) = uVar9;
      *(undefined8 *)(lVar13 + 0x98) = uStack_1b0;
      *(undefined8 *)(lVar13 + 0xa0) = uVar8;
      *(undefined8 *)(lVar13 + 0xa8) = uStack_1b8;
      *(undefined8 *)(lVar13 + 0xb0) = uVar17;
      *(undefined8 *)(lVar13 + 0xb8) = uStack_1c0;
      *(undefined8 *)(lVar13 + 0xc0) = uVar15;
      *(long *)(lVar13 + 200) = lVar14;
      _swift_release_x27();
      iVar10 = (**(code **)(lStack_170 + 0x30))(lVar2,1,lStack_178);
      if (iVar10 == 1) {
        uVar12 = 0x1c00;
      }
      else {
        uVar12 = __sScP8rawValues5UInt8Vvg();
        uVar12 = uVar12 & 0xff | 0x1c00;
      }
      if (lVar11 == 0) {
        auVar24 = ZEXT816(0);
      }
      else {
        uVar15 = _swift_getObjectType(lVar11);
        _swift_unknownObjectRetain(lVar11);
        auVar24 = __sScA15unownedExecutorScevgTj(uVar15,PTR___sScMScAsWP_105a666b8);
        _swift_unknownObjectRelease(lVar11);
      }
      puVar7 = PTR___sytN_105a65ac0;
      lVar14 = _swift_allocObject(&UNK_1055923b8,0x20,7);
      *(undefined **)(lVar14 + 0x10) =
           &__s10cursor_ios17AppDeepLinkRouterC4openyyAA0C10OpenTargetVFyyYacfU_TATu;
      *(long *)(lVar14 + 0x18) = lVar13;
      if (auVar24._8_8_ == 0 && auVar24._0_8_ == 0) {
        puVar16 = (undefined8 *)0x0;
      }
      else {
        uStack_150 = 0;
        uStack_158 = 0;
        puVar16 = &uStack_158;
        auStack_148 = auVar24;
      }
      uVar15 = _swift_task_create(uVar12,puVar16,puVar7 + 8,
                                  &
                                  __sxIeAgHr_xs5Error_pIegHrzo_s8SendableRzs5NeverORs_r0_lTRyt_Tg5TA_44Tu
                                  ,lVar14);
      func_0x000100053e24(lVar2,&__sScPSgMd,&__sScPSgMR);
      uVar17 = *(undefined8 *)(unaff_x20 + lStack_1e8);
      *(undefined8 *)(unaff_x20 + lStack_1e8) = uVar15;
      _swift_release_x8(uVar17);
      return;
    }
  }
  uStack_e8 = param_1[1];
  uStack_f0 = *param_1;
  uStack_e0 = param_1[2];
  uStack_d8 = (undefined1)param_1[3];
  uStack_cf = (undefined7)*(undefined8 *)((long)param_1 + 0x21);
  uStack_c8 = (undefined1)((ulong)*(undefined8 *)((long)param_1 + 0x21) >> 0x38);
  uStack_d7 = (undefined7)*(undefined8 *)((long)param_1 + 0x19);
  uStack_d0 = (undefined1)((ulong)*(undefined8 *)((long)param_1 + 0x19) >> 0x38);
  func_0x00010004f7bc(&uStack_f0);
  return;
}



/* ============================================================
 * SYMBOL: _$s10cursor_ios18GrokBuildBrandSyncO5apply33_89274D58CF1B8F5D9D511D14574EFEFDLLyyFZ
 * matches: 0
 * ============================================================ */
