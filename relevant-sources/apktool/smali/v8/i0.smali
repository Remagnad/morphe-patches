.class public final Lv8/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public A:Ljava/lang/String;

.field public B:Ljava/lang/Integer;

.field public C:Ljava/lang/Integer;

.field public D:I

.field public E:I

.field public F:I

.field public G:I

.field public H:I

.field public final e:Landroid/content/Context;

.field public final h:Lcom/honeyspace/data/db/IconDB;

.field public final i:Lkotlinx/coroutines/CoroutineScope;

.field public final j:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final k:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final m:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

.field public final n:Ljava/lang/String;

.field public final o:Ljava/util/LinkedHashMap;

.field public final p:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final q:Lkotlinx/coroutines/flow/SharedFlow;

.field public final r:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final s:Lkotlinx/coroutines/flow/SharedFlow;

.field public final t:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public final u:Lkotlinx/coroutines/flow/SharedFlow;

.field public final v:Landroid/content/pm/LauncherApps;

.field public final w:Lmm/j;

.field public x:Lkotlinx/coroutines/Job;

.field public y:Lum/a;

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/data/db/IconDB;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/OpenThemeDataSource;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconDB"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "mainImmediateDispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "openThemeDataSource"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv8/i0;->e:Landroid/content/Context;

    iput-object p2, p0, Lv8/i0;->h:Lcom/honeyspace/data/db/IconDB;

    iput-object p3, p0, Lv8/i0;->i:Lkotlinx/coroutines/CoroutineScope;

    iput-object p4, p0, Lv8/i0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p5, p0, Lv8/i0;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p6, p0, Lv8/i0;->l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p7, p0, Lv8/i0;->m:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    const-string p2, "IconCache"

    iput-object p2, p0, Lv8/i0;->n:Ljava/lang/String;

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    sget-object p2, Lkotlinx/coroutines/channels/BufferOverflow;->SUSPEND:Lkotlinx/coroutines/channels/BufferOverflow;

    const/4 p4, 0x0

    const/16 p5, 0x40

    invoke-static {p4, p5, p2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow(IILkotlinx/coroutines/channels/BufferOverflow;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p2

    iput-object p2, p0, Lv8/i0;->p:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p2

    iput-object p2, p0, Lv8/i0;->q:Lkotlinx/coroutines/flow/SharedFlow;

    sget-object p2, Lkotlinx/coroutines/channels/BufferOverflow;->DROP_OLDEST:Lkotlinx/coroutines/channels/BufferOverflow;

    const/4 p5, 0x1

    invoke-static {p4, p5, p2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow(IILkotlinx/coroutines/channels/BufferOverflow;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    iput-object v0, p0, Lv8/i0;->r:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object v0

    iput-object v0, p0, Lv8/i0;->s:Lkotlinx/coroutines/flow/SharedFlow;

    invoke-static {p4, p5, p2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow(IILkotlinx/coroutines/channels/BufferOverflow;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p2

    iput-object p2, p0, Lv8/i0;->t:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asSharedFlow(Lkotlinx/coroutines/flow/MutableSharedFlow;)Lkotlinx/coroutines/flow/SharedFlow;

    move-result-object p2

    iput-object p2, p0, Lv8/i0;->u:Lkotlinx/coroutines/flow/SharedFlow;

    const-class p2, Landroid/content/pm/LauncherApps;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    const-string p4, "null cannot be cast to non-null type android.content.pm.LauncherApps"

    invoke-static {p2, p4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/content/pm/LauncherApps;

    iput-object p2, p0, Lv8/i0;->v:Landroid/content/pm/LauncherApps;

    sget-object p2, Lq/a;->F:Lq/a;

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lv8/i0;->w:Lmm/j;

    new-instance p2, Lg1/y;

    const/16 p4, 0x18

    invoke-direct {p2, p4, p0}, Lg1/y;-><init>(ILjava/lang/Object;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lv8/i0;->z:Lmm/j;

    sget-object p2, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getWALLPAPER_THEME_COLOR()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p4

    invoke-interface {p6, p4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p4

    invoke-interface {p4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    iput-object p4, p0, Lv8/i0;->A:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getCOLOR_THEME_APP_ICON()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p4

    invoke-interface {p6, p4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p4

    invoke-interface {p4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    iput-object p4, p0, Lv8/i0;->B:Ljava/lang/Integer;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getFONT_STYLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p4

    invoke-interface {p6, p4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p4

    invoke-interface {p4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Integer;

    iput-object p4, p0, Lv8/i0;->C:Ljava/lang/Integer;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    iget p4, p4, Landroid/content/res/Configuration;->densityDpi:I

    iput p4, p0, Lv8/i0;->D:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    const-string p5, "context.resources.configuration"

    invoke-static {p4, p5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p4}, Lcom/honeyspace/sdk/SemWrapperKt;->getSemDisplayDeviceType(Landroid/content/res/Configuration;)I

    move-result p4

    iput p4, p0, Lv8/i0;->E:I

    sget-object p4, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {p4}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result p4

    iput p4, p0, Lv8/i0;->F:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p4

    iget p4, p4, Landroid/content/res/Configuration;->mnc:I

    iput p4, p0, Lv8/i0;->G:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->mcc:I

    iput p1, p0, Lv8/i0;->H:I

    const-string p1, "android.intent.action.LOCALE_CHANGED"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p8, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p4, Lv8/j;

    const/4 p5, 0x0

    invoke-direct {p4, p0, p5}, Lv8/j;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getWALLPAPER_THEME_COLOR()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p1

    invoke-interface {p6, p1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p4, Lv8/k;

    invoke-direct {p4, p0, p5}, Lv8/k;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getCOLOR_THEME_APP_ICON()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p1

    invoke-interface {p6, p1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p4, Lv8/l;

    invoke-direct {p4, p0, p5}, Lv8/l;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-interface {p7}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->getThemeUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p4, Lv8/m;

    invoke-direct {p4, p0, p5}, Lv8/m;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string p1, "android.intent.action.CONFIGURATION_CHANGED"

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p8, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p4, Lv8/n;

    invoke-direct {p4, p0, p5}, Lv8/n;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getMINIMAL_BATTERY_USE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p1

    invoke-interface {p6, p1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p4, Lv8/o;

    invoke-direct {p4, p0, p5}, Lv8/o;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getFONT_STYLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object p1

    invoke-interface {p6, p1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p2, Lv8/p;

    invoke-direct {p2, p0, p5}, Lv8/p;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final a(Lv8/i0;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p3

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lv8/q;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lv8/q;

    iget v4, v3, Lv8/q;->j:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lv8/q;->j:I

    goto :goto_0

    :cond_0
    new-instance v3, Lv8/q;

    invoke-direct {v3, v1, v2}, Lv8/q;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lv8/q;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lv8/q;->j:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v1, v3, Lv8/q;->e:Lv8/i0;

    :try_start_0
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast v2, Lmm/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object v2, Lcom/honeyspace/common/utils/ThreadVerifier;->Companion:Lcom/honeyspace/common/utils/ThreadVerifier$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/ThreadVerifier$Companion;->assertNonMainThread()V

    invoke-virtual/range {p0 .. p1}, Lv8/i0;->t(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/content/pm/PackageInfo;

    move-result-object v2

    if-nez v2, :cond_3

    sget-object v4, Lmm/n;->a:Lmm/n;

    goto/16 :goto_5

    :cond_3
    iget-object v5, v1, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter v5

    :try_start_1
    iget-object v7, v1, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v5

    sget-object v5, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v5

    move-object v8, v7

    check-cast v8, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    const/4 v9, 0x0

    if-eqz v8, :cond_4

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v10

    goto :goto_1

    :cond_4
    move-object v10, v9

    :goto_1
    iget-object v11, v1, Lv8/i0;->w:Lmm/j;

    invoke-virtual {v11}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/graphics/Bitmap;

    invoke-static {v10, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "add icon DB: ["

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v12, "] - "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " | "

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, p2

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, " | "

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " | "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v8, :cond_6

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v5

    iget-object v7, v1, Lv8/i0;->w:Lmm/j;

    invoke-virtual {v7}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    invoke-static {v5, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    :try_start_2
    new-instance v5, Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v11

    const-string v7, "componentKey.componentName.flattenToShortString()"

    invoke-static {v11, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v12

    iget-wide v13, v2, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    invoke-static {v2}, Lp0/a;->b(Landroid/content/pm/PackageInfo;)J

    move-result-wide v15

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v17

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_5

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2}, Lcom/honeyspace/common/utils/BitmapExtensionKt;->copyWithConfig(Landroid/graphics/Bitmap;Landroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-static {v0}, Lv8/i0;->q(Landroid/graphics/Bitmap;)I

    move-result v0

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_2
    move/from16 v18, v0

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v19

    iget-object v0, v1, Lv8/i0;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/LocaleList;->toLanguageTags()Ljava/lang/String;

    move-result-object v0

    const-string v2, "context.resources.config\u2026.locales.toLanguageTags()"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lv8/i0;->v()Ljava/lang/String;

    move-result-object v21

    move-object v10, v5

    move-object/from16 v20, v0

    invoke-direct/range {v10 .. v21}, Lcom/honeyspace/sdk/database/entity/IconData;-><init>(Ljava/lang/String;IJJLandroid/graphics/Bitmap;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "insert"

    new-instance v2, Lv8/r;

    invoke-direct {v2, v1, v5, v9}, Lv8/r;-><init>(Lv8/i0;Lcom/honeyspace/sdk/database/entity/IconData;Lkotlin/coroutines/Continuation;)V

    iput-object v1, v3, Lv8/q;->e:Lv8/i0;

    iput v6, v3, Lv8/q;->j:I

    invoke-virtual {v1, v0, v2, v3}, Lv8/i0;->A(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    if-ne v0, v4, :cond_6

    goto :goto_5

    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "insert fail : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    :goto_4
    sget-object v4, Lmm/n;->a:Lmm/n;

    :goto_5
    return-object v4

    :catchall_0
    move-exception v0

    monitor-exit v5

    throw v0
.end method

.method public static final b(Lv8/i0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Lv8/s;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lv8/s;

    iget v3, v2, Lv8/s;->p:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lv8/s;->p:I

    goto :goto_0

    :cond_0
    new-instance v2, Lv8/s;

    invoke-direct {v2, v0, v1}, Lv8/s;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lv8/s;->n:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lv8/s;->p:I

    sget-object v5, Lmm/n;->a:Lmm/n;

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v8, :cond_2

    if-ne v4, v7, :cond_1

    iget-object v0, v2, Lv8/s;->l:Ljava/util/Iterator;

    iget-object v4, v2, Lv8/s;->k:Landroid/os/UserHandle;

    iget-object v9, v2, Lv8/s;->j:Ljava/util/Iterator;

    iget-object v10, v2, Lv8/s;->i:Ljava/util/Set;

    iget-object v11, v2, Lv8/s;->h:Ljava/lang/String;

    iget-object v12, v2, Lv8/s;->e:Lv8/i0;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lv8/s;->m:Landroid/content/pm/LauncherActivityInfo;

    iget-object v4, v2, Lv8/s;->l:Ljava/util/Iterator;

    iget-object v9, v2, Lv8/s;->k:Landroid/os/UserHandle;

    iget-object v10, v2, Lv8/s;->j:Ljava/util/Iterator;

    iget-object v11, v2, Lv8/s;->i:Ljava/util/Set;

    iget-object v12, v2, Lv8/s;->h:Ljava/lang/String;

    iget-object v13, v2, Lv8/s;->e:Lv8/i0;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object v1, Lcom/honeyspace/common/utils/ThreadVerifier;->Companion:Lcom/honeyspace/common/utils/ThreadVerifier$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/ThreadVerifier$Companion;->assertNonMainThread()V

    iget-object v1, v0, Lv8/i0;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/LocaleList;->toLanguageTags()Ljava/lang/String;

    move-result-object v1

    const-string v4, "context.resources.config\u2026.locales.toLanguageTags()"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v9, v0, Lv8/i0;->v:Landroid/content/pm/LauncherApps;

    invoke-virtual {v9}, Landroid/content/pm/LauncherApps;->getProfiles()Ljava/util/List;

    move-result-object v9

    const-string v10, "launcherApps.profiles"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_4
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/os/UserHandle;

    iget-object v11, v0, Lv8/i0;->v:Landroid/content/pm/LauncherApps;

    invoke-virtual {v11, v6, v10}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v11

    const-string v12, "launcherApps.getActivityList(null, user)"

    invoke-static {v11, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v12}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v13

    invoke-virtual {v13}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v13

    iget-object v14, v0, Lv8/i0;->e:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v13, v14}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v12}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "skip icon validation check - "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_6

    :cond_5
    iget-object v13, v0, Lv8/i0;->h:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {v13}, Lcom/honeyspace/data/db/IconDB;->s()Lw8/o;

    move-result-object v13

    invoke-virtual {v12}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v14

    invoke-virtual {v14}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v14

    const-string v15, "info.componentName.flattenToShortString()"

    invoke-static {v14, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v15

    iput-object v0, v2, Lv8/s;->e:Lv8/i0;

    iput-object v1, v2, Lv8/s;->h:Ljava/lang/String;

    iput-object v4, v2, Lv8/s;->i:Ljava/util/Set;

    iput-object v9, v2, Lv8/s;->j:Ljava/util/Iterator;

    iput-object v10, v2, Lv8/s;->k:Landroid/os/UserHandle;

    iput-object v11, v2, Lv8/s;->l:Ljava/util/Iterator;

    iput-object v12, v2, Lv8/s;->m:Landroid/content/pm/LauncherActivityInfo;

    iput v8, v2, Lv8/s;->p:I

    invoke-virtual {v13, v15, v14, v2}, Lw8/o;->a(ILjava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v13

    if-ne v13, v3, :cond_6

    goto :goto_3

    :cond_6
    move-object/from16 v16, v13

    move-object v13, v0

    move-object v0, v12

    move-object v12, v1

    move-object/from16 v1, v16

    move-object/from16 v17, v11

    move-object v11, v4

    move-object/from16 v4, v17

    move-object/from16 v18, v10

    move-object v10, v9

    move-object/from16 v9, v18

    :goto_2
    check-cast v1, Lcom/honeyspace/sdk/database/entity/IconData;

    const-string v14, "info.componentName"

    if-nez v1, :cond_8

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v8, "checkIconValidation - ADD : "

    invoke-direct {v15, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v13, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v8

    invoke-static {v8, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v14, "user"

    invoke-static {v9, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v8, v9}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iput-object v13, v2, Lv8/s;->e:Lv8/i0;

    iput-object v12, v2, Lv8/s;->h:Ljava/lang/String;

    iput-object v11, v2, Lv8/s;->i:Ljava/util/Set;

    iput-object v10, v2, Lv8/s;->j:Ljava/util/Iterator;

    iput-object v9, v2, Lv8/s;->k:Landroid/os/UserHandle;

    iput-object v4, v2, Lv8/s;->l:Ljava/util/Iterator;

    iput-object v6, v2, Lv8/s;->m:Landroid/content/pm/LauncherActivityInfo;

    iput v7, v2, Lv8/s;->p:I

    invoke-virtual {v13, v0, v1}, Lv8/i0;->B(Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object v0

    if-ne v0, v3, :cond_7

    :goto_3
    move-object v5, v3

    goto/16 :goto_8

    :cond_7
    move-object v0, v4

    move-object v4, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    :goto_4
    move-object v6, v9

    move-object v1, v11

    move-object v9, v4

    move-object v4, v0

    move-object v0, v12

    goto/16 :goto_5

    :cond_8
    new-instance v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v0}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-static {v0, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v14

    invoke-direct {v8, v0, v14}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;I)V

    invoke-virtual {v13, v8}, Lv8/i0;->t(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-nez v0, :cond_9

    goto/16 :goto_8

    :cond_9
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/IconData;->getLastUpdated()J

    move-result-wide v14

    iget-wide v6, v0, Landroid/content/pm/PackageInfo;->lastUpdateTime:J

    cmp-long v6, v14, v6

    if-nez v6, :cond_a

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/IconData;->getVersion()J

    move-result-wide v6

    invoke-static {v0}, Lk9/a;->M(Landroid/content/pm/PackageInfo;)J

    move-result-wide v14

    cmp-long v0, v6, v14

    if-nez v0, :cond_a

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/IconData;->getSystemState()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/IconData;->getTheme()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v13}, Lv8/i0;->v()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    :cond_a
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/IconData;->getComponentName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/IconData;->getVersion()J

    move-result-wide v6

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v14, "checkIconValidation - UPDATE : "

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/source/entity/PackageKey;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1, v9}, Lcom/honeyspace/sdk/source/entity/PackageKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-interface {v11, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_b
    move-object v6, v10

    move-object v10, v11

    move-object v1, v12

    move-object v0, v13

    :goto_5
    move-object v11, v4

    move-object v4, v10

    move-object v10, v9

    move-object v9, v6

    :goto_6
    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    goto/16 :goto_1

    :cond_c
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageKey;

    new-instance v2, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageKey;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageKey;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    sget-object v4, Lnm/o;->e:Lnm/o;

    invoke-direct {v2, v3, v1, v4}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;-><init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    goto :goto_7

    :cond_d
    :goto_8
    return-object v5
.end method

.method public static final synthetic c(Lv8/i0;)I
    .locals 0

    iget p0, p0, Lv8/i0;->H:I

    return p0
.end method

.method public static final synthetic d(Lv8/i0;)I
    .locals 0

    iget p0, p0, Lv8/i0;->G:I

    return p0
.end method

.method public static final synthetic e(Lv8/i0;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lv8/i0;->e:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic f(Lv8/i0;)I
    .locals 0

    iget p0, p0, Lv8/i0;->D:I

    return p0
.end method

.method public static final synthetic g(Lv8/i0;)Lcom/honeyspace/data/db/IconDB;
    .locals 0

    iget-object p0, p0, Lv8/i0;->h:Lcom/honeyspace/data/db/IconDB;

    return-object p0
.end method

.method public static final synthetic h(Lv8/i0;)Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0

    iget-object p0, p0, Lv8/i0;->r:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public static final i(Lv8/i0;Landroid/content/res/Configuration;)Z
    .locals 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p1, Landroid/content/res/Configuration;->mcc:I

    iget v1, p0, Lv8/i0;->H:I

    if-ne v0, v1, :cond_1

    iget p1, p1, Landroid/content/res/Configuration;->mnc:I

    iget p0, p0, Lv8/i0;->G:I

    if-eq p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static final j(Lv8/i0;Landroid/content/res/Configuration;)Z
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lv8/i0;->E:I

    iget p1, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    if-eq v0, p1, :cond_1

    iget p0, p0, Lv8/i0;->F:I

    sget-object p1, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result p1

    if-ge p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static final synthetic k(Lv8/i0;I)V
    .locals 0

    iput p1, p0, Lv8/i0;->H:I

    return-void
.end method

.method public static final synthetic l(Lv8/i0;I)V
    .locals 0

    iput p1, p0, Lv8/i0;->G:I

    return-void
.end method

.method public static final synthetic m(Lv8/i0;I)V
    .locals 0

    iput p1, p0, Lv8/i0;->F:I

    return-void
.end method

.method public static final synthetic n(Lv8/i0;I)V
    .locals 0

    iput p1, p0, Lv8/i0;->D:I

    return-void
.end method

.method public static final synthetic o(Lv8/i0;I)V
    .locals 0

    iput p1, p0, Lv8/i0;->E:I

    return-void
.end method

.method public static q(Landroid/graphics/Bitmap;)I
    .locals 20

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    mul-int/2addr v1, v0

    int-to-double v0, v1

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, v0, v2

    if-gez v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    double-to-int v0, v0

    :goto_0
    const/4 v1, 0x3

    new-array v1, v1, [F

    const/4 v2, 0x0

    invoke-static {v1, v2}, Ljava/util/Arrays;->fill([FF)V

    const/16 v4, 0x168

    new-array v5, v4, [F

    invoke-static {v5, v2}, Ljava/util/Arrays;->fill([FF)V

    const/16 v2, 0x14

    new-array v6, v2, [I

    const/4 v7, 0x0

    invoke-static {v6, v7}, Ljava/util/Arrays;->fill([II)V

    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    invoke-static {v7, v8}, Lk9/c;->X0(II)Lan/c;

    move-result-object v8

    invoke-static {v8, v0}, Lk9/c;->T0(Lan/c;I)Lan/a;

    move-result-object v8

    const/16 v11, 0xff

    const/4 v12, -0x1

    iget v13, v8, Lan/a;->e:I

    iget v14, v8, Lan/a;->h:I

    iget v8, v8, Lan/a;->i:I

    if-lez v8, :cond_1

    if-le v13, v14, :cond_2

    :cond_1
    if-gez v8, :cond_d

    if-gt v14, v13, :cond_d

    :cond_2
    move v15, v7

    const/high16 v16, -0x40800000    # -1.0f

    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    invoke-static {v7, v10}, Lk9/c;->X0(II)Lan/c;

    move-result-object v10

    invoke-static {v10, v0}, Lk9/c;->T0(Lan/c;I)Lan/a;

    move-result-object v10

    iget v9, v10, Lan/a;->e:I

    iget v3, v10, Lan/a;->h:I

    iget v10, v10, Lan/a;->i:I

    if-lez v10, :cond_3

    if-le v9, v3, :cond_4

    :cond_3
    if-gez v10, :cond_a

    if-gt v3, v9, :cond_a

    :cond_4
    move-object/from16 v2, p0

    :goto_2
    invoke-virtual {v2, v9, v13}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v18

    invoke-static/range {v18 .. v18}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    const/16 v7, 0x80

    if-lt v4, v7, :cond_7

    invoke-static/range {v18 .. v18}, Landroid/graphics/Color;->red(I)I

    move-result v4

    invoke-static/range {v18 .. v18}, Landroid/graphics/Color;->green(I)I

    move-result v7

    move/from16 v19, v0

    invoke-static/range {v18 .. v18}, Landroid/graphics/Color;->blue(I)I

    move-result v0

    invoke-static {v11, v4, v7, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-static {v0, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v4, 0x0

    aget v7, v1, v4

    float-to-int v4, v7

    if-ltz v4, :cond_8

    const/16 v7, 0x168

    if-lt v4, v7, :cond_5

    goto :goto_3

    :cond_5
    const/16 v7, 0x14

    if-ge v15, v7, :cond_6

    add-int/lit8 v17, v15, 0x1

    aput v0, v6, v15

    move/from16 v15, v17

    :cond_6
    const/4 v0, 0x1

    aget v17, v1, v0

    const/4 v0, 0x2

    aget v18, v1, v0

    mul-float v17, v17, v18

    aget v0, v5, v4

    add-float v0, v0, v17

    aput v0, v5, v4

    cmpl-float v17, v0, v16

    if-lez v17, :cond_9

    move/from16 v16, v0

    move v12, v4

    goto :goto_4

    :cond_7
    move/from16 v19, v0

    :cond_8
    :goto_3
    const/16 v7, 0x14

    :cond_9
    :goto_4
    if-eq v9, v3, :cond_b

    add-int/2addr v9, v10

    move/from16 v0, v19

    const/16 v4, 0x168

    const/4 v7, 0x0

    goto :goto_2

    :cond_a
    move/from16 v19, v0

    move v7, v2

    move-object/from16 v2, p0

    :cond_b
    if-eq v13, v14, :cond_c

    add-int/2addr v13, v8

    move v2, v7

    move/from16 v0, v19

    const/16 v4, 0x168

    const/4 v7, 0x0

    goto/16 :goto_1

    :cond_c
    move v4, v15

    const/4 v0, 0x0

    goto :goto_5

    :cond_d
    const/4 v0, 0x0

    const/4 v4, 0x0

    :goto_5
    invoke-static {v11, v0, v0, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v2

    new-instance v3, Landroid/util/SparseArray;

    invoke-direct {v3}, Landroid/util/SparseArray;-><init>()V

    move v5, v0

    const/high16 v10, -0x40800000    # -1.0f

    :goto_6
    if-ge v5, v4, :cond_11

    aget v7, v6, v5

    invoke-static {v7, v1}, Landroid/graphics/Color;->colorToHSV(I[F)V

    aget v8, v1, v0

    float-to-int v8, v8

    if-ne v8, v12, :cond_f

    const/4 v8, 0x1

    aget v9, v1, v8

    const/16 v11, 0x64

    int-to-float v11, v11

    mul-float/2addr v11, v9

    float-to-int v11, v11

    const/4 v13, 0x2

    aget v14, v1, v13

    const/16 v15, 0x2710

    int-to-float v15, v15

    mul-float/2addr v15, v14

    float-to-int v15, v15

    add-int/2addr v11, v15

    mul-float/2addr v9, v14

    invoke-virtual {v3, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Float;

    if-nez v14, :cond_e

    goto :goto_7

    :cond_e
    invoke-virtual {v14}, Ljava/lang/Float;->floatValue()F

    move-result v14

    add-float/2addr v9, v14

    :goto_7
    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-virtual {v3, v11, v14}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    cmpl-float v11, v9, v10

    if-lez v11, :cond_10

    move v2, v7

    move v10, v9

    goto :goto_8

    :cond_f
    const/4 v8, 0x1

    const/4 v13, 0x2

    :cond_10
    :goto_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    :cond_11
    return v2
.end method


# virtual methods
.method public final A(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    instance-of v0, p3, Lv8/e0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lv8/e0;

    iget v1, v0, Lv8/e0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv8/e0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv8/e0;

    invoke-direct {v0, p0, p3}, Lv8/e0;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lv8/e0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lv8/e0;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lv8/e0;->h:Ljava/lang/String;

    iget-object p0, v0, Lv8/e0;->e:Lv8/i0;

    :try_start_0
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_1
    iput-object p0, v0, Lv8/e0;->e:Lv8/i0;

    iput-object p1, v0, Lv8/e0;->h:Ljava/lang/String;

    iput v3, v0, Lv8/e0;->k:I

    invoke-interface {p2, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    sget-object p2, Lmm/n;->a:Lmm/n;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p2

    invoke-static {p2}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p2

    :goto_2
    invoke-static {p2}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p3

    if-eqz p3, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error occurred while "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". - "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    return-object p2
.end method

.method public final B(Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    .locals 10

    sget-object v0, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/content/pm/LauncherActivityInfo;->semGetBadgedIconForIconTray(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/content/pm/LauncherActivityInfo;->getBadgedIcon(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v2

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v1, v2, v0, v3}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v1, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lv8/i0;->w:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter v2

    :try_start_0
    new-instance v3, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    invoke-virtual {p1}, Landroid/content/pm/LauncherActivityInfo;->getLabel()Ljava/lang/CharSequence;

    move-result-object p1

    const-string v4, "info.label"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v3, v0, p1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;-><init>(Landroid/graphics/Bitmap;Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-interface {p1, p2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    iget-object v4, p0, Lv8/i0;->i:Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lv8/i0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v6, 0x0

    new-instance v7, Lv8/g0;

    invoke-direct {v7, p0, p2, v1}, Lv8/g0;-><init>(Lv8/i0;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object v1, v3

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit v2

    throw p0

    :cond_2
    :goto_1
    return-object v1
.end method

.method public final C(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6

    instance-of v0, p4, Lv8/h0;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lv8/h0;

    iget v1, v0, Lv8/h0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv8/h0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv8/h0;

    invoke-direct {v0, p0, p4}, Lv8/h0;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lv8/h0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lv8/h0;->k:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v4, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lv8/h0;->h:Ljava/lang/Object;

    check-cast p0, Ljava/util/Iterator;

    iget-object p1, v0, Lv8/h0;->e:Lv8/i0;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lv8/h0;->h:Ljava/lang/Object;

    move-object p3, p0

    check-cast p3, Ljava/util/List;

    iget-object p0, v0, Lv8/h0;->e:Lv8/i0;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iput-object p0, v0, Lv8/h0;->e:Lv8/i0;

    iput-object p3, v0, Lv8/h0;->h:Ljava/lang/Object;

    iput v4, v0, Lv8/h0;->k:I

    invoke-virtual {p0, p1, p2, v0}, Lv8/i0;->z(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object v5, p1

    move-object p1, p0

    move-object p0, v5

    :cond_5
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/pm/LauncherActivityInfo;

    new-instance p3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p2}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object p4

    const-string v2, "it.componentName"

    invoke-static {p4, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/pm/LauncherActivityInfo;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    const-string v2, "it.user"

    invoke-static {p2, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p3, p4, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iput-object p1, v0, Lv8/h0;->e:Lv8/i0;

    iput-object p0, v0, Lv8/h0;->h:Ljava/lang/Object;

    iput v3, v0, Lv8/h0;->k:I

    invoke-virtual {p1, p3, v0}, Lv8/i0;->w(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_5

    return-object v1

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lv8/i0;->n:Ljava/lang/String;

    return-object p0
.end method

.method public final p(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lv8/t;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lv8/t;

    iget v1, v0, Lv8/t;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv8/t;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv8/t;

    invoke-direct {v0, p0, p2}, Lv8/t;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lv8/t;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lv8/t;->j:I

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Lv8/t;->e:Lv8/i0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v7, p0, Lv8/i0;->e:Landroid/content/Context;

    iget-object v8, p0, Lv8/i0;->i:Lkotlinx/coroutines/CoroutineScope;

    const-string p2, "clearIconCacheAndDB - reason: "

    invoke-static {p2, p1}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object v6, p0

    invoke-static/range {v6 .. v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iget-object p1, p0, Lv8/i0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance p2, Lv8/v;

    invoke-direct {p2, p0, v3}, Lv8/v;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lv8/t;->e:Lv8/i0;

    iput v5, v0, Lv8/t;->j:I

    invoke-static {p1, p2, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    iget-object p1, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter p1

    :try_start_0
    iget-object p2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p1

    iget-object p1, p0, Lv8/i0;->y:Lum/a;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    :cond_5
    iget-object p0, p0, Lv8/i0;->t:Lkotlinx/coroutines/flow/MutableSharedFlow;

    sget-object p1, Lmm/n;->a:Lmm/n;

    iput-object v3, v0, Lv8/t;->e:Lv8/i0;

    iput v4, v0, Lv8/t;->j:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method public final r()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getDISPLAY_NIGHT_THEME()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object p0, p0, Lv8/i0;->l:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final s(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    iget-object v0, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter v0

    if-eqz p2, :cond_4

    :try_start_0
    iget-object v1, p0, Lv8/i0;->B:Ljava/lang/Integer;

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_4

    iget-object v1, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    goto :goto_3

    :catchall_0
    move-exception p0

    goto :goto_6

    :cond_4
    :goto_2
    move-object v1, p1

    :goto_3
    iget-object v2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_4

    :cond_5
    const/4 v2, 0x0

    :goto_4
    iget-object v3, p0, Lv8/i0;->w:Lmm/j;

    invoke-virtual {v3}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Bitmap;

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    iget-object p0, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {p0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :cond_6
    monitor-exit v0

    if-eqz p3, :cond_7

    iget-object v0, p0, Lv8/i0;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    goto :goto_5

    :cond_7
    iget-object v0, p0, Lv8/i0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    :goto_5
    new-instance v7, Lv8/w;

    const/4 v6, 0x0

    move-object v1, v7

    move v2, p3

    move-object v3, p0

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lv8/w;-><init>(ZLv8/i0;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)V

    invoke-static {v0, v7, p4}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_6
    monitor-exit v0

    throw p0
.end method

.method public final t(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/content/pm/PackageInfo;
    .locals 4

    :try_start_0
    iget-object v0, p0, Lv8/i0;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v2

    const/16 v3, 0x2000

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/pm/PackageManager;->semGetPackageInfoAsUser(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;

    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getPackageInfoAsUser - NameNotFoundException("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final u()Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lv8/i0;->z:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public final v()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lv8/i0;->B:Ljava/lang/Integer;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lv8/i0;->A:Ljava/lang/String;

    goto :goto_1

    :cond_1
    :goto_0
    const-string v0, ""

    :goto_1
    iget-object v1, p0, Lv8/i0;->m:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/OpenThemeDataSource;->getIconPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lv8/i0;->r()Z

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "|"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final w(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    iget-object v0, p0, Lv8/i0;->v:Landroid/content/pm/LauncherApps;

    instance-of v1, p2, Lv8/x;

    if-eqz v1, :cond_0

    move-object v1, p2

    check-cast v1, Lv8/x;

    iget v2, v1, Lv8/x;->k:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Lv8/x;->k:I

    goto :goto_0

    :cond_0
    new-instance v1, Lv8/x;

    invoke-direct {v1, p0, p2}, Lv8/x;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v1, Lv8/x;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v3, v1, Lv8/x;->k:I

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v3, :cond_3

    if-eq v3, v6, :cond_2

    if-ne v3, v5, :cond_1

    iget-object p1, v1, Lv8/x;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object p0, v1, Lv8/x;->e:Lv8/i0;

    :try_start_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p1, v1, Lv8/x;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object p0, v1, Lv8/x;->e:Lv8/i0;

    :try_start_1
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    :try_start_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v0, p2, v3}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p2

    const-string v3, "it"

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v7, v3

    check-cast v7, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v7}, Landroid/content/pm/LauncherActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v8

    invoke-static {v7, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_1

    :cond_5
    move-object v3, v4

    :goto_1
    check-cast v3, Landroid/content/pm/LauncherActivityInfo;

    if-nez v3, :cond_6

    new-instance p2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {p2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {p2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {p2, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v0, p2, v3}, Landroid/content/pm/LauncherApps;->resolveActivity(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/content/pm/LauncherActivityInfo;

    move-result-object v3

    :cond_6
    if-eqz v3, :cond_8

    iput-object p0, v1, Lv8/x;->e:Lv8/i0;

    iput-object p1, v1, Lv8/x;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v6, v1, Lv8/x;->k:I

    invoke-virtual {p0, v3, p1}, Lv8/i0;->B(Landroid/content/pm/LauncherActivityInfo;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object p2

    if-ne p2, v2, :cond_7

    return-object v2

    :cond_7
    :goto_2
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    :goto_3
    move-object v4, p2

    goto :goto_8

    :catch_0
    move-exception p2

    goto :goto_5

    :cond_8
    iput-object p0, v1, Lv8/x;->e:Lv8/i0;

    iput-object p1, v1, Lv8/x;->h:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v5, v1, Lv8/x;->k:I

    invoke-virtual {p0, p1}, Lv8/i0;->x(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    move-result-object p2

    if-ne p2, v2, :cond_9

    return-object v2

    :cond_9
    :goto_4
    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_3

    :goto_5
    instance-of v0, p2, Landroid/content/pm/PackageManager$NameNotFoundException;

    if-eqz v0, :cond_a

    move v0, v6

    goto :goto_6

    :cond_a
    instance-of v0, p2, Ljava/lang/NullPointerException;

    :goto_6
    if-eqz v0, :cond_b

    goto :goto_7

    :cond_b
    instance-of v6, p2, Ljava/lang/IllegalArgumentException;

    :goto_7
    const-string v0, ", "

    const-string v1, "loadingFromSystem - "

    if-eqz v6, :cond_c

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :cond_c
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_8
    return-object v4
.end method

.method public final x(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconAndLabel;
    .locals 11

    invoke-virtual {p0, p1}, Lv8/i0;->t(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lv8/i0;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, v0, v3}, Landroid/content/pm/PackageManager;->semGetApplicationIconForIconTray(Landroid/content/pm/ApplicationInfo;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const-string v3, "context.packageManager.s\u2026UIRCLE_MODE\n            )"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v4

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v3

    const/4 v5, 0x4

    invoke-static {v2, v4, v3, v5}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Bitmap;->copy(Landroid/graphics/Bitmap$Config;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter v3

    :try_start_0
    new-instance v4, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    iget-object v5, p0, Lv8/i0;->e:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    const-string v5, "it.loadLabel(context.packageManager)"

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v4, v2, v0}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;-><init>(Landroid/graphics/Bitmap;Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v3

    iget-object v5, p0, Lv8/i0;->i:Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, p0, Lv8/i0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v7, 0x0

    new-instance v8, Lv8/y;

    invoke-direct {v8, p0, p1, v1}, Lv8/y;-><init>(Lv8/i0;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x2

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-object v1, v4

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v3

    throw p0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public final y(Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p2, Lv8/a0;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lv8/a0;

    iget v1, v0, Lv8/a0;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv8/a0;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv8/a0;

    invoke-direct {v0, p0, p2}, Lv8/a0;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lv8/a0;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lv8/a0;->i:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast p2, Lmm/h;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "remove icon cache & DB by user : "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter p2

    :try_start_0
    iget-object v2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v6

    invoke-static {v6, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v5, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-interface {v5, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_5
    monitor-exit p2

    const-string p2, "removeIconData"

    new-instance v2, Lv8/b0;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, v4}, Lv8/b0;-><init>(Lv8/i0;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)V

    iput v3, v0, Lv8/a0;->i:I

    invoke-virtual {p0, p2, v2, v0}, Lv8/i0;->A(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit p2

    throw p0
.end method

.method public final z(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p3, Lv8/c0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lv8/c0;

    iget v1, v0, Lv8/c0;->i:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lv8/c0;->i:I

    goto :goto_0

    :cond_0
    new-instance v0, Lv8/c0;

    invoke-direct {v0, p0, p3}, Lv8/c0;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lv8/c0;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lv8/c0;->i:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast p3, Lmm/h;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto/16 :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v2, "remove icon cache & DB : "

    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p3, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter p3

    :try_start_0
    iget-object v2, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v6, p1, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->equalsTo(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v6, v5}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v5, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-interface {v5, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_5
    monitor-exit p3

    const-string p3, "removeIconDataByPackageName"

    new-instance v2, Lv8/d0;

    const/4 v4, 0x0

    invoke-direct {v2, p0, p1, p2, v4}, Lv8/d0;-><init>(Lv8/i0;Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)V

    iput v3, v0, Lv8/c0;->i:I

    invoke-virtual {p0, p3, v2, v0}, Lv8/i0;->A(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit p3

    throw p0
.end method
