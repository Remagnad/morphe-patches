.class public final Lxb/n;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lxb/m0;


# direct methods
.method public synthetic constructor <init>(Lxb/m0;I)V
    .locals 0

    iput p2, p0, Lxb/n;->e:I

    iput-object p1, p0, Lxb/n;->h:Lxb/m0;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lxb/n;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 159
    :pswitch_0
    invoke-virtual {p0}, Lxb/n;->invoke()V

    return-object v0

    .line 160
    :pswitch_1
    invoke-virtual {p0}, Lxb/n;->invoke()V

    return-object v0

    .line 161
    :pswitch_2
    invoke-virtual {p0}, Lxb/n;->invoke()V

    return-object v0

    .line 162
    :pswitch_3
    invoke-virtual {p0}, Lxb/n;->invoke()V

    return-object v0

    .line 163
    :goto_0
    iget-object p0, p0, Lxb/n;->h:Lxb/m0;

    iget-boolean p0, p0, Lxb/m0;->F:Z

    .line 164
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 31

    move-object/from16 v0, p0

    iget v1, v0, Lxb/n;->e:I

    iget-object v0, v0, Lxb/n;->h:Lxb/m0;

    const/4 v2, 0x0

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_8

    .line 1
    :pswitch_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    .line 3
    iget-object v1, v0, Lxb/m0;->n:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isCoverDisplay(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_0
    if-eqz v1, :cond_2

    .line 4
    sget-object v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    goto :goto_1

    :cond_2
    sget-object v1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    .line 5
    :goto_1
    iget-object v5, v0, Lxb/m0;->honeyDataSource:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz v5, :cond_11

    .line 6
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v6

    invoke-interface {v5, v6, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v1

    .line 7
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    .line 8
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRefPackageName()Ljava/lang/String;

    move-result-object v6

    .line 9
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getType()Ljava/lang/String;

    move-result-object v7

    .line 10
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v8

    .line 11
    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getPositionData()Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v5

    .line 12
    invoke-virtual {v0, v6, v7, v8, v5}, Lxb/m0;->layoutHoney(Ljava/lang/String;Ljava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;)V

    goto :goto_2

    .line 13
    :cond_3
    iget-boolean v1, v0, Lxb/m0;->C:Z

    if-nez v1, :cond_10

    .line 14
    iget-object v1, v0, Lxb/m0;->B:Lvb/a;

    if-nez v1, :cond_4

    .line 15
    new-instance v1, Lvb/a;

    .line 16
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 17
    new-instance v12, Lvb/b;

    .line 18
    new-instance v7, Lxb/g0;

    invoke-direct {v7, v4, v0}, Lxb/g0;-><init>(ILxb/m0;)V

    .line 19
    new-instance v8, Lxb/g0;

    const/4 v4, 0x2

    invoke-direct {v8, v4, v0}, Lxb/g0;-><init>(ILxb/m0;)V

    .line 20
    new-instance v9, Lxb/i0;

    invoke-direct {v9, v0}, Lxb/i0;-><init>(Lxb/m0;)V

    .line 21
    new-instance v10, Lxb/g0;

    const/4 v4, 0x3

    invoke-direct {v10, v4, v0}, Lxb/g0;-><init>(ILxb/m0;)V

    .line 22
    iget-object v11, v0, Lxb/m0;->e:Lcom/honeyspace/sdk/HoneySharedData;

    move-object v6, v12

    .line 23
    invoke-direct/range {v6 .. v11}, Lvb/b;-><init>(Lxb/g0;Lxb/g0;Lxb/i0;Lxb/g0;Lcom/honeyspace/sdk/HoneySharedData;)V

    .line 24
    new-instance v4, Lc6/a;

    invoke-direct {v4}, Lc6/a;-><init>()V

    .line 25
    invoke-direct {v1, v5, v12, v4}, Lvb/a;-><init>(Landroid/content/Context;Lvb/b;Lc6/a;)V

    .line 26
    invoke-virtual {v1}, Lvb/a;->l()V

    .line 27
    invoke-virtual {v1}, Lvb/a;->k()V

    .line 28
    iput-object v1, v0, Lxb/m0;->B:Lvb/a;

    .line 29
    :cond_4
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHiltComponent()Lcom/honeyspace/common/di/HoneyComponent;

    move-result-object v1

    const-string v4, "homeView"

    if-eqz v1, :cond_6

    .line 30
    const-class v5, Lxb/b;

    invoke-static {v1, v5}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lxb/b;

    iget-object v5, v0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz v5, :cond_5

    check-cast v1, Lgl/o;

    .line 31
    iget-object v6, v1, Lgl/o;->h:Ljavax/inject/Provider;

    .line 32
    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    .line 33
    iput-object v6, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyPotScope:Lkotlinx/coroutines/CoroutineScope;

    .line 34
    iget-object v6, v1, Lgl/o;->e:Lgl/t;

    iget-object v7, v6, Lgl/t;->c:Lcom/honeyspace/common/di/CoroutineModule;

    invoke-static {v7}, Lcom/honeyspace/common/di/CoroutineModule_ProvideDefaultDispatcherFactory;->provideDefaultDispatcher(Lcom/honeyspace/common/di/CoroutineModule;)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v7

    .line 35
    iput-object v7, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    .line 36
    iget-object v7, v1, Lgl/o;->f:Lgl/q;

    iget-object v8, v7, Lgl/q;->i1:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    .line 37
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->quickOptionUtil:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    .line 38
    iget-object v8, v7, Lgl/q;->q3:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/LocatedAppBouncing;

    .line 39
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->locatedAppBouncing:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    .line 40
    iget-object v8, v6, Lgl/t;->w2:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lvb/h;

    .line 41
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->pageOverlayMover:Lvb/h;

    .line 42
    iget-object v8, v7, Lgl/q;->N1:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    .line 43
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->resizableFrameHolder:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    .line 44
    iget-object v8, v7, Lgl/q;->O0:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/HoneySharedData;

    .line 45
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    .line 46
    iget-object v8, v7, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 47
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 48
    iget-object v8, v7, Lgl/q;->A1:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/HoneyWindowController;

    .line 49
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->honeyWindowController:Lcom/honeyspace/sdk/HoneyWindowController;

    .line 50
    iget-object v8, v6, Lgl/t;->r:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    .line 51
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    .line 52
    iget-object v8, v7, Lgl/q;->x1:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/SPayHandler;

    .line 53
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->sPayHandler:Lcom/honeyspace/ui/common/SPayHandler;

    .line 54
    iget-object v8, v6, Lgl/t;->i0:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    .line 55
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->deXModeHelper:Lcom/honeyspace/common/utils/ClassicDexModeHelper;

    .line 56
    iget-object v8, v6, Lgl/t;->g0:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/common/utils/AccessibilityUtils;

    .line 57
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->accessibilityUtils:Lcom/honeyspace/common/utils/AccessibilityUtils;

    .line 58
    iget-object v8, v6, Lgl/t;->h0:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/NavigationModeSource;

    .line 59
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    .line 60
    iget-object v8, v6, Lgl/t;->L1:Ljavax/inject/Provider;

    invoke-interface {v8}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/common/utils/NavigationSizeSource;

    .line 61
    iput-object v8, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    .line 62
    iget-object v6, v6, Lgl/t;->c0:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/common/log/SALogging;

    .line 63
    iput-object v6, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->saLogging:Lcom/honeyspace/common/log/SALogging;

    .line 64
    iget-object v6, v7, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    .line 65
    iput-object v6, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    .line 66
    iget-object v6, v7, Lgl/q;->w3:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    .line 67
    iput-object v6, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->pageReorder:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    .line 68
    new-instance v6, Lxb/a;

    iget-object v1, v1, Lgl/o;->a:Landroid/content/Context;

    invoke-direct {v6, v1}, Lxb/a;-><init>(Landroid/content/Context;)V

    .line 69
    iget-object v1, v7, Lgl/q;->P0:Ldagger/internal/DelegateFactory;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 70
    iput-object v1, v6, Lxb/a;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    .line 71
    iput-object v6, v5, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->contextPopupMenu:Lxb/a;

    goto :goto_3

    .line 72
    :cond_5
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    .line 73
    :cond_6
    :goto_3
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getDaggerComponent()Ljava/lang/Object;

    .line 74
    iget-object v1, v0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz v1, :cond_f

    .line 75
    iget-object v12, v0, Lxb/m0;->B:Lvb/a;

    .line 76
    new-instance v11, Lxb/j0;

    invoke-direct {v11, v0}, Lxb/j0;-><init>(Lxb/m0;)V

    .line 77
    new-instance v10, Lxb/g0;

    const/4 v5, 0x4

    invoke-direct {v10, v5, v0}, Lxb/g0;-><init>(ILxb/m0;)V

    .line 78
    new-instance v9, Lxb/g0;

    const/4 v6, 0x5

    invoke-direct {v9, v6, v0}, Lxb/g0;-><init>(ILxb/m0;)V

    .line 79
    new-instance v8, Lxb/n;

    invoke-direct {v8, v0, v5}, Lxb/n;-><init>(Lxb/m0;I)V

    .line 80
    new-instance v5, Lxb/g0;

    invoke-direct {v5, v3, v0}, Lxb/g0;-><init>(ILxb/m0;)V

    const-string v3, "systemUiProxy"

    .line 81
    iget-object v6, v0, Lxb/m0;->j:Lcom/honeyspace/sdk/systemui/SystemUiProxy;

    invoke-static {v6, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 82
    iput-object v0, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    .line 83
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getPageOverlayMover()Lvb/h;

    move-result-object v3

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getSPayHandler()Lcom/honeyspace/ui/common/SPayHandler;

    move-result-object v7

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v13, "sPayHandler"

    .line 84
    invoke-static {v7, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 85
    iput-object v1, v3, Lvb/h;->o:Landroid/view/View;

    .line 86
    iput-object v7, v3, Lvb/h;->s:Lcom/honeyspace/ui/common/SPayHandler;

    .line 87
    iput-object v5, v3, Lvb/h;->t:Lum/c;

    .line 88
    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->h:Ljava/util/ArrayList;

    .line 89
    new-instance v5, Lzb/p;

    .line 90
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    const-string v7, "context"

    invoke-static {v14, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v15

    .line 92
    iget-object v13, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    const-string v22, "honeyScreen"

    if-eqz v13, :cond_e

    .line 93
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyWindowController()Lcom/honeyspace/sdk/HoneyWindowController;

    move-result-object v17

    move-object/from16 v16, v13

    move-object v13, v5

    move-object/from16 v18, v6

    move-object/from16 v19, v10

    move-object/from16 v20, v11

    move-object/from16 v21, v8

    .line 94
    invoke-direct/range {v13 .. v21}, Lzb/p;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyWindowController;Lcom/honeyspace/sdk/systemui/SystemUiProxy;Lxb/g0;Lxb/j0;Lxb/n;)V

    .line 95
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    new-instance v13, Lzb/b;

    .line 97
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v14

    .line 99
    iget-object v15, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v15, :cond_d

    .line 100
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v16

    move-object v5, v13

    move-object v2, v7

    move-object v7, v14

    move-object v14, v8

    move-object v8, v15

    move-object v15, v9

    move-object v9, v10

    move-object/from16 v17, v10

    move-object v10, v11

    move-object/from16 v18, v11

    move-object/from16 v11, v16

    .line 101
    invoke-direct/range {v5 .. v11}, Lzb/b;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lxb/g0;Lxb/j0;Lcom/honeyspace/sdk/source/PreferenceDataSource;)V

    .line 102
    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 103
    new-instance v13, Lzb/c;

    .line 104
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 105
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v7

    .line 106
    iget-object v8, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v8, :cond_c

    .line 107
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v11

    move-object v5, v13

    move-object/from16 v9, v17

    move-object/from16 v10, v18

    .line 108
    invoke-direct/range {v5 .. v11}, Lzb/c;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lxb/g0;Lxb/j0;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    .line 109
    invoke-virtual {v3, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v5, Lzb/n;

    .line 111
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v25

    .line 113
    iget-object v7, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v7, :cond_b

    .line 114
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v27

    .line 115
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v28

    .line 116
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getPageReorder()Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    move-result-object v29

    .line 117
    new-instance v8, Lr9/b;

    const/16 v9, 0x18

    invoke-direct {v8, v9, v1}, Lr9/b;-><init>(ILjava/lang/Object;)V

    move-object/from16 v23, v5

    move-object/from16 v24, v6

    move-object/from16 v26, v7

    move-object/from16 v30, v8

    .line 118
    invoke-direct/range {v23 .. v30}, Lzb/n;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lr9/b;)V

    .line 119
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 120
    new-instance v13, Lzb/l;

    .line 121
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 122
    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    .line 123
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getDefaultDispatcher()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v8

    .line 124
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v9

    .line 125
    iget-object v10, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->j:Lcom/honeyspace/sdk/HoneyScreen;

    if-eqz v10, :cond_a

    .line 126
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v11

    .line 127
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getPageOverlayMover()Lvb/h;

    move-result-object v2

    .line 128
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getSPayHandler()Lcom/honeyspace/ui/common/SPayHandler;

    move-result-object v16

    .line 129
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v19

    .line 130
    iget-object v5, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationModeSource:Lcom/honeyspace/sdk/NavigationModeSource;

    if-eqz v5, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getNavigationModeSource()Lcom/honeyspace/sdk/NavigationModeSource;

    move-result-object v5

    move-object/from16 v20, v5

    goto :goto_4

    :cond_7
    const/16 v20, 0x0

    .line 131
    :goto_4
    iget-object v5, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->navigationSizeSource:Lcom/honeyspace/common/utils/NavigationSizeSource;

    if-eqz v5, :cond_8

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->getNavigationSizeSource()Lcom/honeyspace/common/utils/NavigationSizeSource;

    move-result-object v5

    move-object/from16 v21, v5

    goto :goto_5

    :cond_8
    const/16 v21, 0x0

    :goto_5
    move-object v5, v13

    move-object/from16 v23, v4

    move-object v4, v13

    move-object v13, v2

    move-object v2, v14

    move-object/from16 v14, v17

    move-object/from16 v24, v0

    move-object v0, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v19

    move-object/from16 v17, v18

    move-object/from16 v18, v20

    move-object/from16 v19, v21

    .line 132
    invoke-direct/range {v5 .. v19}, Lzb/l;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreen;Lcom/honeyspace/sdk/HoneyScreenManager;Lvb/a;Lvb/h;Lxb/g0;Lcom/honeyspace/ui/common/SPayHandler;Lcom/honeyspace/common/utils/AccessibilityUtils;Lxb/j0;Lcom/honeyspace/sdk/NavigationModeSource;Lcom/honeyspace/common/utils/NavigationSizeSource;)V

    .line 133
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    new-instance v3, Landroid/view/GestureDetector;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    new-instance v5, Lxb/e;

    invoke-direct {v5, v1, v2}, Lxb/e;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Lxb/n;)V

    invoke-direct {v3, v4, v5}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v3, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->k:Landroid/view/GestureDetector;

    .line 135
    new-instance v2, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;

    .line 136
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "power"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type android.os.PowerManager"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/os/PowerManager;

    .line 137
    invoke-direct {v2, v3}, Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;-><init>(Landroid/os/PowerManager;)V

    iput-object v2, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->l:Lcom/honeyspace/ui/common/wrapper/PowerManagerWrapper;

    .line 138
    iput-object v0, v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->m:Lum/c;

    .line 139
    new-instance v2, Lxb/d;

    invoke-direct {v2, v1, v0}, Lxb/d;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Lxb/g0;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnContextClickListener(Landroid/view/View$OnContextClickListener;)V

    move-object/from16 v0, v24

    .line 140
    iget-object v1, v0, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz v1, :cond_9

    .line 141
    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lxb/h0;

    const/4 v6, 0x0

    invoke-direct {v5, v0, v1, v6}, Lxb/h0;-><init>(Lxb/m0;Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_6

    .line 142
    :cond_9
    invoke-static/range {v23 .. v23}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_a
    const/4 v1, 0x0

    .line 143
    invoke-static/range {v22 .. v22}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_b
    const/4 v1, 0x0

    .line 144
    invoke-static/range {v22 .. v22}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_c
    const/4 v1, 0x0

    .line 145
    invoke-static/range {v22 .. v22}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_d
    move-object v1, v2

    .line 146
    invoke-static/range {v22 .. v22}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_e
    move-object v1, v2

    .line 147
    invoke-static/range {v22 .. v22}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_f
    move-object v1, v2

    move-object/from16 v23, v4

    .line 148
    invoke-static/range {v23 .. v23}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_10
    :goto_6
    return-void

    :cond_11
    move-object v1, v2

    const-string v0, "honeyDataSource"

    .line 149
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :pswitch_1
    move-object v1, v2

    .line 150
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_12

    .line 151
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    .line 152
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->setRootView(Landroid/view/View;)V

    .line 153
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 154
    sget-object v2, Lmm/n;->a:Lmm/n;

    goto :goto_7

    :cond_12
    move-object v2, v1

    :goto_7
    if-nez v2, :cond_13

    const-string v1, "configurationChanged spaceRotView is null"

    .line 155
    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_13
    return-void

    .line 156
    :pswitch_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    return-void

    .line 157
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    new-instance v1, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;

    invoke-direct {v1, v0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomescreenPot$setUiLifecycleObserver$1;-><init>(Lxb/m0;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
