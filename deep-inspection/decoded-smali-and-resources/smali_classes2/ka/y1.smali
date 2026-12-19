.class public final Lka/y1;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/ItemSearchable;
.implements Lma/d;
.implements Lcom/honeyspace/sdk/KeyEventActionReceiver;
.implements Lcom/honeyspace/ui/common/Scrollable;
.implements Lcom/honeyspace/sdk/AppTransitionListener;
.implements Lcom/honeyspace/sdk/VerticalSwipeable;
.implements Lcom/honeyspace/sdk/SupportAppscreenGrid;


# instance fields
.field public A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

.field public B:Z

.field public C:Z

.field public broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public final h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public honeyActionController:Lcom/honeyspace/sdk/HoneyActionController;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final j:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final l:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

.field public final m:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final n:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final o:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final p:Lja/d;

.field public final q:Lcom/honeyspace/sdk/NavigationModeSource;

.field public final r:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public final s:Ljava/lang/String;

.field public final t:Landroidx/lifecycle/ViewModelLazy;

.field public final u:Landroidx/lifecycle/ViewModelLazy;

.field public v:Lga/c;

.field public w:Lga/g;

.field public x:Z

.field public y:Lcom/honeyspace/ui/common/tips/TipPopup;

.field public z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/ui/common/util/VibratorUtil;Lja/d;Lcom/honeyspace/sdk/NavigationModeSource;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workProfileStringCache"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceInfo"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "combinedDexInfo"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibratorUtil"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "monetizePluginListener"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "navigationModeSource"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object p2, p0, Lka/y1;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lka/y1;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p4, p0, Lka/y1;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p5, p0, Lka/y1;->j:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object p6, p0, Lka/y1;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p7, p0, Lka/y1;->l:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    iput-object p8, p0, Lka/y1;->m:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p9, p0, Lka/y1;->n:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object p10, p0, Lka/y1;->o:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object p11, p0, Lka/y1;->p:Lja/d;

    iput-object p12, p0, Lka/y1;->q:Lcom/honeyspace/sdk/NavigationModeSource;

    iput-object p13, p0, Lka/y1;->r:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    const-string p1, "ApplistPot"

    iput-object p1, p0, Lka/y1;->s:Ljava/lang/String;

    new-instance p5, Lka/s1;

    invoke-direct {p5, p0}, Lka/s1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance p4, Lr9/l;

    invoke-direct {p4, p0, v1}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p1, Landroidx/lifecycle/ViewModelLazy;

    const-class p2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-static {p2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p3

    const/4 p10, 0x0

    const/16 p11, 0x8

    const/4 p12, 0x0

    const/4 p6, 0x0

    const/16 p7, 0x8

    const/4 p8, 0x0

    move-object p2, p1

    invoke-direct/range {p2 .. p8}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lka/y1;->t:Landroidx/lifecycle/ViewModelLazy;

    new-instance p9, Lka/q1;

    invoke-direct {p9, p0}, Lka/q1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    new-instance p8, Lka/r1;

    const/4 p1, 0x0

    invoke-direct {p8, p0, p1}, Lka/r1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V

    new-instance p1, Landroidx/lifecycle/ViewModelLazy;

    const-class p2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    invoke-static {p2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p7

    move-object p6, p1

    invoke-direct/range {p6 .. p12}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lka/y1;->u:Landroidx/lifecycle/ViewModelLazy;

    const-string p1, ""

    iput-object p1, p0, Lka/y1;->z:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lka/y1;->C:Z

    return-void
.end method

.method public static final a(Lka/y1;)V
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lga/g;->i:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x7f0d0021

    const/4 v4, 0x0

    invoke-static {v0, v3, v4, v2, v1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lga/g;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget-object v2, p0, Lka/y1;->v:Lga/c;

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v3

    iget-object v2, v2, Lga/c;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    invoke-virtual {v2, v3, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v1

    invoke-virtual {v0, v1}, Lga/g;->c(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    iput-object v0, p0, Lka/y1;->w:Lga/g;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v1

    iget-object v0, v0, Lga/g;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/AppsMonetizeContainer;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "viewModel"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lka/y1;->p:Lja/d;

    const-string v2, "monetizePlugin"

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/AppsMonetizeContainer;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object p0, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/AppsMonetizeContainer;->h:Lja/d;

    return-void

    :cond_0
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public static final b(Lka/y1;Z)V
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lka/j0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lka/j0;-><init>(Lka/y1;ZLkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic c(Lka/y1;)V
    .locals 0

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    return-void
.end method

.method public static final d(Lka/y1;)V
    .locals 11

    iget-object p0, p0, Lka/y1;->v:Lga/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    iget-object p0, p0, Lga/c;->j:Lga/e;

    iget-object p0, p0, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    const-string v1, "applistContainerBinding.\u2026Button.workspaceTabLayout"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_6

    invoke-virtual {p0, v3}, Lcom/google/android/material/tabs/TabLayout;->l(I)Lz6/g;

    move-result-object v5

    if-eqz v5, :cond_5

    iget-object v6, v5, Lz6/g;->a:Ljava/lang/Object;

    const-string v7, "Monetize"

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, v5, Lz6/g;->g:Lcom/google/android/material/tabs/TabLayout;

    if-ne v6, p0, :cond_4

    iget v5, v5, Lz6/g;->e:I

    iget-object v6, p0, Lcom/google/android/material/tabs/TabLayout;->k:Lz6/g;

    if-eqz v6, :cond_0

    iget v6, v6, Lz6/g;->e:I

    goto :goto_1

    :cond_0
    move v6, v2

    :goto_1
    invoke-virtual {p0, v5}, Lcom/google/android/material/tabs/TabLayout;->p(I)V

    iget-object v7, p0, Lcom/google/android/material/tabs/TabLayout;->j:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lz6/g;

    if-eqz v8, :cond_1

    iput-object v0, v8, Lz6/g;->g:Lcom/google/android/material/tabs/TabLayout;

    iput-object v0, v8, Lz6/g;->h:Lz6/i;

    iput-object v0, v8, Lz6/g;->a:Ljava/lang/Object;

    iput-object v0, v8, Lz6/g;->b:Landroid/graphics/drawable/Drawable;

    const/4 v9, -0x1

    iput v9, v8, Lz6/g;->i:I

    iput-object v0, v8, Lz6/g;->c:Ljava/lang/CharSequence;

    iput-object v0, v8, Lz6/g;->d:Ljava/lang/CharSequence;

    iput v9, v8, Lz6/g;->e:I

    iput-object v0, v8, Lz6/g;->f:Landroid/view/View;

    iput-object v0, v8, Lz6/g;->j:Ljava/lang/CharSequence;

    sget-object v9, Lcom/google/android/material/tabs/TabLayout;->r0:Lx0/e;

    invoke-virtual {v9, v8}, Lx0/e;->b(Ljava/lang/Object;)Z

    :cond_1
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    move v9, v5

    :goto_2
    if-ge v9, v8, :cond_2

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lz6/g;

    iput v9, v10, Lz6/g;->e:I

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_2
    if-ne v6, v5, :cond_5

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    move-object v5, v0

    goto :goto_3

    :cond_3
    add-int/lit8 v5, v5, -0x1

    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lz6/g;

    :goto_3
    invoke-virtual {p0, v5, v4}, Lcom/google/android/material/tabs/TabLayout;->q(Lz6/g;Z)V

    goto :goto_4

    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Tab does not belong to this TabLayout."

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I

    move-result v0

    if-gt v0, v4, :cond_7

    invoke-virtual {p0}, Lcom/google/android/material/tabs/TabLayout;->o()V

    :cond_7
    return-void

    :cond_8
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public static final e(Lka/y1;Ljava/lang/String;)V
    .locals 5

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "x"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    if-ne v2, v1, :cond_0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    if-eq v2, p1, :cond_2

    :cond_0
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lka/y1;->v:Lga/c;

    if-eqz v2, :cond_3

    iget-object v2, v2, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v2

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "startChangeGrid"

    invoke-static {v3, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v0, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C0:Z

    new-instance v0, Lka/u1;

    invoke-direct {v0, p0, v1, p1, v2}, Lka/u1;-><init>(Lka/y1;III)V

    const-wide/16 v1, 0x12c

    invoke-virtual {p0, v1, v2, v0}, Lka/y1;->p(JLum/a;)V

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static final f(Lka/y1;ZZ)V
    .locals 7

    iget-object v0, p0, Lka/y1;->v:Lga/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-eqz p2, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    iget-object v5, v0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v0, Lga/c;->i:Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;

    iget-object v4, v4, Lcom/honeyspace/ui/common/databinding/PageIndicatorBinding;->pageIndicator:Lcom/honeyspace/ui/common/pageindicator/PageIndicatorView;

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v5

    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->R0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    sget-object v6, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v2

    goto :goto_2

    :cond_2
    :goto_1
    move v5, v3

    :goto_2
    invoke-virtual {v4, v5}, Landroid/view/View;->setVisibility(I)V

    if-eqz p2, :cond_3

    goto :goto_3

    :cond_3
    if-eqz p1, :cond_4

    iget-object p1, p0, Lka/y1;->l:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getSupportKnox()Z

    move-result p1

    if-eqz p1, :cond_4

    move p1, v2

    goto :goto_4

    :cond_4
    :goto_3
    move p1, v3

    :goto_4
    iget-object v0, v0, Lga/c;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lka/y1;->w:Lga/g;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    :cond_5
    if-nez v1, :cond_6

    goto :goto_6

    :cond_6
    if-eqz p2, :cond_7

    goto :goto_5

    :cond_7
    move v2, v3

    :goto_5
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_6
    return-void

    :cond_8
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public static i()Lha/o;
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object v0, Lha/o;->h:Lha/o;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object v0, Lha/o;->i:Lha/o;

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFlipModel()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lha/o;->j:Lha/o;

    goto :goto_0

    :cond_2
    sget-object v0, Lha/o;->e:Lha/o;

    :goto_0
    return-object v0
.end method


# virtual methods
.method public final announceForShow()V
    .locals 2

    iget-object p0, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->announcePageInfo(ZZ)V

    return-void

    :cond_0
    const-string p0, "applistFastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final cancelScroll()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->cancelScroll(Lcom/honeyspace/ui/common/Scrollable;)V

    return-void
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 9

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$AddWidgetFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$AddWidgetFolder;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$FolderSelect;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$FolderSelect;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_0
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    const/4 v4, 0x0

    if-eqz v1, :cond_1

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_1
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v1, :cond_5

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-static {v1, v4}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v0, Lcom/honeyspace/ui/common/util/InterpolatorUtil;->Companion:Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/InterpolatorUtil$Companion;->getDEACCEL_2_INTERPOLATOR()Landroid/view/animation/DecelerateInterpolator;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/animation/DecelerateInterpolator;->getInterpolation(F)F

    move-result v0

    sub-float/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_2
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v1, v0, Lcom/honeyspace/sdk/AppScreen$AddWidgetFolder;

    if-nez v1, :cond_4

    instance-of v0, v0, Lcom/honeyspace/sdk/AppScreen$FolderSelect;

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    int-to-float v0, v2

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_4
    :goto_1
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_5
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J1:Landroidx/lifecycle/MutableLiveData;

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U:Landroidx/lifecycle/MutableLiveData;

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->S:Landroidx/lifecycle/MutableLiveData;

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->O:Landroidx/lifecycle/MutableLiveData;

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->t1:Landroidx/lifecycle/MutableLiveData;

    mul-float v4, p2, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/q;

    if-eqz v1, :cond_6

    iget-object v1, v1, Lha/q;->p:Lha/n;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Lha/n;->u()F

    move-result v4

    sub-float v4, v5, v4

    mul-float/2addr v4, p2

    sub-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Q:F

    invoke-virtual {v1}, Lha/n;->v()F

    move-result v5

    sub-float v5, v4, v5

    mul-float/2addr v5, p2

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->R:F

    iget-object v5, v1, Lha/n;->B:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    sub-float v5, v4, v5

    mul-float/2addr v5, p2

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x1:Landroidx/lifecycle/MutableLiveData;

    iget v5, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->z1:I

    int-to-float v6, v5

    invoke-virtual {v1}, Lha/n;->o()I

    move-result v7

    sub-int/2addr v5, v7

    int-to-float v5, v5

    mul-float/2addr v5, p2

    sub-float/2addr v6, v5

    float-to-int v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A1:Landroidx/lifecycle/MutableLiveData;

    iget v5, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C1:I

    int-to-float v6, v5

    invoke-virtual {v1}, Lha/n;->o()I

    move-result v1

    sub-int/2addr v5, v1

    int-to-float v1, v5

    mul-float/2addr v1, p2

    sub-float/2addr v6, v1

    float-to-int v1, v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_6
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/q;

    if-eqz v1, :cond_7

    iget-object v1, v1, Lha/q;->p:Lha/n;

    if-eqz v1, :cond_7

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    iget v5, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F1:I

    int-to-float v6, v5

    add-int/lit8 v5, v5, 0x0

    int-to-float v5, v5

    mul-float/2addr v5, p2

    sub-float/2addr v6, v5

    float-to-int v5, v6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G1:Landroidx/lifecycle/MutableLiveData;

    iget v5, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I1:I

    int-to-float v6, v5

    invoke-virtual {v1}, Lha/n;->p()I

    move-result v1

    sub-int/2addr v5, v1

    int-to-float v1, v5

    mul-float/2addr v1, p2

    sub-float/2addr v6, v1

    float-to-int v1, v6

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_7
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/q;

    if-eqz v1, :cond_d

    iget-object v1, v1, Lha/q;->p:Lha/n;

    if-eqz v1, :cond_d

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->a0:Landroidx/lifecycle/MutableLiveData;

    iget v5, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->c0:F

    invoke-virtual {v1}, Lha/n;->t()F

    move-result v6

    sub-float v6, v5, v6

    mul-float/2addr v6, p2

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L1:I

    int-to-float v4, v0

    iget-object v1, v1, Lha/n;->s:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p2

    sub-float/2addr v4, v0

    float-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_8
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/q;

    if-eqz v1, :cond_d

    iget-object v1, v1, Lha/q;->p:Lha/n;

    if-eqz v1, :cond_d

    iget v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N:F

    iget v5, v1, Lha/n;->m:F

    sub-float v5, v4, v5

    mul-float/2addr v5, p2

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->R:F

    iget-object v5, v1, Lha/n;->A:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    move-result v5

    sub-float v5, v4, v5

    mul-float/2addr v5, p2

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L1:I

    int-to-float v4, v0

    invoke-virtual {v1}, Lha/n;->F()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p2

    sub-float/2addr v4, v0

    float-to-int v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_3

    :cond_9
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J0(F)V

    goto :goto_3

    :cond_a
    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-static {v1, v4}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result v1

    if-nez v1, :cond_b

    iget v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Q:F

    int-to-float v3, v2

    sub-float/2addr v3, p2

    mul-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_b
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_c
    :goto_2
    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J0(F)V

    :cond_d
    :goto_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1, p1, p2}, Lcom/honeyspace/sdk/Honey;->changeState(Lcom/honeyspace/sdk/HoneyState;F)V

    goto :goto_4

    :cond_e
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isAccessibilityEnabled()Z

    move-result p2

    if-eqz p2, :cond_14

    iget-object p0, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz p0, :cond_13

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "updateAccessibility, state="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p2, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f

    move p2, v2

    goto :goto_5

    :cond_f
    instance-of p2, p1, Lcom/honeyspace/sdk/FolderMode;

    :goto_5
    const/4 v0, 0x2

    if-eqz p2, :cond_11

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p1

    if-eqz p1, :cond_10

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updatePageAccessibility(I)V

    :cond_10
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p0

    if-eqz p0, :cond_14

    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    goto :goto_6

    :cond_11
    sget-object p2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p1

    if-eqz p1, :cond_12

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updatePageAccessibility(I)V

    :cond_12
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p0

    if-eqz p0, :cond_14

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->updateItemAccessibility(I)V

    goto :goto_6

    :cond_13
    const-string p0, "applistFastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_14
    :goto_6
    return-void
.end method

.method public final clearHoneys()V
    .locals 2

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->cancelDragAndDrop()V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    goto :goto_0

    :cond_0
    const-string p0, "applistFastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    return-void
.end method

.method public final createView()Landroid/view/View;
    .locals 26

    move-object/from16 v11, p0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createView itemId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " screen:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v0

    const/4 v12, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v1

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j1:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lka/c1;

    invoke-direct {v1, v11, v12}, Lka/c1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :goto_0
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lga/c;->n:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v1

    const v2, 0x7f0d001b

    const/4 v13, 0x0

    invoke-static {v0, v2, v12, v13, v1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lga/c;

    const-string v0, "inflate(layoutInflater)"

    invoke-static {v14, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v14, v11, Lka/y1;->v:Lga/c;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Ljava/lang/StringBuffer;

    const-string v2, "initGrid"

    invoke-direct {v1, v2}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    sget-object v8, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v2

    const/4 v15, 0x1

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_5

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iget-boolean v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    invoke-interface {v2, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isCoverState(Z)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-boolean v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    invoke-virtual {v2, v4}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v2, v13

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v15

    :goto_2
    if-eqz v2, :cond_5

    const-string v2, " cover"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_3

    :cond_3
    const/4 v2, 0x4

    :goto_3
    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_4

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    goto :goto_4

    :cond_4
    const/4 v2, 0x5

    :goto_4
    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    goto :goto_5

    :cond_5
    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    :goto_5
    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e:Landroid/content/Context;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    iget v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iget v5, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " x "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    new-instance v1, Lma/l0;

    invoke-direct {v1, v0, v12}, Lma/l0;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v10, v11, Lka/y1;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistSortType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v9, "<set-?>"

    invoke-static {v1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l1:Ljava/lang/String;

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistSortType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->ALPHABETIC_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    sget-object v2, Lha/r;->j:Lha/r;

    if-eqz v1, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_6

    :cond_7
    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$CleanUp;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$CleanUp;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_6

    :cond_8
    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v1

    if-eqz v1, :cond_a

    iget-object v1, v11, Lka/y1;->m:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object v2, Lha/r;->k:Lha/r;

    goto :goto_6

    :cond_9
    invoke-interface {v10}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistSortType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->CUSTOM_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    sget-object v2, Lha/r;->e:Lha/r;

    goto :goto_6

    :cond_a
    sget-object v2, Lha/r;->i:Lha/r;

    :cond_b
    :goto_6
    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x:Lha/r;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v2, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz v2, :cond_39

    invoke-static {v2, v13, v15, v12}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isMainState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v2

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->e:[Ljava/lang/Integer;

    if-eqz v2, :cond_c

    aget-object v1, v1, v13

    goto :goto_7

    :cond_c
    aget-object v1, v1, v15

    :goto_7
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y:I

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-boolean v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->h:Z

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-boolean v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->i:Z

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->j:Ljava/lang/String;

    invoke-static {v1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V0:Ljava/lang/String;

    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    if-eqz v1, :cond_d

    iget-object v1, v11, Lka/y1;->l:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getSupportKnox()Z

    move-result v1

    if-eqz v1, :cond_d

    move v1, v15

    goto :goto_8

    :cond_d
    move v1, v13

    :goto_8
    if-ne v1, v15, :cond_e

    move v1, v13

    goto :goto_9

    :cond_e
    const/16 v1, 0x8

    :goto_9
    iget-object v2, v14, Lga/c;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    if-nez v1, :cond_11

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    check-cast v1, Lfa/q;

    iget-object v1, v1, Lfa/q;->v:Lkotlinx/coroutines/flow/Flow;

    new-instance v2, Lma/o0;

    invoke-direct {v2, v0, v12}, Lma/o0;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v8}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m:Lcom/honeyspace/sdk/HoneySharedData;

    if-eqz v1, :cond_f

    const-string v1, "AddLockedAppFromFolder"

    invoke-static {v2, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    if-eqz v1, :cond_f

    new-instance v3, Lma/k0;

    invoke-direct {v3, v0, v12}, Lma/k0;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_f
    const-string v1, "UpdateOMCItems"

    invoke-static {v2, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    if-eqz v1, :cond_10

    new-instance v3, Lma/n0;

    invoke-direct {v3, v0, v12}, Lma/n0;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_10

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_10
    invoke-virtual {v8}, Lcom/honeyspace/common/Rune$Companion;->getAPPS_SUPPORT_DISCOVER_TAB()Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v1, "MonetizePluginConnected"

    invoke-static {v2, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v1

    if-eqz v1, :cond_11

    new-instance v2, Lma/m0;

    invoke-direct {v2, v0, v12}, Lma/m0;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    if-eqz v1, :cond_11

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_11
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    iput v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->z:I

    invoke-static {}, Lka/y1;->i()Lha/o;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "deviceType: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Lha/q;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v17

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v18

    iget-object v3, v11, Lka/y1;->j:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v4, v11, Lka/y1;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    new-instance v5, Landroid/graphics/Point;

    iget v6, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iget v8, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    invoke-direct {v5, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    iget-object v8, v14, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v23

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V()Z

    move-result v24

    iget-object v6, v11, Lka/y1;->r:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    move-object/from16 v16, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v1

    move-object/from16 v21, v4

    move-object/from16 v22, v5

    move-object/from16 v25, v6

    invoke-direct/range {v16 .. v25}, Lha/q;-><init>(Landroid/content/Context;ZLcom/honeyspace/common/utils/CoverSyncHelper;Lha/o;Lcom/honeyspace/sdk/source/DeviceStatusSource;Landroid/graphics/Point;IZLcom/honeyspace/ui/common/util/TaskbarUtil;)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0(Lha/q;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v4, :cond_12

    invoke-virtual {v4}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    goto :goto_a

    :cond_12
    move-object v4, v12

    :goto_a
    iget-object v6, v11, Lka/y1;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentApplicationDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v7

    move-object/from16 v17, v10

    invoke-static {v6, v13, v15, v12}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v10

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v13, :cond_13

    iget-object v15, v13, Lha/q;->p:Lha/n;

    goto :goto_b

    :cond_13
    move-object v15, v12

    :goto_b
    if-eqz v13, :cond_14

    iget-object v13, v13, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_c

    :cond_14
    move-object v13, v12

    :goto_c
    new-instance v12, Ljava/lang/StringBuilder;

    move-object/from16 v21, v6

    const-string v6, "windowBounds: "

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", deviceType: "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", currentDisplay: "

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", currentApplicationDisplay: "

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isCoverState(): "

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", layoutStyleInfo: "

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", iconStyleInfo: "

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, v0

    move-object/from16 v12, v21

    const/16 v13, 0x8

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v1

    iput-object v11, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n1:Lma/d;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    const-string v2, "honeyState"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    const/4 v1, 0x1

    goto :goto_d

    :cond_15
    sget-object v3, Lcom/honeyspace/sdk/AppScreen$FolderSelect;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$FolderSelect;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_d
    if-eqz v1, :cond_16

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    goto :goto_e

    :cond_16
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :goto_e
    invoke-virtual {v2, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v1, v9}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "currentState "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->s:I

    iput v2, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->W1:I

    invoke-virtual {v14, v0}, Lga/c;->d(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHiltComponent()Lcom/honeyspace/common/di/HoneyComponent;

    move-result-object v0

    if-eqz v0, :cond_17

    const-class v1, Lka/z1;

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lka/z1;

    check-cast v0, Lgl/o;

    iget-object v0, v0, Lgl/o;->f:Lgl/q;

    iget-object v1, v0, Lgl/q;->Y0:Ljavax/inject/Provider;

    invoke-interface {v1}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object v1, v8, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object v0, v0, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v0, v8, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    :cond_17
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getDaggerComponent()Ljava/lang/Object;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    invoke-virtual {v14, v0}, Lga/c;->c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    invoke-virtual {v8, v11}, Lcom/honeyspace/ui/common/FastRecyclerView;->observePageMoved(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    iput-object v8, v11, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    new-instance v15, Lka/q;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-object v5, v11, Lka/y1;->honeyActionController:Lcom/honeyspace/sdk/HoneyActionController;

    if-eqz v5, :cond_38

    iget-object v6, v11, Lka/y1;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    iget-object v9, v11, Lka/y1;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v10, v11, Lka/y1;->o:Lcom/honeyspace/ui/common/util/VibratorUtil;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v16

    move-object v0, v15

    move-object/from16 v3, p0

    move-object/from16 v4, p0

    move-object v13, v8

    move-object v8, v9

    move-object v9, v10

    move-object/from16 v10, v16

    invoke-direct/range {v0 .. v10}, Lka/q;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    invoke-virtual {v13, v15}, Lcom/honeyspace/ui/common/FastRecyclerView;->setAdapter(Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lka/x1;

    const/4 v2, 0x0

    invoke-direct {v1, v11, v2}, Lka/x1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v0

    iget-object v1, v11, Lka/y1;->e:Lcom/honeyspace/sdk/HoneySharedData;

    if-nez v0, :cond_27

    const-string v0, "setSharedEventHandler()"

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v0, "StartCleanUp"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_18

    new-instance v2, Lka/k1;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/k1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_18
    invoke-interface/range {v17 .. v17}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getApplistGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->drop(Lkotlinx/coroutines/flow/Flow;I)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v2, Lka/l1;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/l1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string v0, "UpdateApplistGrid"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_19

    new-instance v2, Lka/m1;

    invoke-direct {v2, v11, v3}, Lka/m1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_19

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_19
    const-string v0, "CreateApplistFolder"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1a

    new-instance v2, Lka/t0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/t0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1a
    const-string v0, "RemoveFolder"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1b

    new-instance v2, Lka/e1;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/e1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1b
    const-string v0, "LocateApp"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1c

    new-instance v2, Lka/w0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/w0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1c

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1c
    const-string v0, "HideApps"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1d

    new-instance v2, Lka/v0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/v0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1d

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1d
    const-string v0, "AddFolderItem"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1e

    new-instance v2, Lka/p0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/p0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1e

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1e
    const-string v0, "GoToWorkspaceTab"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_1f

    new-instance v2, Lka/u0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/u0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1f
    const-string v0, "ResetEducationWorkPref"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_20

    new-instance v2, Lka/g1;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/g1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_20

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_20
    iget-object v0, v11, Lka/y1;->n:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "OpenDexDockedFolder"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_21

    new-instance v2, Lka/z0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/z0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_21

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_21
    const-string v0, "OpenQuickOption"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_22

    new-instance v2, Lka/b1;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/b1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_22
    const-string v0, "CloseQuickOption"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_23

    new-instance v2, Lka/s0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/s0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_23
    const-string v0, "AddToApps"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_24

    new-instance v2, Lka/q0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/q0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_24
    const-string v0, "AccessibilityMoveItem"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_25

    new-instance v2, Lka/o0;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/o0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_25

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_25
    const-string v0, "RemoveFromApp"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_26

    new-instance v2, Lka/f1;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/f1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_26
    invoke-interface/range {v17 .. v17}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getPageLooping()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v2, Lka/h1;

    const/4 v3, 0x0

    invoke-direct {v2, v11, v3}, Lka/h1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-interface/range {v17 .. v17}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getIconView()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v2, Lka/i1;

    invoke-direct {v2, v11, v3}, Lka/i1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-static {v0, v2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_27
    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "com.android.systemui.action.MONETIZE"

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/ui/common/util/PackageUtils;->isPluginPackageExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, v11, Lka/y1;->B:Z

    invoke-virtual/range {p0 .. p0}, Lka/y1;->k()Z

    move-result v0

    const/4 v2, 0x2

    if-eqz v0, :cond_2c

    const-string v0, "observer setup"

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->i0:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Landroidx/compose/ui/platform/e;

    const/16 v4, 0x1a

    invoke-direct {v3, v4, v11}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v4, Lcom/honeyspace/ui/common/d;

    invoke-direct {v4, v2, v3}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v0, v11, v4}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v3, Lka/v1;

    const/4 v4, 0x0

    invoke-direct {v3, v11, v4}, Lka/v1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v0

    if-nez v0, :cond_29

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v0

    if-eqz v0, :cond_28

    goto :goto_f

    :cond_28
    const-string v0, "registerMonetize()"

    invoke-static {v11, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v3, Lka/n0;

    const/4 v4, 0x0

    invoke-direct {v3, v11, v4}, Lka/n0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_10

    :cond_29
    :goto_f
    const/4 v4, 0x0

    :goto_10
    const-string v0, "AppDiscover"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_2a

    new-instance v3, Lka/o1;

    invoke-direct {v3, v11, v4}, Lka/o1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_2a
    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lma/g1;

    const/4 v7, 0x0

    invoke-direct {v6, v0, v7}, Lma/g1;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, v11, Lka/y1;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    if-eqz v0, :cond_2b

    const-string v3, "android.intent.action.SCREEN_OFF"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v3, Lka/k0;

    const/4 v4, 0x0

    invoke-direct {v3, v11, v4}, Lka/k0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_11

    :cond_2b
    const/4 v4, 0x0

    const-string v0, "broadcastDispatcher"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_2c
    const/4 v4, 0x0

    :goto_11
    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v3, Lka/a1;

    invoke-direct {v3, v11, v4}, Lka/a1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v3, Lka/x0;

    invoke-direct {v3, v11, v4}, Lka/x0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v3, Lka/r0;

    invoke-direct {v3, v11, v4}, Lka/r0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->X0:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v3, Lka/n1;

    invoke-direct {v3, v11, v4}, Lka/n1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->k()Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "ShowBadgeForDiscoverTab"

    invoke-static {v1, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    if-eqz v0, :cond_2d

    new-instance v1, Lka/p1;

    invoke-direct {v1, v11, v4}, Lka/p1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    if-eqz v0, :cond_2d

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_2d
    invoke-interface/range {v17 .. v17}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistSortType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    new-instance v1, Lka/j1;

    invoke-direct {v1, v11, v4}, Lka/j1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v1

    if-eqz v1, :cond_2e

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->setState(I)V

    goto :goto_12

    :cond_2e
    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->setState(I)V

    :goto_12
    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v1

    iget-object v2, v14, Lga/c;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "viewModel"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v11, Lka/y1;->q:Lcom/honeyspace/sdk/NavigationModeSource;

    const-string v4, "navigationModeSource"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v2, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object v1, v2, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->j:Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    iput-object v3, v2, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->i:Lcom/honeyspace/sdk/NavigationModeSource;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v13, v0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->setup(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p1:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lka/g0;

    const/4 v2, 0x0

    invoke-direct {v1, v14, v11, v2}, Lka/g0;-><init>(Lga/c;Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lka/i0;

    invoke-direct {v1, v14, v11, v2}, Lka/i0;-><init>(Lga/c;Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, v0, Landroid/graphics/Rect;->top:I

    iget v3, v0, Landroid/graphics/Rect;->right:I

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/FastRecyclerView;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/common/ui/window/WindowBounds;->getSystemInsets()Landroid/graphics/Insets;

    move-result-object v4

    iget v4, v4, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    :cond_2f
    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lka/m0;

    const/4 v2, 0x0

    invoke-direct {v1, v11, v2}, Lka/m0;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f0:Landroidx/lifecycle/MutableLiveData;

    new-instance v1, La2/c;

    const/16 v2, 0xf

    invoke-direct {v1, v2, v14, v11}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/ui/common/d;

    const/4 v3, 0x1

    invoke-direct {v2, v3, v1}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v0, v11, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lka/w1;

    const/4 v2, 0x0

    invoke-direct {v1, v11, v2}, Lka/w1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v14, v11}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->k:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->m:I

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v2

    iget v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->n:I

    iget v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iput v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->z0:I

    iget v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    iput v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A0:I

    iput v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iput v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->o:Ljava/util/ArrayList;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->p:Ljava/util/ArrayList;

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "existingItems"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "existingOtherUserItems"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "existingBackupItems"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    iput v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m1:I

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v4}, Landroidx/databinding/ObservableArrayList;->clear()V

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y0:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v4, v1}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    if-eqz v1, :cond_30

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B0()V

    :cond_30
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0()V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->o1:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-nez v2, :cond_31

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_31
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B()Z

    move-result v1

    if-eqz v1, :cond_36

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0(Z)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    invoke-interface {v0}, Lma/c;->e()V

    goto :goto_16

    :cond_32
    const/4 v4, 0x0

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq v1, v2, :cond_34

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v1

    if-eqz v1, :cond_33

    goto :goto_13

    :cond_33
    move v2, v4

    goto :goto_14

    :cond_34
    :goto_13
    const/4 v2, 0x1

    :goto_14
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getBundleData()Landroid/os/Bundle;

    move-result-object v1

    if-eqz v1, :cond_35

    const-string v3, "isConfig"

    invoke-virtual {v1, v3}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_35

    move v13, v3

    goto :goto_15

    :cond_35
    move v13, v4

    :goto_15
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {v1}, Landroidx/databinding/ObservableArrayList;->clear()V

    iget v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->z:I

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x:Lha/r;

    invoke-virtual {v0, v1, v3, v2, v13}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Z(ILha/r;ZZ)V

    :cond_36
    :goto_16
    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->clear()V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lka/y1;->j()Z

    move-result v1

    invoke-interface {v12, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->isMainState(Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;->r:Z

    new-instance v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistPot$createView$2;

    invoke-direct {v0, v11}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistPot$createView$2;-><init>(Lka/y1;)V

    invoke-virtual {v11, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V

    iget-object v0, v11, Lka/y1;->v:Lga/c;

    if-eqz v0, :cond_37

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "applistContainerBinding.root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    :cond_37
    const-string v0, "applistContainerBinding"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_38
    const/4 v0, 0x0

    const-string v1, "honeyActionController"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_39
    move-object v0, v12

    const-string v1, "deviceStatusSource"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 9

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "c"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "endStateChange "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u0:Z

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->w0:Lcom/honeyspace/sdk/HoneyState;

    iput-object p1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    iget-boolean v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->H0(Landroid/content/Context;)V

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->a0:Landroidx/lifecycle/MutableLiveData;

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->t1:Landroidx/lifecycle/MutableLiveData;

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v1, :cond_2

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/q;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lha/q;->p:Lha/n;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lha/n;->t()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    :cond_1
    invoke-virtual {v2, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_2
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v4

    goto :goto_0

    :cond_3
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_0
    if-eqz v1, :cond_4

    move v1, v4

    goto :goto_1

    :cond_4
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$CleanUp;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$CleanUp;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_1
    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Y0:Landroidx/lifecycle/MutableLiveData;

    if-eqz v1, :cond_5

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v7, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_2

    :cond_5
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-virtual {v3, v8}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J()Landroidx/lifecycle/LiveData;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lha/q;

    if-eqz v3, :cond_6

    iget-object v3, v3, Lha/q;->p:Lha/n;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Lha/n;->a()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    :cond_6
    invoke-virtual {v2, v5}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v7, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->S:Landroidx/lifecycle/MutableLiveData;

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_2
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_7
    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-boolean p1, p0, Lka/y1;->C:Z

    if-nez p1, :cond_8

    invoke-virtual {p0}, Lka/y1;->q()Z

    iput-boolean v4, p0, Lka/y1;->C:Z

    :cond_8
    return-void
.end method

.method public final doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "honeyState"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startStateChange "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v3, 0x1

    iput-boolean v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u0:Z

    iput-object v1, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0:Lcom/honeyspace/sdk/HoneyState;

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    const/4 v5, 0x0

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    if-nez v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_0
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->z1:I

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_1

    move v4, v5

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_1
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C1:I

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_2

    move v4, v5

    goto :goto_2

    :cond_2
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_2
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F1:I

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_3

    move v4, v5

    goto :goto_3

    :cond_3
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_3
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I1:I

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->O:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    if-nez v4, :cond_4

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    :goto_4
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N:F

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->a0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    if-nez v4, :cond_5

    const/4 v4, 0x0

    goto :goto_5

    :cond_5
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    :goto_5
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->c0:F

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->S:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    if-nez v4, :cond_6

    const/4 v4, 0x0

    goto :goto_6

    :cond_6
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    :goto_6
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Q:F

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    if-nez v4, :cond_7

    const/4 v4, 0x0

    goto :goto_7

    :cond_7
    invoke-virtual {v4}, Ljava/lang/Float;->floatValue()F

    move-result v4

    :goto_7
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->R:F

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_8

    move v4, v5

    goto :goto_8

    :cond_8
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    :goto_8
    iput v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L1:I

    sget-object v4, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {v1, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f0:Landroidx/lifecycle/MutableLiveData;

    iget-object v11, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Y:Landroidx/lifecycle/MutableLiveData;

    if-eqz v9, :cond_9

    new-instance v2, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    invoke-direct {v2, v3, v3}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-virtual {v10, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v11, v6}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_a

    :cond_9
    sget-object v9, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v1, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->t1:Landroidx/lifecycle/MutableLiveData;

    iget-object v14, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->b1:Landroidx/lifecycle/MutableLiveData;

    iget-object v15, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v7, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v5, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->W:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v8, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->J0:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->M0:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz v12, :cond_e

    iget-boolean v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-eqz v4, :cond_a

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v3, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_a
    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_b

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v8, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_b
    iget-boolean v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-nez v3, :cond_c

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_d

    :cond_c
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->O(Z)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v14, v3}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_d
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v11, v6}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    const/16 v3, 0x11

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F0()V

    goto/16 :goto_a

    :cond_e
    sget-object v12, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {v1, v12}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_10

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v2, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    new-instance v2, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-virtual {v10, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_f
    invoke-virtual {v11, v6}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto/16 :goto_a

    :cond_10
    sget-object v6, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v1, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v12

    const/16 v16, 0x4

    if-eqz v12, :cond_18

    iget-object v12, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    invoke-static {v12, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    new-instance v2, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;-><init>(ZZ)V

    invoke-virtual {v10, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_9

    :cond_11
    invoke-static {v12, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    iget-boolean v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-eqz v4, :cond_12

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v3, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_12
    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U()Z

    move-result v3

    if-eqz v3, :cond_13

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v8, v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_13
    iget-boolean v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-nez v3, :cond_14

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_15

    :cond_14
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->O(Z)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v14, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_15
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v13, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_9

    :cond_16
    invoke-static {v12, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_17

    iget-object v3, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v3, v4, :cond_17

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_17
    :goto_9
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v5, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_a

    :cond_18
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_a
    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    const-string v4, "applistContainerBinding"

    if-eqz v2, :cond_1a

    iget-object v2, v0, Lka/y1;->v:Lga/c;

    if-eqz v2, :cond_19

    iget-object v2, v2, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->changeSyncOnGuideVisibility(I)V

    goto :goto_b

    :cond_19
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1a
    iget-object v2, v0, Lka/y1;->v:Lga/c;

    if-eqz v2, :cond_20

    iget-object v2, v2, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const/16 v4, 0x8

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->changeSyncOnGuideVisibility(I)V

    :goto_b
    iget-object v2, v0, Lka/y1;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getPageLooping()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;->getEnabled()Z

    move-result v2

    if-eqz v2, :cond_1c

    iget-object v2, v0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->resetScroll()V

    goto :goto_c

    :cond_1b
    const-string v0, "applistFastRecyclerView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_1c
    :goto_c
    invoke-virtual/range {p0 .. p0}, Lka/y1;->k()Z

    move-result v2

    if-eqz v2, :cond_1f

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1e

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    if-eqz v2, :cond_1e

    invoke-virtual/range {p0 .. p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    if-eqz v2, :cond_1d

    const-string v2, "Work"

    invoke-virtual {v0, v2}, Lka/y1;->n(Ljava/lang/String;)V

    goto :goto_d

    :cond_1d
    const-string v2, "Personal"

    invoke-virtual {v0, v2}, Lka/y1;->n(Ljava/lang/String;)V

    :cond_1e
    :goto_d
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lka/f0;

    invoke-direct {v7, v0, v1, v3}, Lka/f0;-><init>(Lka/y1;Lcom/honeyspace/sdk/HoneyState;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1f
    return-void

    :cond_20
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final dump(Ljava/lang/String;Ljava/io/PrintWriter;Z)V
    .locals 12

    const-string v0, "prefix"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "writer"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D:Landroidx/databinding/ObservableArrayList;

    if-eqz p3, :cond_0

    const-string v2, ""

    goto :goto_2

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " - "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Lha/c;

    if-eqz v7, :cond_1

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lha/d;

    if-eqz v6, :cond_3

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "Apps Items"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l1:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  SortType = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E:Ljava/util/ArrayList;

    invoke-static {v2, v1}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Lum/c;

    sget-object v3, Lfa/d;->o:Lfa/d;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Lfa/d;->p:Lfa/d;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    invoke-static {v2}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object v2

    invoke-static {v1, v2}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lha/e;

    invoke-virtual {v3}, Lha/e;->d()I

    move-result v6

    if-ne v6, v4, :cond_5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "  Appscreen "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    :cond_5
    if-eqz p3, :cond_8

    instance-of v6, v3, Lha/c;

    const-string v7, ")"

    const-string v8, ","

    if-eqz v6, :cond_6

    move-object v6, v3

    check-cast v6, Lha/c;

    iget-object v6, v6, Lha/c;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3}, Lha/e;->e()I

    move-result v10

    iget v11, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    rem-int/2addr v10, v11

    invoke-virtual {v3}, Lha/e;->e()I

    move-result v3

    iget v11, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    div-int/2addr v3, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "/"

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " = type(APP) cell("

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_6
    instance-of v6, v3, Lha/d;

    if-eqz v6, :cond_7

    move-object v6, v3

    check-cast v6, Lha/d;

    iget-object v6, v6, Lha/d;->e:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3}, Lha/e;->e()I

    move-result v9

    iget v10, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    rem-int/2addr v9, v10

    invoke-virtual {v3}, Lha/e;->e()I

    move-result v3

    iget v10, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    div-int/2addr v3, v10

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " = type(FOLDER) cell("

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_7
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_8
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_4
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "    "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    instance-of v3, v2, Lha/d;

    if-eqz v3, :cond_a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_b
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v5

    if-eqz v0, :cond_c

    const-string v0, "  Folder"

    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_c
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_d
    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v2, :cond_d

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_e
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0, p1, p2, p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->dump(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    goto :goto_7

    :cond_f
    return-void
.end method

.method public final findCloseTarget(Lcom/honeyspace/sdk/transition/CloseTarget$Key;Z)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 9

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/sdk/Honey;

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {p2, p1, v1, v2, v0}, Lcom/honeyspace/sdk/transition/CloseTarget$DefaultImpls;->findCloseTarget$default(Lcom/honeyspace/sdk/transition/CloseTarget;Lcom/honeyspace/sdk/transition/CloseTarget$Key;ZILjava/lang/Object;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object p2

    if-eqz p2, :cond_2

    return-object p2

    :cond_3
    return-object v0

    :cond_4
    iget-object p2, p0, Lka/y1;->v:Lga/c;

    if-eqz p2, :cond_9

    iget-object p2, p2, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const-string v1, "applistContainerBinding.applistFastRecyclerView"

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleChildrenRange()Lan/c;

    move-result-object v1

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "pageList"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N()Ljava/util/ArrayList;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lha/e;

    invoke-virtual {v5}, Lha/e;->d()I

    move-result v5

    invoke-virtual {v1, v5}, Lan/c;->v(I)Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x0

    move-object v3, p0

    move-object v5, p1

    invoke-static/range {v3 .. v8}, Lcom/honeyspace/sdk/transition/CloseTarget$DefaultImpls;->getTargetItemSupplier$default(Lcom/honeyspace/sdk/transition/CloseTarget;Ljava/util/List;Lcom/honeyspace/sdk/transition/CloseTarget$Key;Ljava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;

    move-result-object p0

    if-nez p0, :cond_7

    return-object v0

    :cond_7
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p1

    if-eqz p1, :cond_8

    invoke-virtual {p1, p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->findCloseTarget(Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;Lan/c;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    move-result-object v0

    :cond_8
    return-object v0

    :cond_9
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final g()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;
    .locals 0

    iget-object p0, p0, Lka/y1;->u:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistSharedViewModel;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lka/y1;->s:Ljava/lang/String;

    return-object p0
.end method

.method public final h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;
    .locals 0

    iget-object p0, p0, Lka/y1;->t:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    return-object p0
.end method

.method public final handleActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 4

    const-string v0, "activityResultInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/honeyspace/sdk/ActivityResultInfo;->Companion:Lcom/honeyspace/sdk/ActivityResultInfo$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/ActivityResultInfo$Companion;->isFolderLockCode(I)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/ActivityResultInfo;->getRequestCode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    instance-of v1, v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v1, :cond_5

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->handleActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V

    goto :goto_1

    :cond_6
    return-void
.end method

.method public final hideIndicator()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->hideIndicator(Lcom/honeyspace/ui/common/Scrollable;)V

    return-void
.end method

.method public final isChildItemScrolling()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->isChildItemScrolling(Lcom/honeyspace/ui/common/Scrollable;)Z

    move-result p0

    return p0
.end method

.method public final isScrolling()Z
    .locals 1

    iget-object p0, p0, Lka/y1;->v:Lga/c;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getSupportLoopPage()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrollingForLooping()Z

    move-result p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result p0

    :goto_0
    return p0

    :cond_1
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final j()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getType()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->OVERLAY_APPS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final k()Z
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getAPPS_SUPPORT_DISCOVER_TAB()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean p0, p0, Lka/y1;->B:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final l()V
    .locals 15

    iget-boolean v0, p0, Lka/y1;->x:Z

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j1:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "call reload"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x:Lha/r;

    sget-object v2, Lha/r;->e:Lha/r;

    const/4 v3, 0x0

    if-ne v1, v2, :cond_0

    iget v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->z:I

    sget-object v2, Lha/r;->h:Lha/r;

    invoke-virtual {v0, v1, v2, v3, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->Z(ILha/r;ZZ)V

    goto/16 :goto_8

    :cond_0
    sget-object v2, Lha/r;->k:Lha/r;

    sget-object v4, Lha/r;->j:Lha/r;

    if-eq v1, v2, :cond_1

    if-ne v1, v4, :cond_e

    :cond_1
    const/4 v2, 0x0

    const/4 v5, 0x1

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-ne v1, v4, :cond_9

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I:Ljava/util/List;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lha/e;

    invoke-virtual {v8}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    invoke-static {v9}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->X(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v8}, Lha/e;->d()I

    move-result v8

    iget-boolean v9, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    invoke-virtual {v6, v9}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v9

    if-eqz v9, :cond_3

    if-le v8, v5, :cond_4

    goto :goto_1

    :cond_3
    if-lez v8, :cond_4

    :goto_1
    move v8, v5

    goto :goto_2

    :cond_4
    move v8, v3

    :goto_2
    if-eqz v8, :cond_5

    move v8, v5

    goto :goto_3

    :cond_5
    move v8, v3

    :goto_3
    if-eqz v8, :cond_2

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lma/u;

    invoke-direct {v12, v0, v4, v2}, Lma/u;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E:Ljava/util/ArrayList;

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lha/e;

    invoke-virtual {v6}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-static {v6}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->X(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v6

    xor-int/2addr v6, v5

    if-eqz v6, :cond_7

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_8

    :cond_9
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->I:Ljava/util/List;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lha/e;

    invoke-virtual {v8}, Lha/e;->d()I

    move-result v8

    iget-boolean v9, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    invoke-virtual {v6, v9}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay(Z)Z

    move-result v9

    if-eqz v9, :cond_b

    if-le v8, v5, :cond_c

    goto :goto_6

    :cond_b
    if-lez v8, :cond_c

    :goto_6
    move v8, v5

    goto :goto_7

    :cond_c
    move v8, v3

    :goto_7
    if-eqz v8, :cond_a

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v12, Lma/u;

    invoke-direct {v12, v0, v4, v2}, Lma/u;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_e
    :goto_8
    iput-boolean v3, p0, Lka/y1;->x:Z

    :cond_f
    return-void
.end method

.method public final locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/ItemSearchable$DefaultImpls;->locateApp(Lcom/honeyspace/sdk/ItemSearchable;Lcom/honeyspace/sdk/source/entity/IconItem;)V

    return-void
.end method

.method public final m(I)V
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v4}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v4

    if-ne v4, p1, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    if-eqz v4, :cond_0

    goto :goto_1

    :cond_2
    move-object v1, v2

    :goto_1
    check-cast v1, Lcom/honeyspace/sdk/Honey;

    if-eqz v1, :cond_3

    const/4 p1, 0x2

    invoke-static {p0, v1, v3, p1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_3
    return-void
.end method

.method public final n(Ljava/lang/String;)V
    .locals 6

    iget-object v0, p0, Lka/y1;->v:Lga/c;

    const/4 v1, 0x0

    const-string v2, "applistContainerBinding"

    if-eqz v0, :cond_3

    iget-object v0, v0, Lga/c;->j:Lga/e;

    iget-object v0, v0, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->getTabCount()I

    move-result v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v0, :cond_2

    iget-object v4, p0, Lka/y1;->v:Lga/c;

    if-eqz v4, :cond_1

    iget-object v4, v4, Lga/c;->j:Lga/e;

    iget-object v4, v4, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v4, v3}, Lcom/google/android/material/tabs/TabLayout;->l(I)Lz6/g;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v5, v4, Lz6/g;->a:Ljava/lang/Object;

    invoke-static {v5, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v4}, Lz6/g;->a()V

    return-void

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    return-void

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final notifyOnShown()V
    .locals 3

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-boolean v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-eqz v1, :cond_2

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lka/y1;->v:Lga/c;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, v0, Lga/c;->j:Lga/e;

    iget-object v0, v0, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    invoke-virtual {v0}, Lcom/google/android/material/tabs/TabLayout;->getSelectedTabPosition()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/google/android/material/tabs/TabLayout;->l(I)Lz6/g;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, v0, Lz6/g;->a:Ljava/lang/Object;

    :cond_0
    const-string v0, "Work"

    invoke-static {v1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lka/y1;->o()V

    goto :goto_0

    :cond_1
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    return-void
.end method

.method public final o()V
    .locals 9

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.honeyspace.data.prefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v3, "work_profile_edu_shown"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lka/y1;->v:Lga/c;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lga/c;->j:Lga/e;

    iget-object v0, v0, Lga/e;->e:Lcom/google/android/material/tabs/TabLayout;

    const-string v4, "applistContainerBinding.\u2026Button.workspaceTabLayout"

    invoke-static {v0, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Lcom/honeyspace/ui/common/tips/TipPopup;

    invoke-direct {v4, v0}, Lcom/honeyspace/ui/common/tips/TipPopup;-><init>(Landroid/view/View;)V

    iget-object v0, p0, Lka/y1;->l:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getWorkProfileEdu()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/honeyspace/ui/common/tips/TipPopup;->setMessage(Ljava/lang/CharSequence;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Lcom/honeyspace/ui/common/tips/TipPopup;->setExpanded(Z)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v6

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v6, :cond_1

    iget-object v6, v6, Lha/q;->p:Lha/n;

    iget v7, v6, Lha/n;->k:I

    iget v6, v6, Lha/n;->l:I

    add-int/2addr v7, v6

    goto :goto_0

    :cond_1
    move v7, v2

    :goto_0
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v6

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v6, :cond_2

    iget-object v6, v6, Lha/q;->p:Lha/n;

    iget v8, v6, Lha/n;->c:I

    invoke-virtual {v6}, Lha/n;->K()I

    move-result v6

    sub-int/2addr v8, v6

    goto :goto_1

    :cond_2
    move v8, v2

    :goto_1
    invoke-virtual {v4, v7, v8}, Lcom/honeyspace/ui/common/tips/TipPopup;->setTargetPosition(II)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getWorkProfileEduAccept()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Lka/e0;

    invoke-direct {v6, v4, v2}, Lka/e0;-><init>(Lcom/honeyspace/ui/common/tips/TipPopup;I)V

    invoke-virtual {v4, v0, v6}, Lcom/honeyspace/ui/common/tips/TipPopup;->setAction(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v2}, Lcom/honeyspace/ui/common/tips/TipPopup;->show(I)V

    iput-object v4, p0, Lka/y1;->y:Lcom/honeyspace/ui/common/tips/TipPopup;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v3, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_2

    :cond_3
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_4
    :goto_2
    return-void
.end method

.method public final onDestroy()V
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Lka/l0;

    invoke-direct {v1, p0}, Lka/l0;-><init>(Lka/y1;)V

    const-string p0, "applistpot onDestroy"

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public final onHomeKeyClick()V
    .locals 6

    iget-object v0, p0, Lka/y1;->y:Lcom/honeyspace/ui/common/tips/TipPopup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/tips/TipPopup;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/tips/TipPopup;->dismiss(Z)V

    :cond_0
    invoke-virtual {p0}, Lka/y1;->isScrolling()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->cancelScroll()V

    goto :goto_0

    :cond_1
    const-string p0, "applistFastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lcom/honeyspace/sdk/KeyEventActionReceiver;

    if-eqz v5, :cond_3

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/KeyEventActionReceiver;

    invoke-interface {v3}, Lcom/honeyspace/sdk/KeyEventActionReceiver;->onHomeKeyClick()V

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Lka/y1;->k()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    :cond_6
    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->U0:Z

    if-eqz v0, :cond_7

    iget-object p0, p0, Lka/y1;->p:Lja/d;

    iget-object p0, p0, Lja/d;->j:Lcom/sec/android/app/launcher/plugins/monetize/Monetize;

    if-eqz p0, :cond_7

    invoke-interface {p0, v1}, Lcom/sec/android/app/launcher/plugins/monetize/Monetize;->onVisibilityChanged(Z)V

    :cond_7
    return-void
.end method

.method public final onSearchKeyClick()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/KeyEventActionReceiver$DefaultImpls;->onSearchKeyClick(Lcom/honeyspace/sdk/KeyEventActionReceiver;)V

    return-void
.end method

.method public final onTransitionAnimEnd()V
    .locals 3

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->S1:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    if-eqz v0, :cond_0

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/honeyspace/ui/common/widget/a;

    invoke-direct {v2, v1, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final onUiModeUpdated()V
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->onUiModeUpdated()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final onUpdateWindowBounds()V
    .locals 14

    const-string v0, "onUpdateWindowBounds"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    new-instance v11, Lha/q;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {p0}, Lka/y1;->j()Z

    move-result v3

    iget-object v4, p0, Lka/y1;->j:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-static {}, Lka/y1;->i()Lha/o;

    move-result-object v5

    iget-object v6, p0, Lka/y1;->k:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    new-instance v7, Landroid/graphics/Point;

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v1

    iget v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v8

    iget v8, v8, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    invoke-direct {v7, v1, v8}, Landroid/graphics/Point;-><init>(II)V

    iget-object v1, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    const/4 v12, 0x0

    const-string v13, "applistFastRecyclerView"

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v8

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V()Z

    move-result v9

    iget-object v10, p0, Lka/y1;->r:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    move-object v1, v11

    invoke-direct/range {v1 .. v10}, Lha/q;-><init>(Landroid/content/Context;ZLcom/honeyspace/common/utils/CoverSyncHelper;Lha/o;Lcom/honeyspace/sdk/source/DeviceStatusSource;Landroid/graphics/Point;IZLcom/honeyspace/ui/common/util/TaskbarUtil;)V

    iget-object v1, v11, Lha/q;->r:Lcom/honeyspace/sdk/source/entity/IconStyle;

    iget-object v2, p0, Lka/y1;->i:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getIconView()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->applyHomeUpSetting(Lcom/honeyspace/sdk/source/HomeUpDataSource$IconViewData;Z)V

    invoke-virtual {v0, v11}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->x0(Lha/q;)V

    iget-object p0, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->applyInsets()V

    return-void

    :cond_0
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12

    :cond_1
    invoke-static {v13}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v12
.end method

.method public final p(JLum/a;)V
    .locals 10

    new-instance v6, Landroid/animation/AnimatorSet;

    invoke-direct {v6}, Landroid/animation/AnimatorSet;-><init>()V

    const-wide/16 v0, 0x0

    invoke-virtual {v6, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    iget-object v0, p0, Lka/y1;->v:Lga/c;

    const/4 v1, 0x0

    const-string v3, "applistContainerBinding"

    if-eqz v0, :cond_3

    iget-object v0, v0, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleChildrenRange()Lan/c;

    move-result-object v0

    invoke-virtual {v0}, Lan/a;->u()Lan/b;

    move-result-object v0

    :cond_0
    iget-boolean v4, v0, Lan/b;->i:Z

    if-eqz v4, :cond_2

    invoke-virtual {v0}, Lnm/t;->a()I

    move-result v4

    iget-object v5, p0, Lka/y1;->v:Lga/c;

    if-eqz v5, :cond_1

    iget-object v5, v5, Lga/c;->h:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    invoke-virtual {v5, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v6, p1, p2}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    instance-of v5, v4, Landroid/view/ViewGroup;

    if-eqz v5, :cond_0

    check-cast v4, Landroid/view/ViewGroup;

    invoke-static {v4}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v4

    invoke-virtual {v4}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    const/4 v7, 0x1

    new-array v7, v7, [Landroid/animation/PropertyValuesHolder;

    sget-object v8, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v9, 0x2

    new-array v9, v9, [F

    fill-array-data v9, :array_0

    invoke-static {v8, v9}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    invoke-static {v5, v7}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v5

    const-string v7, "ofPropertyValuesHolder(\n\u2026                        )"

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    new-instance v7, Lka/t1;

    const/4 v5, 0x0

    move-object v0, v7

    move-object v1, p3

    move-object v2, p0

    move-wide v3, p1

    invoke-direct/range {v0 .. v5}, Lka/t1;-><init>(Ljava/lang/Object;Ljava/lang/Object;JI)V

    invoke-virtual {v6, v7}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v6}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method public final q()Z
    .locals 9

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_e

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_e

    const v2, 0x7f0a035b

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_e

    invoke-static {v0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v4}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v4

    instance-of v4, v4, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v4, :cond_1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_3
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lcom/honeyspace/sdk/Honey;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v6

    instance-of v7, v6, Ljava/util/Collection;

    if-eqz v7, :cond_4

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_5

    :cond_4
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    invoke-interface {v5}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v8

    if-eqz v8, :cond_6

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v8

    goto :goto_3

    :cond_6
    move v8, v1

    :goto_3
    if-ne v7, v8, :cond_7

    move v7, v4

    goto :goto_4

    :cond_7
    move v7, v1

    :goto_4
    if-eqz v7, :cond_5

    goto :goto_6

    :cond_8
    :goto_5
    move v4, v1

    :goto_6
    if-eqz v4, :cond_3

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_a
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->isChecked()Z

    move-result v2

    xor-int/2addr v2, v4

    if-eqz v2, :cond_b

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_c
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/iconview/IconView;->toggleCheckBox()V

    goto :goto_9

    :cond_d
    return v4

    :cond_e
    return v1
.end method

.method public final reapplyUI()V
    .locals 0

    return-void
.end method

.method public final refresh(I)V
    .locals 3

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->i0(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->refresh(I)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final resetLocatedApp()V
    .locals 2

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v0

    iget v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f1:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    iget-object v0, p0, Lka/y1;->v:Lga/c;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f1:I

    iget-object v0, v0, Lga/c;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistContainer;->a(I)V

    goto :goto_0

    :cond_0
    const-string p0, "applistContainerBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final showAndHideIndicator()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->showAndHideIndicator(Lcom/honeyspace/ui/common/Scrollable;)V

    return-void
.end method

.method public final showIndicator()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->showIndicator(Lcom/honeyspace/ui/common/Scrollable;)V

    return-void
.end method

.method public final skipScroll()V
    .locals 0

    iget-object p0, p0, Lka/y1;->A:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->skipScroll()V

    return-void

    :cond_0
    const-string p0, "applistFastRecyclerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final updateData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 6

    const-string v0, "honeyData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->updateData(Lcom/honeyspace/sdk/HoneyData;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    const-string v3, "null cannot be cast to non-null type kotlin.String"

    invoke-static {v0, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lka/y1;->z:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v4

    const/4 v5, 0x1

    sparse-switch v4, :sswitch_data_0

    goto/16 :goto_3

    :sswitch_0
    const-string p1, "resetSearch"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u0()V

    goto/16 :goto_3

    :sswitch_1
    const-string v4, "search"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_3

    :cond_2
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_1

    :cond_3
    move-object p1, v2

    :goto_1
    invoke-static {p1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "loadSearchResultItems "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v5, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->q1:Z

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_4

    move v0, v5

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u0()V

    goto :goto_3

    :cond_5
    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0:Z

    if-eqz v0, :cond_6

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L0(Z)V

    :cond_6
    iput-boolean v5, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->s1:Z

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    check-cast v0, Lfa/q;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lfa/e;

    invoke-direct {v1, v0, p1, v2}, Lfa/e;-><init>(Lfa/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Lfa/f;

    invoke-direct {v1, v2}, Lfa/f;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v0

    new-instance v1, Lma/r0;

    invoke-direct {v1, p0, p1, v2}, Lma/r0;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    invoke-static {p1, p0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_3

    :sswitch_2
    const-string p1, "reload"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    iput-boolean v5, p0, Lka/y1;->x:Z

    invoke-virtual {p0}, Lka/y1;->l()V

    goto :goto_3

    :sswitch_3
    const-string p1, "cancelToLoad"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_3

    :cond_8
    invoke-virtual {p0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object p0

    iput-boolean v5, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->q1:Z

    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x6b1096e5 -> :sswitch_3
        -0x37b57e67 -> :sswitch_2
        -0x36059a58 -> :sswitch_1
        -0x2ee80829 -> :sswitch_0
    .end sparse-switch
.end method
