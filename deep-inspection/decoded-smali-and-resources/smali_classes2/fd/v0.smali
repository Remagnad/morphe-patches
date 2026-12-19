.class public final Lfd/v0;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/Scrollable;
.implements Lcom/honeyspace/sdk/KeyEventActionReceiver;


# instance fields
.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public final h:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

.field public final i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

.field public final j:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

.field public final k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final l:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final m:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final n:Lcom/honeyspace/common/log/SALogging;

.field public final o:Ljava/lang/String;

.field public final p:Landroidx/lifecycle/ViewModelLazy;

.field public final q:Landroidx/lifecycle/ViewModelLazy;

.field public r:Lbd/c;

.field public s:Lbd/e;

.field public t:Lfd/d0;

.field public final u:Lkotlinx/coroutines/flow/MutableSharedFlow;

.field public v:Lfd/k;

.field public final w:Z

.field public x:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/common/log/SALogging;)V
    .locals 13
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    const-string v10, "context"

    invoke-static {p1, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "honeySharedData"

    invoke-static {p2, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "appWidgetHostHolder"

    invoke-static {v3, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "widgetSizeUtil"

    invoke-static {v4, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "intelligentPlatformManager"

    invoke-static {v5, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "preferenceDataSource"

    invoke-static {v6, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "vibratorUtil"

    invoke-static {v7, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "globalSettingsDataSource"

    invoke-static {v8, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "saLogging"

    invoke-static {v9, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-direct {p0, p1, v10, v11, v10}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;ILkotlin/jvm/internal/f;)V

    iput-object v2, v0, Lfd/v0;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v3, v0, Lfd/v0;->h:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    iput-object v4, v0, Lfd/v0;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iput-object v5, v0, Lfd/v0;->j:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    iput-object v6, v0, Lfd/v0;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v7, v0, Lfd/v0;->l:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object v8, v0, Lfd/v0;->m:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v9, v0, Lfd/v0;->n:Lcom/honeyspace/common/log/SALogging;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const-string v3, "StackedWidgetPot@"

    invoke-static {v3, v2}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lfd/v0;->o:Ljava/lang/String;

    new-instance v2, Lfd/t0;

    invoke-direct {v2, p0}, Lfd/t0;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance v3, Lr9/l;

    const/16 v4, 0x10

    invoke-direct {v3, p0, v4}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance v4, Landroidx/lifecycle/ViewModelLazy;

    const-class v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-static {v5}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v11, 0x8

    const/4 v12, 0x0

    move-object p2, v4

    move-object/from16 p3, v5

    move-object/from16 p4, v3

    move-object/from16 p5, v2

    move-object/from16 p6, v9

    move/from16 p7, v11

    move-object/from16 p8, v12

    invoke-direct/range {p2 .. p8}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v4, v0, Lfd/v0;->p:Landroidx/lifecycle/ViewModelLazy;

    new-instance v2, Lfd/s0;

    invoke-direct {v2, p0}, Lfd/s0;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    new-instance v3, Lka/r1;

    const/4 v4, 0x4

    invoke-direct {v3, p0, v4}, Lka/r1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V

    new-instance v4, Landroidx/lifecycle/ViewModelLazy;

    const-class v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    invoke-static {v5}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object v5

    move-object p2, v4

    move-object/from16 p3, v5

    move-object/from16 p4, v3

    move-object/from16 p5, v2

    move-object/from16 p6, v6

    move/from16 p7, v7

    move-object/from16 p8, v8

    invoke-direct/range {p2 .. p8}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object v4, v0, Lfd/v0;->q:Landroidx/lifecycle/ViewModelLazy;

    const/4 v2, 0x0

    const/4 v3, 0x7

    invoke-static {v2, v2, v10, v3, v10}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    iput-object v3, v0, Lfd/v0;->u:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {p1}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    move v2, v3

    :cond_0
    iput-boolean v2, v0, Lfd/v0;->w:Z

    return-void
.end method

.method public static final a(Lfd/v0;Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;)V
    .locals 2

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcd/g;->e:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->k0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;->disableAndUnsubscribeWidgetFocus(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static final b(Lfd/v0;)V
    .locals 2

    iget-object v0, p0, Lfd/v0;->s:Lbd/e;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditAdapter"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lfd/h;

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    invoke-virtual {v0, v1, p0}, Lfd/h;->d(Ljava/util/ArrayList;Lcd/g;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;)V
    .locals 2

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcd/g;->e:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->k0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->k()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p0

    invoke-virtual {p1, p0, v1}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;->enableAndSubscribeWidgetFocus(ILjava/util/ArrayList;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final cancelScroll()V
    .locals 2

    iget-object p0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateCurrentPageScroll()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->s:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->t:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateIndicatorAlpha(F)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->g()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->h()V

    :cond_0
    return-void
.end method

.method public final changeState(Lcom/honeyspace/sdk/HoneyState;F)V
    .locals 2

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->E:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Lcom/honeyspace/common/utils/ExtensionFloat;->INSTANCE:Lcom/honeyspace/common/utils/ExtensionFloat;

    invoke-virtual {v0, p2}, Lcom/honeyspace/common/utils/ExtensionFloat;->comp(F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_0
    iget-object p0, p0, Lfd/v0;->s:Lbd/e;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lbd/e;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1
    return-void
.end method

.method public final createView()Landroid/view/View;
    .locals 11

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createView itemId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/entity/HoneyPot;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    const/4 v1, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getBundleData()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1

    const-string v4, "preview"

    invoke-virtual {v0, v4}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, v3

    :goto_1
    iget-object v4, p0, Lfd/v0;->h:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    if-eqz v0, :cond_2

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->createPreviewHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object v0

    goto :goto_2

    :cond_2
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object v0

    :goto_2
    const-string v4, "<set-?>"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Lfd/v0;->x:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0d01d4

    invoke-static {v0, v5, v2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lbd/c;

    iput-object v0, p0, Lfd/v0;->r:Lbd/c;

    iget-object v5, v0, Lbd/c;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->setItemId(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->setContainerItemId(I)V

    iget-object v6, p0, Lfd/v0;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual {v5, v6}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;->setWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v7, v2

    :cond_3
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    instance-of v9, v8, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    if-eqz v9, :cond_3

    move-object v7, v8

    goto :goto_3

    :cond_4
    move-object v7, v2

    :cond_5
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v5

    check-cast v7, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    iput-object v7, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->a0:Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v7

    iput v7, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    iget-object v8, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v8, v9}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v8, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->h:Ldd/a;

    check-cast v8, Lad/e;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v9, Lad/a;

    invoke-direct {v9, v8, v7, v2}, Lad/a;-><init>(Lad/e;ILkotlin/coroutines/Continuation;)V

    invoke-static {v9}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v9

    new-instance v10, Lad/b;

    invoke-direct {v10, v2}, Lad/b;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v9, v10}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v9

    new-instance v10, Lhd/i;

    invoke-direct {v10, v5, v7, v2}, Lhd/i;-><init>(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;ILkotlin/coroutines/Continuation;)V

    invoke-static {v9, v10}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v9

    invoke-static {v5}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    invoke-static {v9, v10}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "load() stackedWidgetId="

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v9, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    new-instance v9, Lad/c;

    invoke-direct {v9, v8, v7, v2}, Lad/c;-><init>(Lad/e;ILkotlin/coroutines/Continuation;)V

    invoke-static {v9}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    new-instance v9, Lad/d;

    invoke-direct {v9, v2}, Lad/d;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->catch(Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    new-instance v9, Lhd/h;

    invoke-direct {v9, v5, v7, v2}, Lhd/h;-><init>(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;ILkotlin/coroutines/Continuation;)V

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    invoke-static {v5}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v7, p0, Lfd/v0;->k:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "context"

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v8, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v8

    if-eqz v8, :cond_6

    sget-object v8, Lcd/b;->h:Lcd/b;

    goto :goto_4

    :cond_6
    sget-object v8, Lcd/b;->e:Lcd/b;

    :goto_4
    iget-object v9, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->u:Landroidx/lifecycle/MutableLiveData;

    new-instance v10, Lcd/c;

    invoke-direct {v10, v7, v8}, Lcd/c;-><init>(Landroid/content/Context;Lcd/b;)V

    invoke-virtual {v9, v10}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iput-object p0, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v7, p0, Lfd/v0;->u:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v7, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v7, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->o:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iget-object v4, p0, Lfd/v0;->x:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    const-string v8, "appWidgetHost"

    if-eqz v4, :cond_14

    iput-object v4, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->q:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    new-instance v4, Lfd/v;

    invoke-direct {v4, v1, p0}, Lfd/v;-><init>(ILjava/lang/Object;)V

    iput-object v4, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->h0:Lum/c;

    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v4

    iget v4, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->h:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v9

    if-ne v4, v9, :cond_7

    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->i:Lcd/f;

    if-eqz v4, :cond_7

    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->i:Lcd/f;

    iput-object v4, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->i0:Lcd/f;

    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v4

    iput-object v2, v4, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->i:Lcd/f;

    :cond_7
    invoke-virtual {v0, v5}, Lbd/c;->d(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;)V

    iget-object v4, v0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v5

    invoke-virtual {v0, v5}, Lbd/c;->c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    invoke-virtual {v0, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance v5, Lfd/b;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v9

    iget-object v10, p0, Lfd/v0;->x:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    if-eqz v10, :cond_13

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v8

    invoke-direct {v5, v9, v10, v6, v8}, Lfd/b;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;)V

    invoke-virtual {v4, v5}, Lcom/honeyspace/ui/common/FastRecyclerView;->setAdapter(Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;)V

    iget-object v6, p0, Lfd/v0;->e:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v8, "EditStackedWidget"

    invoke-static {v6, v8}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v8

    if-eqz v8, :cond_8

    new-instance v9, Lfd/p0;

    invoke-direct {v9, p0, v2}, Lfd/p0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    if-eqz v8, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_8
    const-string v8, "AddToStackedWidget"

    invoke-static {v6, v8}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v8

    if-eqz v8, :cond_9

    new-instance v9, Lfd/k0;

    invoke-direct {v9, p0, v2}, Lfd/k0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v8

    if-eqz v8, :cond_9

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    invoke-static {v8, v9}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_9
    new-instance v8, Lfd/i0;

    invoke-direct {v8, p0, v2}, Lfd/i0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string v7, "AddWidgetAndShortcut"

    invoke-static {v6, v7}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v7

    if-eqz v7, :cond_a

    new-instance v8, Lfd/j0;

    invoke-direct {v8, p0, v2}, Lfd/j0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    if-eqz v7, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_a
    const-string v7, "UpdateStackedWidget"

    invoke-static {v6, v7}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v7

    if-eqz v7, :cond_b

    new-instance v8, Lfd/r0;

    invoke-direct {v8, p0, v2}, Lfd/r0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    if-eqz v7, :cond_b

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_b
    const-string v7, "DoAutoRotation"

    invoke-static {v6, v7}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v7

    if-eqz v7, :cond_c

    new-instance v8, Lfd/n0;

    invoke-direct {v8, p0, v2}, Lfd/n0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    if-eqz v7, :cond_c

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_c
    const-string v7, "AutoRotationSubscription"

    invoke-static {v6, v7}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v7

    if-eqz v7, :cond_d

    new-instance v8, Lfd/m0;

    invoke-direct {v8, p0, v2}, Lfd/m0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    if-eqz v7, :cond_d

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    invoke-static {v7, v8}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_d
    const-string v7, "CloseRecents"

    invoke-static {v6, v7}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v6

    if-eqz v6, :cond_e

    new-instance v7, Lfd/q0;

    invoke-direct {v7, p0, v2}, Lfd/q0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v6

    if-eqz v6, :cond_e

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_e
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v6

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->Y:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v7, Lfd/l0;

    invoke-direct {v7, p0, v2}, Lfd/l0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v7}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    invoke-static {v2, v6}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v2

    const/4 v6, 0x6

    invoke-virtual {v2, v6}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->setState(I)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v2

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateIndicatorAlpha(F)V

    iget-object v2, p0, Lfd/v0;->j:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    invoke-virtual {p0, v2}, Lfd/v0;->c(Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->z:Landroidx/lifecycle/MutableLiveData;

    new-instance v4, La2/c;

    const/16 v6, 0x18

    invoke-direct {v4, v6, p0, v5}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v5, Lcom/honeyspace/ui/common/d;

    const/16 v6, 0x9

    invoke-direct {v5, v6, v4}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, p0, v5}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->hasObservers()Z

    move-result v2

    if-nez v2, :cond_f

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    new-instance v4, Lfd/g0;

    invoke-direct {v4, p0, v3}, Lfd/g0;-><init>(Lfd/v0;I)V

    new-instance v3, Lcom/honeyspace/ui/common/d;

    const/16 v5, 0xa

    invoke-direct {v3, v5, v4}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, p0, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    :cond_f
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->X:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->hasObservers()Z

    move-result v2

    if-nez v2, :cond_10

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->X:Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Lfd/g0;

    invoke-direct {v3, p0, v1}, Lfd/g0;-><init>(Lfd/v0;I)V

    new-instance v1, Lcom/honeyspace/ui/common/d;

    const/16 v4, 0xb

    invoke-direct {v1, v4, v3}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, p0, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    :cond_10
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->k0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->hasObservers()Z

    move-result v1

    if-nez v1, :cond_11

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->k0:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Lfd/g0;

    const/4 v3, 0x2

    invoke-direct {v2, p0, v3}, Lfd/g0;-><init>(Lfd/v0;I)V

    new-instance v3, Lcom/honeyspace/ui/common/d;

    const/16 v4, 0xc

    invoke-direct {v3, v4, v2}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v1, p0, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    :cond_11
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->D:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->hasObservers()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->D:Landroidx/lifecycle/MutableLiveData;

    new-instance v2, Lfd/h0;

    invoke-direct {v2, p0}, Lfd/h0;-><init>(Lfd/v0;)V

    new-instance v3, Lcom/honeyspace/ui/common/d;

    const/16 v4, 0xd

    invoke-direct {v3, v4, v2}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v1, p0, v3}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    :cond_12
    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p0

    const-string v0, "root"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_13
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_14
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;
    .locals 0

    iget-object p0, p0, Lfd/v0;->q:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    return-object p0
.end method

.method public final doOnStateChangeEnd(Lcom/honeyspace/sdk/HoneyState;)V
    .locals 5

    const-string v0, "honeyState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lfd/v0;->s:Lbd/e;

    const/4 v1, 0x0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "doOnStateChangeEnd itemId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", honeyState:"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Lfd/v0;->v:Lfd/k;

    if-eqz v2, :cond_5

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    move v2, v3

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$EditStackWidgetList;

    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    :goto_0
    iget-object v4, v0, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v2, :cond_3

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->c0:Z

    if-nez v0, :cond_1

    goto :goto_3

    :cond_1
    iget-object v0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    invoke-virtual {v4, v0, v1}, Landroidx/viewpager2/widget/ViewPager2;->b(IZ)V

    goto :goto_3

    :cond_3
    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    :goto_2
    if-eqz v3, :cond_5

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/honeyspace/ui/common/widget/a;

    const/4 v3, 0x7

    invoke-direct {v2, v3, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {v4}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v0

    invoke-virtual {p0, v0, v1}, Lfd/v0;->h(II)V

    :cond_5
    :goto_3
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->t:Lcom/honeyspace/sdk/HoneyState;

    iput-boolean v1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->c0:Z

    return-void
.end method

.method public final doOnStateChangeStart(Lcom/honeyspace/sdk/HoneyState;JZ)V
    .locals 2

    const-string p4, "honeyState"

    invoke-static {p1, p4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p4, p0, Lfd/v0;->s:Lbd/e;

    if-eqz p4, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p4

    invoke-virtual {p4}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "doOnStateChangeStart itemId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p4, p0, Lfd/v0;->v:Lfd/k;

    if-eqz p4, :cond_4

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->c0:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "id="

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", reopen stacked widget edit page"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_0
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->f(Z)V

    invoke-virtual {p4, p1, p2, p3, v1}, Lfd/k;->a(Lcom/honeyspace/sdk/HoneyState;JZ)V

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    :goto_0
    if-eqz v1, :cond_3

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->f(Z)V

    invoke-virtual {p4, p1, p2, p3, v0}, Lfd/k;->a(Lcom/honeyspace/sdk/HoneyState;JZ)V

    :cond_3
    :goto_1
    const-string p0, "start Animation"

    invoke-static {p4, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p4, Lfd/k;->m:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lfd/i;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2

    :cond_4
    :goto_3
    return-void
.end method

.method public final e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;
    .locals 0

    iget-object p0, p0, Lfd/v0;->p:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    return-object p0
.end method

.method public final f(Z)V
    .locals 26

    move-object/from16 v7, p0

    move/from16 v8, p1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "openStackedWidgetEdit() itemId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isReopen="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v7, Lfd/v0;->s:Lbd/e;

    if-eqz v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "openStackedWidgetEdit skip itemId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    iput v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->h:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setEditInfo editOpenId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->j0:Landroidx/lifecycle/MutableLiveData;

    iget-object v3, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->l:Lcom/honeyspace/ui/common/intelligentPlatform/SmartSuggestionsHelper;

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/intelligentPlatform/SmartSuggestionsHelper;->isSmartSuggestionsEnabled(Landroid/content/Context;)Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/common/intelligentPlatform/SmartSuggestionsHelper;->isSmartSuggestionsSupported(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->l0:Z

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d01d5

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static {v0, v1, v9, v10}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Lbd/e;

    iput-object v11, v7, Lfd/v0;->s:Lbd/e;

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    invoke-virtual {v11, v0}, Lbd/e;->c(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;)V

    invoke-virtual {v11, v7}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance v12, Lfd/h;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v0, v7, Lfd/v0;->h:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object v3

    iget-object v4, v7, Lfd/v0;->i:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v5

    iget-object v6, v7, Lfd/v0;->l:Lcom/honeyspace/ui/common/util/VibratorUtil;

    move-object v0, v12

    move-object/from16 v2, p0

    invoke-direct/range {v0 .. v6}, Lfd/h;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;Lcom/honeyspace/ui/common/util/VibratorUtil;)V

    new-instance v0, Lfd/y;

    iget-object v1, v11, Lbd/e;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;

    const-string v2, "stackedWidgetEditContainer"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v11, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    const-string v3, "stackedWidgetEditViewPager"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "stackedWidgetEditPageIndicator"

    iget-object v4, v11, Lbd/e;->i:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;

    invoke-static {v4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v18

    iget-object v3, v7, Lfd/v0;->e:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v20

    iget-boolean v5, v7, Lfd/v0;->w:Z

    new-instance v6, Lfd/f0;

    invoke-direct {v6, v10, v7}, Lfd/f0;-><init>(ILjava/lang/Object;)V

    new-instance v15, Lfd/f0;

    const/4 v14, 0x1

    invoke-direct {v15, v14, v7}, Lfd/f0;-><init>(ILjava/lang/Object;)V

    move-object v13, v0

    move v9, v14

    move-object v14, v1

    move-object/from16 v23, v15

    move-object v15, v2

    move-object/from16 v16, v4

    move-object/from16 v19, v3

    move/from16 v21, v5

    move-object/from16 v22, v6

    invoke-direct/range {v13 .. v23}, Lfd/y;-><init>(Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;Landroidx/viewpager2/widget/ViewPager2;Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditTabLayout;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;ZLfd/f0;Lfd/f0;)V

    iput-object v12, v0, Lfd/y;->w:Lfd/d;

    iput-object v0, v12, Lfd/h;->q:Lfd/c;

    invoke-virtual {v12, v9}, Landroidx/recyclerview/widget/k1;->setHasStableIds(Z)V

    new-instance v3, Lfd/k;

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v14

    iget-object v5, v7, Lfd/v0;->r:Lbd/c;

    if-eqz v5, :cond_1

    iget-object v5, v5, Lbd/c;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;

    move-object v15, v5

    goto :goto_0

    :cond_1
    const/4 v15, 0x0

    :goto_0
    iget-boolean v5, v7, Lfd/v0;->w:Z

    move-object v13, v3

    move-object/from16 v16, v2

    move-object/from16 v17, v0

    move/from16 v18, v5

    invoke-direct/range {v13 .. v18}, Lfd/k;-><init>(Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetContainer;Landroidx/viewpager2/widget/ViewPager2;Lfd/y;Z)V

    iput-object v3, v7, Lfd/v0;->v:Lfd/k;

    invoke-virtual {v2, v12}, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    new-instance v3, Lhc/s0;

    invoke-direct {v3, v9, v0}, Lhc/s0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    new-instance v1, Lfd/d0;

    invoke-direct {v1, v10, v12, v7}, Lfd/d0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->B:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3, v7, v1}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    iput-object v1, v7, Lfd/v0;->t:Lfd/d0;

    invoke-virtual {v2}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditAdapter"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lfd/h;

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v3

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v5

    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    invoke-virtual {v1, v3, v5}, Lfd/h;->d(Ljava/util/ArrayList;Lcd/g;)V

    sget-object v14, Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$StackedWidgetEdit;

    invoke-virtual {v7, v14}, Lfd/v0;->i(Lcom/honeyspace/sdk/HomeScreen;)V

    const/4 v1, 0x2

    invoke-virtual {v4, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setImportantForAccessibility(I)V

    new-instance v3, Lz6/n;

    new-instance v5, Lfd/e0;

    invoke-direct {v5, v7}, Lfd/e0;-><init>(Lfd/v0;)V

    invoke-direct {v3, v4, v2, v5}, Lz6/n;-><init>(Lcom/google/android/material/tabs/TabLayout;Landroidx/viewpager2/widget/ViewPager2;Lz6/k;)V

    invoke-virtual {v3}, Lz6/n;->a()V

    new-instance v3, Lfd/o0;

    invoke-direct {v3, v11, v0, v7, v12}, Lfd/o0;-><init>(Lbd/e;Lfd/y;Lfd/v0;Lfd/h;)V

    iget-object v0, v2, Landroidx/viewpager2/widget/ViewPager2;->i:Lw3/g;

    iget-object v0, v0, Lw3/g;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2, v10}, Landroidx/viewpager2/widget/ViewPager2;->setOrientation(I)V

    const/4 v0, 0x7

    invoke-virtual {v2, v0}, Landroidx/viewpager2/widget/ViewPager2;->setOffscreenPageLimit(I)V

    invoke-virtual {v2, v10}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setOverScrollMode(I)V

    if-eqz v8, :cond_2

    new-instance v0, Lfd/e0;

    invoke-direct {v0, v7}, Lfd/e0;-><init>(Lfd/v0;)V

    invoke-virtual {v2, v0}, Landroidx/viewpager2/widget/ViewPager2;->setPageTransformer(Lw3/m;)V

    goto :goto_3

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getREMOVE_ANIMATIONS()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    iget-object v1, v7, Lfd/v0;->m:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-nez v0, :cond_4

    new-instance v0, Lf/e;

    const/16 v1, 0x1d

    invoke-direct {v0, v1, v11, v7}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v2, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_3

    :cond_4
    :goto_1
    iget-object v0, v7, Lfd/v0;->r:Lbd/c;

    if-eqz v0, :cond_5

    iget-object v0, v0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    goto :goto_2

    :cond_5
    move v0, v10

    :goto_2
    invoke-virtual {v2, v0, v10}, Landroidx/viewpager2/widget/ViewPager2;->b(IZ)V

    :goto_3
    invoke-virtual {v11}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRootView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_6

    const-string v2, "root"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-static {v1, v0, v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    invoke-virtual/range {p0 .. p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    if-eqz v8, :cond_8

    iput-boolean v9, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->b0:Z

    iput-boolean v9, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->c0:Z

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->G:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    if-nez v2, :cond_7

    iget v2, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->d0:F

    goto :goto_4

    :cond_7
    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    :goto_4
    iput v2, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->d0:F

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->E:Landroidx/lifecycle/MutableLiveData;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->K:Landroidx/lifecycle/MutableLiveData;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->I:Landroidx/lifecycle/MutableLiveData;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->M:Landroidx/lifecycle/MutableLiveData;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->O:Landroidx/lifecycle/MutableLiveData;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_5

    :cond_8
    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->i:Lcom/honeyspace/sdk/HoneyScreenManager;

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-wide/16 v21, 0x1c2

    const/16 v23, 0x0

    const/16 v24, 0x17e

    const/16 v25, 0x0

    invoke-static/range {v13 .. v25}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    :goto_5
    return-void
.end method

.method public final g()V
    .locals 4

    iget-object v0, p0, Lfd/v0;->s:Lbd/e;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "removeStackedWidgetEditFromParent itemId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lbd/e;->e:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetEditContainer;

    const-string v2, "it.stackedWidgetEditContainer"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    iget-object v1, p0, Lfd/v0;->t:Lfd/d0;

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->z:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2, v1}, Landroidx/lifecycle/LiveData;->removeObserver(Landroidx/lifecycle/Observer;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->B:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v2, v1}, Landroidx/lifecycle/LiveData;->removeObserver(Landroidx/lifecycle/Observer;)V

    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Lfd/v0;->t:Lfd/d0;

    iput-object v1, p0, Lfd/v0;->v:Lfd/k;

    iput-object v1, p0, Lfd/v0;->s:Lbd/e;

    iget-object p0, v0, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p0}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v0

    instance-of v2, v0, Lfd/h;

    if-eqz v2, :cond_1

    check-cast v0, Lfd/h;

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_2

    iput-object v1, v0, Lfd/h;->q:Lfd/c;

    :cond_2
    invoke-virtual {p0, v1}, Landroidx/viewpager2/widget/ViewPager2;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    :cond_3
    return-void
.end method

.method public final getData()Lcom/honeyspace/sdk/HoneyData;
    .locals 15

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "childItems is empty"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/HoneyData;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xf

    const/4 v7, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    return-object p0

    :cond_0
    new-instance v11, Landroid/os/Bundle;

    invoke-direct {v11}, Landroid/os/Bundle;-><init>()V

    iget-object v0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcd/e;

    iget-object v1, v1, Lcd/e;->a:Lcd/f;

    iget v1, v1, Lcd/f;->h:I

    const-string v2, "widgetId"

    invoke-virtual {v11, v2, v1}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_2

    const-string v1, ""

    :cond_2
    const-string v2, "label"

    invoke-virtual {v11, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcd/e;

    iget-object v0, v0, Lcd/e;->a:Lcd/f;

    iget-object v0, v0, Lcd/f;->i:Ljava/lang/String;

    const-string v1, "component"

    invoke-virtual {v11, v1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcd/e;

    iget-object v1, v1, Lcd/e;->a:Lcd/f;

    iget-object v1, v1, Lcd/f;->i:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    const-string p0, "childrenComponent"

    invoke-virtual {v11, p0, v0}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance p0, Lcom/honeyspace/sdk/HoneyData;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/16 v13, 0xb

    const/4 v14, 0x0

    move-object v8, p0

    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/sdk/HoneyData;-><init>(ILjava/util/List;Landroid/os/Bundle;Landroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lfd/v0;->o:Ljava/lang/String;

    return-object p0
.end method

.method public final h(II)V
    .locals 1

    iget-object v0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCurrentPage(I)V

    :cond_0
    iget-object p0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(II)V

    :cond_1
    return-void
.end method

.method public final handleActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V
    .locals 1

    const-string v0, "activityResultInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s(Lcom/honeyspace/sdk/ActivityResultInfo;)V

    return-void
.end method

.method public final hideIndicator()V
    .locals 0

    iget-object p0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->d()V

    :cond_0
    return-void
.end method

.method public final i(Lcom/honeyspace/sdk/HomeScreen;)V
    .locals 3

    iget-object v0, p0, Lfd/v0;->r:Lbd/c;

    const-string v1, "state"

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetAdapter"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lfd/b;

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, v0, Lfd/b;->n:Lcom/honeyspace/sdk/HoneyState;

    :cond_0
    iget-object p0, p0, Lfd/v0;->s:Lbd/e;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {p0}, Landroidx/viewpager2/widget/ViewPager2;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.stackedwidget.presentation.StackedWidgetEditAdapter"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lfd/h;

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lfd/h;->p:Lcom/honeyspace/sdk/HoneyState;

    :cond_1
    return-void
.end method

.method public final isChildItemScrolling()Z
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->isChildItemScrolling(Lcom/honeyspace/ui/common/Scrollable;)Z

    move-result p0

    return p0
.end method

.method public final isScrolling()Z
    .locals 3

    iget-object p0, p0, Lfd/v0;->r:Lbd/c;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isPageScrolling()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrollingForLooping()Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    move p0, v0

    goto :goto_1

    :cond_1
    :goto_0
    move p0, v2

    :goto_1
    if-ne p0, v2, :cond_2

    move v0, v2

    :cond_2
    return v0
.end method

.method public final j()Lkotlinx/coroutines/Job;
    .locals 6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lfd/u0;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lfd/u0;-><init>(Lfd/v0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public final onDestroy()V
    .locals 4

    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v0

    iget v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->h:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->b0:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", clearEditInfo()"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->clear()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lfd/v0;->d()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->i0:Lcd/f;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetSharedViewModel;->i:Lcd/f;

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->V:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->X:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->D:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->k0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    iget-object v0, p0, Lfd/v0;->s:Lbd/e;

    if-eqz v0, :cond_3

    iget-object v0, v0, Lbd/e;->j:Landroidx/viewpager2/widget/ViewPager2;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getCurrentItem()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->updateCurrentPage(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->s:Lcd/g;

    if-eqz v1, :cond_2

    iget v1, v1, Lcd/g;->f:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "saveCurrentPageIndexForEdit. Id="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", current page="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    invoke-virtual {p0}, Lfd/v0;->g()V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->x:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v0

    iget-object p0, p0, Lfd/v0;->j:Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/intelligentPlatform/IntelligentPlatformManager;->disableAndUnsubscribeWidgetFocus(I)V

    :cond_4
    return-void
.end method

.method public final onHomeKeyClick()V
    .locals 1

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    const-string v0, "onHomeKeyClick"

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->e(Ljava/lang/String;)V

    return-void
.end method

.method public final onSearchKeyClick()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/sdk/KeyEventActionReceiver$DefaultImpls;->onSearchKeyClick(Lcom/honeyspace/sdk/KeyEventActionReceiver;)V

    return-void
.end method

.method public final onUiModeUpdated()V
    .locals 4

    iget-object p0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0605f5

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->m:I

    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b010f

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    invoke-virtual {v0}, Landroid/util/TypedValue;->getFloat()F

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->n:F

    :cond_0
    return-void
.end method

.method public final showAndHideIndicator()V
    .locals 0

    iget-object p0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->e()V

    :cond_0
    return-void
.end method

.method public final showIndicator()V
    .locals 0

    iget-object p0, p0, Lfd/v0;->r:Lbd/c;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbd/c;->h:Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/presentation/StackedWidgetFastRecyclerView;->f()V

    :cond_0
    return-void
.end method

.method public final skipScroll()V
    .locals 0

    invoke-static {p0}, Lcom/honeyspace/ui/common/Scrollable$DefaultImpls;->skipScroll(Lcom/honeyspace/ui/common/Scrollable;)V

    return-void
.end method

.method public final updateData(Lcom/honeyspace/sdk/HoneyData;)V
    .locals 7

    const-string v0, "honeyData"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getData()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateData itemId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lfd/v0;->e()Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    move-result-object p0

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->W:Landroidx/lifecycle/MutableLiveData;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->w:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcd/e;

    iget v3, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->r:I

    iget-object v4, v2, Lcd/e;->a:Lcd/f;

    iget v4, v4, Lcd/f;->h:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Id="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", deleteAllChildren appWidgetId = "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->i()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object v3

    iget-object v2, v2, Lcd/e;->a:Lcd/f;

    iget v4, v2, Lcd/f;->h:I

    const-string v5, "by stack widget deleteAllChildren"

    invoke-virtual {v3, v4, v5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->deleteAppWidgetId(ILjava/lang/String;)V

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->h:Ldd/a;

    check-cast v3, Lad/e;

    const-string v4, "by user deleteAllChildren"

    invoke-virtual {v3, v2, v4}, Lad/e;->a(Lcd/f;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method
