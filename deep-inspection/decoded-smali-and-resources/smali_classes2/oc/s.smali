.class public final Loc/s;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# instance fields
.field public A:Z

.field public final B:Loc/k;

.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final i:Lcom/honeyspace/sdk/BackgroundUtils;

.field public final j:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final k:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public final l:Ljava/lang/String;

.field public final m:Landroidx/lifecycle/ViewModelLazy;

.field public n:Lcom/honeyspace/sdk/Honey;

.field public o:I

.field public p:[I

.field public q:[I

.field public r:I

.field public s:Z

.field public t:Z

.field public u:Llc/a;

.field public final v:Z

.field public w:Loc/f;

.field public x:Loc/e;

.field public y:Landroid/view/View;

.field public z:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 9
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Loc/s;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Loc/s;->h:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p4, p0, Loc/s;->i:Lcom/honeyspace/sdk/BackgroundUtils;

    iput-object p5, p0, Loc/s;->j:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object p6, p0, Loc/s;->k:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    const-string p1, "OverlayAppsPot"

    iput-object p1, p0, Loc/s;->l:Ljava/lang/String;

    new-instance v5, Loc/r;

    invoke-direct {v5, p0}, Loc/r;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v4, Lr9/l;

    const/16 p1, 0xe

    invoke-direct {v4, p0, p1}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p1, Landroidx/lifecycle/ViewModelLazy;

    const-class p2, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    invoke-static {p2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v3

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v2, p1

    invoke-direct/range {v2 .. v8}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p1, p0, Loc/s;->m:Landroidx/lifecycle/ViewModelLazy;

    const/4 p1, -0x1

    iput p1, p0, Loc/s;->o:I

    new-array p1, v1, [I

    fill-array-data p1, :array_0

    iput-object p1, p0, Loc/s;->p:[I

    new-array p1, v1, [I

    fill-array-data p1, :array_1

    iput-object p1, p0, Loc/s;->q:[I

    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result p1

    iput-boolean p1, p0, Loc/s;->v:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Loc/s;->z:Z

    iput-boolean p1, p0, Loc/s;->A:Z

    new-instance p1, Loc/k;

    invoke-direct {p1, p0}, Loc/k;-><init>(Loc/s;)V

    iput-object p1, p0, Loc/s;->B:Loc/k;

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x0
    .end array-data
.end method

.method public static final a(Loc/s;)V
    .locals 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "closeWindow"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, p0, Loc/s;->r:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Loc/s;->s:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Loc/s;->d()Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v1, 0x0

    :try_start_0
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    const-string v4, "content://com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    const-string v5, "openPanel"

    invoke-virtual {v3, v4, v5, v1, v1}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    const/4 v4, 0x2

    invoke-static {v0, v3, v2, v4, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo$default(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    :cond_0
    :goto_0
    iput-boolean v2, p0, Loc/s;->s:Z

    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object p0, p0, Loc/s;->e:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual {v0, v1, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyCloseOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    return-void
.end method

.method public static final b(Loc/s;Landroid/view/View;F)V
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    const/high16 p1, 0x437f0000    # 255.0f

    mul-float/2addr p2, p1

    float-to-int p1, p2

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_1
    return-void
.end method


# virtual methods
.method public final c()V
    .locals 9

    iget-boolean v0, p0, Loc/s;->t:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Loc/s;->t:Z

    iput-boolean v0, p0, Loc/s;->s:Z

    iget-object v0, p0, Loc/s;->n:Lcom/honeyspace/sdk/Honey;

    if-eqz v0, :cond_1

    new-instance v8, Lcom/honeyspace/sdk/HoneyData;

    iget v2, p0, Loc/s;->o:I

    const-string v1, "cancelToLoad"

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    move-object v1, v8

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    invoke-interface {v0, v8}, Lcom/honeyspace/sdk/Honey;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    :cond_1
    iget-object p0, p0, Loc/s;->x:Loc/e;

    if-eqz p0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Loc/e;->a(Z)V

    return-void

    :cond_2
    const-string p0, "overlayAppsAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final createView()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d00fe

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    sget v5, Llc/a;->n:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v5

    invoke-static {v5, v1, v2}, Landroidx/databinding/ViewDataBinding;->bind(Ljava/lang/Object;Landroid/view/View;I)Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    check-cast v2, Llc/a;

    invoke-virtual/range {p0 .. p0}, Loc/s;->d()Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    move-result-object v5

    new-instance v6, Landroidx/recyclerview/widget/t;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    sget-object v8, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_0

    const/4 v8, 0x2

    goto :goto_0

    :cond_0
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v8

    if-eqz v8, :cond_1

    const/4 v8, 0x3

    goto :goto_0

    :cond_1
    move v8, v10

    :goto_0
    iget-object v9, v0, Loc/s;->j:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v11, v0, Loc/s;->k:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    invoke-direct {v6, v7, v8, v9, v11}, Landroidx/recyclerview/widget/t;-><init>(Landroid/content/Context;ILcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    iget-object v7, v5, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->r:Landroidx/recyclerview/widget/t;

    invoke-static {v7, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    iput-object v6, v5, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->r:Landroidx/recyclerview/widget/t;

    :cond_2
    invoke-virtual {v2, v5}, Llc/a;->c(Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;)V

    iput-object v2, v0, Loc/s;->u:Llc/a;

    invoke-virtual {v2, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {v2}, Landroidx/databinding/ViewDataBinding;->executePendingBindings()V

    iget-object v5, v0, Loc/s;->u:Llc/a;

    const-string v6, "overlayAppsBinding"

    if-eqz v5, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Loc/l;

    iget-object v5, v5, Llc/a;->k:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;

    invoke-direct {v14, v0, v5, v3}, Loc/l;-><init>(Loc/s;Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v5, v0}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    iget-object v5, v0, Loc/s;->u:Llc/a;

    if-eqz v5, :cond_6

    iget-object v5, v5, Llc/a;->l:Llc/c;

    iget-object v7, v5, Llc/c;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v7}, Landroid/view/View;->bringToFront()V

    iget-object v7, v5, Llc/c;->j:Landroid/widget/RelativeLayout;

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    invoke-virtual/range {p0 .. p0}, Loc/s;->d()Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    move-result-object v8

    iget-object v8, v8, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->r:Landroidx/recyclerview/widget/t;

    if-eqz v8, :cond_3

    iget-object v8, v8, Landroidx/recyclerview/widget/t;->g:Ljava/lang/Object;

    check-cast v8, Lmc/b;

    if-eqz v8, :cond_3

    check-cast v8, Lmc/a;

    iget v8, v8, Lmc/a;->f:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    goto :goto_1

    :cond_3
    move-object v8, v3

    :goto_1
    invoke-static {v8}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    iput v8, v7, Landroid/view/ViewGroup$LayoutParams;->height:I

    new-instance v7, Lcom/honeyspace/ui/common/util/SearchInputFilter;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Lcom/honeyspace/ui/common/util/SearchInputFilter;-><init>(Landroid/content/Context;)V

    new-instance v8, Loc/h;

    invoke-direct {v8}, Loc/h;-><init>()V

    iget-object v5, v5, Llc/c;->e:Landroid/widget/EditText;

    invoke-virtual {v5, v8}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    new-array v8, v10, [Landroid/text/InputFilter;

    aput-object v7, v8, v4

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    const-string v4, "disableImage=true;disableSticker=true;disableGifKeyboard=true;disableVoiceInput=true;disableSetting=true"

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setPrivateImeOptions(Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Loc/s;->d()Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v5, Loc/p;

    invoke-direct {v5, v0, v3}, Loc/p;-><init>(Loc/s;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Loc/s;->d()Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->p:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v5, Loc/q;

    invoke-direct {v5, v0, v3}, Loc/q;-><init>(Loc/s;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v4, v0, Loc/s;->e:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v5, "ShowNoSearchResult"

    invoke-static {v4, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    if-eqz v4, :cond_4

    new-instance v5, Loc/o;

    invoke-direct {v5, v0, v3}, Loc/o;-><init>(Loc/s;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_4
    iget-object v4, v0, Loc/s;->u:Llc/a;

    if-eqz v4, :cond_5

    const-string v3, "overlayAppsBinding.noResultTextView"

    iget-object v4, v4, Llc/a;->j:Landroid/widget/TextView;

    invoke-static {v4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroidx/picker/features/composable/widget/b;

    const/16 v5, 0x8

    invoke-direct {v3, v5, v4}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v4, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v3, v2, Llc/a;->k:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    iget-object v2, v2, Llc/a;->h:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainer;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainer;->setChild(Landroid/view/View;)V

    new-instance v3, Lhc/c;

    const/16 v4, 0x9

    invoke-direct {v3, v4, v0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainer;->setClose(Lum/a;)V

    const-string v0, "it"

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1

    :cond_5
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final d()Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;
    .locals 0

    iget-object p0, p0, Loc/s;->m:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    return-object p0
.end method

.method public final e()Z
    .locals 1

    iget-object p0, p0, Loc/s;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_2

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getREDUCE_TRANSPARENCY_ENABLED()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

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

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0

    :cond_2
    const-string p0, "globalSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Loc/s;->l:Ljava/lang/String;

    return-object p0
.end method

.method public final onDestroy()V
    .locals 1

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    iget-object p0, p0, Loc/s;->x:Loc/e;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iput-object v0, p0, Loc/e;->e:Loc/k;

    return-void

    :cond_0
    const-string p0, "overlayAppsAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 1

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_0

    invoke-virtual {p0}, Loc/s;->c()V

    return p2

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public final onViewCreated()V
    .locals 13

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onViewCreated()V

    const-string v0, "onViewCreated"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    const-string v3, "null cannot be cast to non-null type android.content.Intent"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/Intent;

    const-string v3, "buttonPos"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type kotlin.IntArray"

    if-eqz v4, :cond_1

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v3

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p0, Loc/s;->p:[I

    :cond_1
    const-string v3, "buttonSize"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v3

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, p0, Loc/s;->q:[I

    :cond_2
    const-string v3, "tapToSplit"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    const-string v3, "mode"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Loc/s;->r:I

    const/4 v0, 0x1

    iget-boolean v2, p0, Loc/s;->v:Z

    const-string v3, "overlayAppsBinding"

    if-eqz v2, :cond_4

    new-instance v2, Loc/u;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Loc/s;->u:Llc/a;

    if-eqz v5, :cond_3

    invoke-virtual {p0}, Loc/s;->e()Z

    move-result v6

    invoke-direct {v2, v4, v5, v6}, Loc/u;-><init>(Landroid/content/Context;Llc/a;Z)V

    goto :goto_2

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    new-instance v2, Loc/g;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, p0, Loc/s;->i:Lcom/honeyspace/sdk/BackgroundUtils;

    iget-object v10, p0, Loc/s;->u:Llc/a;

    if-eqz v10, :cond_9

    iget v4, p0, Loc/s;->r:I

    if-ne v4, v0, :cond_5

    const/16 v4, 0x8b2

    goto :goto_1

    :cond_5
    const/16 v4, 0x7f6

    :goto_1
    move v11, v4

    invoke-virtual {p0}, Loc/s;->e()Z

    move-result v12

    move-object v7, v2

    invoke-direct/range {v7 .. v12}, Loc/g;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/BackgroundUtils;Llc/a;IZ)V

    :goto_2
    iput-object v2, p0, Loc/s;->w:Loc/f;

    new-instance v2, Loc/e;

    iget-object v4, p0, Loc/s;->u:Llc/a;

    if-eqz v4, :cond_8

    iget-object v5, v4, Llc/a;->k:Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;

    const-string v3, "overlayAppsBinding.overlayAppsList"

    invoke-static {v5, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, p0, Loc/s;->p:[I

    iget-object v7, p0, Loc/s;->q:[I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    iget-object v9, p0, Loc/s;->B:Loc/k;

    iget-object v10, p0, Loc/s;->w:Loc/f;

    if-eqz v10, :cond_7

    move-object v4, v2

    invoke-direct/range {v4 .. v10}, Loc/e;-><init>(Lcom/honeyspace/ui/honeypots/overlayapps/presentation/OverlayAppsContainerView;[I[ILkotlinx/coroutines/CoroutineScope;Loc/k;Loc/f;)V

    iput-object v2, p0, Loc/s;->x:Loc/e;

    sget-object v2, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getAppExecuteNotifyFlow()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    new-instance v3, Loc/m;

    invoke-direct {v3, p0, v1}, Loc/m;-><init>(Loc/s;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Loc/s;->d()Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/overlayapps/viewmodel/OverlayAppsViewModel;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v3, Loc/n;

    invoke-direct {v3, p0, v1}, Loc/n;-><init>(Loc/s;Lkotlin/coroutines/Continuation;)V

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Loc/s;->x:Loc/e;

    if-eqz p0, :cond_6

    invoke-virtual {p0, v0}, Loc/e;->a(Z)V

    return-void

    :cond_6
    const-string p0, "overlayAppsAnimator"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    const-string p0, "overlayAppsBlur"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_9
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final updateData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 1

    const-string v0, "honeyData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v0, "hideByToggle"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Loc/s;->c()V

    :cond_1
    return-void
.end method
