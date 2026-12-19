.class public final Lyi/i;
.super Leb/o0;
.source "SourceFile"


# static fields
.field public static final D:Lcom/honeyspace/sdk/AppScreen$Normal;

.field public static final E:Lcom/honeyspace/sdk/AppScreen$OpenFolder;


# instance fields
.field public A:Lum/a;

.field public final B:Lmm/j;

.field public final C:Lyi/g;

.field public final u:Lcom/honeyspace/sdk/HoneySharedData;

.field public final v:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final w:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final x:Lgi/m;

.field public final y:I

.field public final z:Landroidx/lifecycle/ViewModelLazy;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    sput-object v0, Lyi/i;->D:Lcom/honeyspace/sdk/AppScreen$Normal;

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    sput-object v0, Lyi/i;->E:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lgi/m;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedData"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "transitionDispatcher"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "client"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p5}, Leb/o0;-><init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;)V

    iput-object p3, p0, Lyi/i;->u:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p6, p0, Lyi/i;->v:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p7, p0, Lyi/i;->w:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p8, p0, Lyi/i;->x:Lgi/m;

    sget-object p2, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p3

    if-eqz p3, :cond_0

    const/4 p2, 0x2

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p2, 0x3

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 p2, 0x4

    goto :goto_0

    :cond_2
    const/4 p2, 0x1

    :goto_0
    iput p2, p0, Lyi/i;->y:I

    new-instance v3, Lyi/h;

    invoke-direct {v3, p0}, Lyi/h;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v2, Lr9/l;

    const/16 p2, 0x1a

    invoke-direct {v2, p0, p2}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p2, Landroidx/lifecycle/ViewModelLazy;

    const-class p3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    invoke-static {p3}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v6}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lyi/i;->z:Landroidx/lifecycle/ViewModelLazy;

    new-instance p2, Lyi/f;

    invoke-direct {p2, p0, p1}, Lyi/f;-><init>(Lyi/i;Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lyi/i;->B:Lmm/j;

    new-instance p1, Lyi/g;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lyi/g;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    iput-object p1, p0, Lyi/i;->C:Lyi/g;

    return-void
.end method

.method public static final F(Lyi/i;Lcom/honeyspace/sdk/AppScreen;)V
    .locals 19

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    invoke-virtual/range {p0 .. p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->H:Lcb/h;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v8, v0

    const/4 v0, 0x2

    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v9

    const-wide/16 v0, 0x12c

    invoke-virtual {v9, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    new-instance v10, Lcom/honeyspace/common/ui/window/a;

    const/4 v5, 0x3

    move-object v0, v10

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v8

    move-object v4, v9

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/common/ui/window/a;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v9, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v0, Lr8/h;

    const/4 v1, 0x5

    invoke-direct {v0, v8, v6, v1, v7}, Lr8/h;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v0, Lr8/j;

    const/16 v1, 0x9

    invoke-direct {v0, v1, v6, v7}, Lr8/j;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v9, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v9}, Landroid/animation/ValueAnimator;->start()V

    sget-object v10, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    invoke-virtual/range {p0 .. p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "EG_201_S1"

    goto :goto_1

    :cond_1
    const-string v0, "EG_201"

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-boolean v0, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "EG_202_S1"

    goto :goto_1

    :cond_3
    const-string v0, "EG_202"

    :goto_1
    move-object v11, v0

    invoke-virtual/range {p0 .. p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz v0, :cond_4

    const-string v0, "EG_2002"

    goto :goto_2

    :cond_4
    const-string v0, "EG_2076"

    :goto_2
    move-object v12, v0

    const/4 v13, 0x0

    const-wide/16 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1c

    const/16 v18, 0x0

    invoke-static/range {v10 .. v18}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent$default(Lcom/honeyspace/common/log/SALoggingUtils;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;ILjava/lang/Object;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public final G()Lzi/a;
    .locals 0

    iget-object p0, p0, Lyi/i;->B:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lzi/a;

    return-object p0
.end method

.method public final H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;
    .locals 0

    iget-object p0, p0, Lyi/i;->z:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    return-object p0
.end method

.method public final I()Landroid/graphics/Point;
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    iget-object p0, p0, Lyi/i;->w:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v0, :cond_2

    sget-boolean v0, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Landroid/graphics/Point;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    goto :goto_1

    :cond_1
    const/4 p0, 0x5

    :goto_1
    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_2

    :cond_2
    new-instance v0, Landroid/graphics/Point;

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    :goto_2
    return-object v0
.end method

.method public final J(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
    .locals 1

    iget p0, p0, Lyi/i;->y:I

    invoke-static {p0}, Landroidx/appcompat/widget/b3;->g(I)I

    move-result p0

    if-eqz p0, :cond_4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_3

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_1
    sget-boolean p0, Lki/c;->a:Z

    invoke-static {}, Lki/b;->a()Z

    move-result p0

    if-eqz p0, :cond_2

    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_3
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    goto :goto_0

    :cond_4
    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/PhoneIconStyleFactory;-><init>(Landroid/content/Context;)V

    :goto_0
    return-object p0
.end method

.method public final createView()Landroid/view/View;
    .locals 4

    invoke-super {p0}, Leb/o0;->createView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->z1()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    new-instance v2, Lyi/a;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lyi/a;-><init>(Lyi/i;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v1, p0, Lyi/i;->u:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v2, "PausePanel"

    invoke-static {v1, v2}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v2, Lyi/b;

    invoke-direct {v2, p0, v3}, Lyi/b;-><init>(Lyi/i;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_0
    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v1

    iget-object p0, p0, Lyi/i;->C:Lyi/g;

    invoke-virtual {v1, p0, v3}, Lcom/samsung/android/view/SemWindowManager;->registerFoldStateListener(Lcom/samsung/android/view/SemWindowManager$FoldStateListener;Landroid/os/Handler;)V

    return-object v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p0

    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    if-eqz p0, :cond_0

    const-string p0, "Panel"

    goto :goto_0

    :cond_0
    const-string p0, "Setting"

    :goto_0
    const-string v0, "AppsEdge"

    const-string v1, ".FolderPot"

    invoke-static {v0, p0, v1}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final bridge synthetic n()Lhb/i0;
    .locals 0

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p0

    return-object p0
.end method

.method public final o(Lbb/g;)Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 4

    invoke-super {p0, p1}, Leb/o0;->o(Lbb/g;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lyi/i;->J(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;

    move-result-object v0

    invoke-virtual {p0}, Lyi/i;->I()Landroid/graphics/Point;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconSize(I)V

    sget-object v0, Lki/a;->f:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    iget-object v1, p0, Lyi/i;->v:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v1, :cond_1

    :goto_0
    move v2, v1

    :cond_1
    invoke-virtual {p1, v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setHideLabel(Z)V

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    xor-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setHideBadge(Z)V

    invoke-virtual {p1, v1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setMaxLine(I)V

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0, v0}, Lyi/i;->J(Landroid/content/Context;)Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;

    move-result-object v0

    invoke-virtual {p0}, Lyi/i;->I()Landroid/graphics/Point;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v0, v1, v2, v3, v2}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getTextSize$default(Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;ILjava/lang/Object;)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextSize(F)V

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p0

    iget-object p0, p0, Lhb/i0;->H:Lcb/h;

    if-eqz p0, :cond_2

    iget-object v2, p0, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    :cond_2
    sget-object p0, Lcom/honeyspace/ui/common/model/FolderType$FullType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$FullType;

    invoke-static {v2, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, -0x1

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setTextColor(I)V

    :cond_3
    return-object p1
.end method

.method public final onDestroy()V
    .locals 1

    invoke-super {p0}, Leb/o0;->onDestroy()V

    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v0

    iget-object p0, p0, Lyi/i;->C:Lyi/g;

    invoke-virtual {v0, p0}, Lcom/samsung/android/view/SemWindowManager;->unregisterFoldStateListener(Lcom/samsung/android/view/SemWindowManager$FoldStateListener;)V

    return-void
.end method

.method public final w(ILcom/honeyspace/sdk/HoneyState;ZZ)V
    .locals 10

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p2

    invoke-virtual {p2}, Leb/w2;->i()Z

    move-result p2

    if-nez p2, :cond_d

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p2

    iget-object p2, p2, Lhb/i0;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    goto/16 :goto_8

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "openFolder itemId="

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " pageRank="

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p2

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p3

    iget-object p4, p0, Leb/o0;->openFolderFactory:Leb/o2;

    const/4 v9, 0x0

    if-eqz p4, :cond_c

    const-string v0, "folderViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    iget-object v1, p0, Lyi/i;->u:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p3, p2, Leb/w2;->j:Lhb/i0;

    iput-object p4, p2, Leb/w2;->k:Leb/o2;

    iput-object v1, p2, Leb/w2;->l:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p3

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p3}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->y1()Lcb/g;

    move-result-object v0

    iget-object v1, p3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->g1:Lcom/honeyspace/ui/common/model/FolderType;

    invoke-virtual {p3, p4, v0, v1}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x1(Landroid/content/Context;Lcb/g;Lcom/honeyspace/ui/common/model/FolderType;)V

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v4

    iget-object p3, p0, Leb/o0;->n:Lbb/g;

    if-eqz p3, :cond_1

    iget-object p4, p3, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    move-object v6, p4

    goto :goto_0

    :cond_1
    move-object v6, v9

    :goto_0
    if-eqz p3, :cond_2

    iget-object p3, p3, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-object v7, p3

    goto :goto_1

    :cond_2
    move-object v7, v9

    :goto_1
    const/4 v8, 0x0

    move-object v0, p2

    move-object v3, p0

    move v5, p1

    invoke-virtual/range {v0 .. v8}, Leb/w2;->j(Landroid/content/Context;Landroid/view/LayoutInflater;Leb/o0;Lcom/honeyspace/common/utils/AccessibilityUtils;ILcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/ui/common/iconview/FolderIconView;Landroid/view/ViewGroup;)V

    iget-object p3, p2, Leb/w2;->h:Leb/u1;

    if-eqz p3, :cond_3

    invoke-interface {p3}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object p3

    goto :goto_2

    :cond_3
    move-object p3, v9

    :goto_2
    const/4 p4, 0x0

    if-eqz p3, :cond_7

    invoke-virtual {p0}, Lyi/i;->G()Lzi/a;

    move-result-object v0

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v1

    iget-object v1, v1, Lhb/i0;->H:Lcb/h;

    if-eqz v1, :cond_4

    iget-object v1, v1, Lcb/h;->t:Lcb/i;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcb/i;->d()I

    move-result v1

    goto :goto_3

    :cond_4
    move v1, p4

    :goto_3
    iput v1, v0, Lzi/a;->k:I

    invoke-virtual {p0}, Lyi/i;->G()Lzi/a;

    move-result-object v0

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v1

    iget-object v1, v1, Lhb/i0;->H:Lcb/h;

    if-eqz v1, :cond_5

    iget-object v1, v1, Lcb/h;->t:Lcb/i;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcb/i;->c()I

    move-result v1

    goto :goto_4

    :cond_5
    move v1, p4

    :goto_4
    iput v1, v0, Lzi/a;->l:I

    invoke-virtual {p0}, Lyi/i;->G()Lzi/a;

    move-result-object v0

    invoke-virtual {v0, p3}, Lzi/a;->a(Landroid/view/View;)V

    const v0, 0x7f0a0064

    invoke-virtual {p3, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v0

    iget-object v0, v0, Lhb/i0;->H:Lcb/h;

    if-eqz v0, :cond_6

    iget-object v0, v0, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    goto :goto_5

    :cond_6
    move-object v0, v9

    :goto_5
    sget-object v1, Lcom/honeyspace/ui/common/model/FolderType$FullType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$FullType;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    check-cast p3, Leb/u1;

    invoke-virtual {p3}, Leb/u1;->getFrView()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object p3

    if-eqz p3, :cond_7

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object p3

    if-eqz p3, :cond_7

    const/16 v0, 0x9

    invoke-virtual {p3, v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->setState(I)V

    :cond_7
    iget-object p3, p0, Leb/o0;->n:Lbb/g;

    if-eqz p3, :cond_b

    invoke-virtual {p2}, Leb/w2;->h()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v5

    if-eqz v5, :cond_b

    invoke-virtual {p0, p3}, Lyi/i;->o(Lbb/g;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v1

    iput-object v0, v1, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    invoke-virtual {p0, v5, p1, p4}, Leb/o0;->z(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;IZ)V

    iget-object v4, p3, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    const-string p1, "icon.folderIconView"

    invoke-static {v4, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p2, Leb/w2;->h:Leb/u1;

    if-eqz p1, :cond_8

    invoke-interface {p1}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object p1

    goto :goto_6

    :cond_8
    move-object p1, v9

    :goto_6
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p2

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p3

    iget-object p3, p3, Lhb/i0;->H:Lcb/h;

    if-eqz p3, :cond_9

    iget-object v9, p3, Lcb/h;->i:Lcom/honeyspace/ui/common/model/FolderType;

    :cond_9
    sget-object p3, Lcom/honeyspace/ui/common/model/FolderType$PopupType;->INSTANCE:Lcom/honeyspace/ui/common/model/FolderType$PopupType;

    invoke-static {v9, p3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_a

    new-instance p3, Leb/h3;

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p4

    iget-object p4, p4, Leb/w2;->h:Leb/u1;

    invoke-static {p4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {p4}, Leb/s1;->getContainer()Landroid/view/View;

    move-result-object p4

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v0

    new-instance v1, Lyi/l;

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v3

    iget-boolean v3, v3, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->f1:Z

    invoke-direct {v1, v2, p1, v3}, Lyi/l;-><init>(Landroid/content/Context;Landroid/view/View;Z)V

    invoke-direct {p3, p4, v4, v0, v1}, Leb/h3;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/iconview/IconView;Lhb/i0;Lqh/a;)V

    goto :goto_7

    :cond_a
    new-instance p3, Lyi/j;

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    const-string p4, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    invoke-static {p1, p4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object p1

    const-string p4, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p1, p4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, p1

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object v3

    move-object v0, p3

    invoke-direct/range {v0 .. v5}, Lyi/j;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;Lcom/honeyspace/ui/common/iconview/FolderIconView;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;)V

    :goto_7
    iput-object p3, p2, Leb/w2;->i:Leb/i1;

    :cond_b
    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p1

    sget-object p2, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->INSTANCE:Lcom/honeyspace/common/utils/KeyguardManagerHelper;

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p2, p3}, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->isKeyguardState(Landroid/content/Context;)Z

    move-result p2

    iput-boolean p2, p1, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->d1:Z

    invoke-virtual {p0}, Lyi/i;->H()Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    move-result-object p0

    invoke-static {p0}, Lhb/i0;->w0(Lhb/i0;)V

    return-void

    :cond_c
    const-string p0, "openFolderFactory"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v9

    :cond_d
    :goto_8
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "openFolder skip itemId="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
