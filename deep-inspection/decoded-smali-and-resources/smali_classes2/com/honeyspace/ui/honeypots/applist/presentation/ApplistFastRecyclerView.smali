.class public Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;
.super Lcom/honeyspace/ui/common/FastRecyclerView;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# static fields
.field public static final synthetic q:I


# instance fields
.field public coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public j:Z

.field public k:F

.field public l:I

.field public final m:Ljava/lang/String;

.field public n:Lkotlinx/coroutines/Job;

.field public o:Z

.field public p:Z

.field public preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "ApplistFastRecyclerView"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->e:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getTag()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->h:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->l:I

    const-string p1, "apps_sync_on_guide"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->m:Ljava/lang/String;

    return-void
.end method

.method private final getAppsPageSpacing()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    const/4 p0, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    return p0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getNeedToShowPageIndicator()Z
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getSupportWorkTabLandscape()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->o:Z

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private final getStatusBarHeight()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lha/q;->c()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p0

    if-eqz p0, :cond_0

    iget p0, p0, Landroid/graphics/Insets;->top:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getSupportWorkTabLandscape()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_4

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "context"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->K(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_3

    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    return p0

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method


# virtual methods
.method public final announcePageInfo(ZZ)V
    .locals 4

    new-instance p2, Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Lcom/honeyspace/ui/common/AnnounceResources;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getPageCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const/4 v3, -0x1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {p2, v0, v2, v1, v3}, Lcom/honeyspace/ui/common/AnnounceResources;->getPageInfo(IIII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final c(I)Lka/d;
    .locals 2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v0, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object v1

    :cond_2
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter.CellLayoutHolder"

    invoke-static {v1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lka/d;

    return-object v1
.end method

.method public final createPortraitPagedViewHandler()Lcom/honeyspace/ui/common/PortraitPagedViewHandler;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/PortraitPagedViewHandlerWithInset;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/PortraitPagedViewHandlerWithInset;-><init>()V

    return-object p0
.end method

.method public final createSyncOnGuide()V
    .locals 2

    invoke-super {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->createSyncOnGuide()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->changeSyncOnGuideVisibility(I)V

    :cond_0
    return-void

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final createViewHolder(IZ)Landroidx/recyclerview/widget/t2;
    .locals 5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2, p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter.CellLayoutHolder"

    invoke-static {p2, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lka/d;

    iget-object v2, p2, Lka/d;->e:Lga/a;

    invoke-virtual {v2}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    invoke-virtual {p0, v2, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->addView(Landroid/view/View;I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, p2, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->addPage(Landroidx/recyclerview/widget/t2;I)V

    :cond_1
    iget-object v2, p2, Lka/d;->e:Lga/a;

    iget-object v3, v2, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    iget v4, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->k:F

    invoke-virtual {v3, v4, v1}, Lcom/honeyspace/ui/common/CellLayout;->setBackgroundAlpha(FZ)Lmm/n;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_4

    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isVisibleScreen(I)Z

    move-result p0

    if-eqz p0, :cond_2

    const/high16 p0, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    iget-object p1, v2, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {p1, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_3
    return-object p2

    :cond_4
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method

.method public final d(FZ)V
    .locals 7

    iput p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->k:F

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->c(I)Lka/d;

    move-result-object v3

    if-eqz v3, :cond_1

    iget-object v3, v3, Lka/d;->e:Lga/a;

    if-eqz v3, :cond_1

    iget-object v3, v3, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    if-eqz v3, :cond_1

    if-eqz p2, :cond_0

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->isVisibleScreen(I)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    goto :goto_1

    :cond_0
    move v4, p1

    :goto_1
    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static {v3, v4, v1, v5, v6}, Lcom/honeyspace/ui/common/CellLayout;->setBackgroundAlpha$default(Lcom/honeyspace/ui/common/CellLayout;FZILjava/lang/Object;)Lmm/n;

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v3, :cond_2

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->p:Z

    goto :goto_3

    :cond_2
    :goto_1
    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_4

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-eqz v0, :cond_6

    iput-boolean v3, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->o:Z

    goto :goto_3

    :cond_4
    :goto_2
    if-nez v1, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-nez v1, :cond_6

    iput-boolean v2, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->o:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getNeedToShowPageIndicator()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v1

    if-eqz v1, :cond_6

    iput-boolean v3, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->p:Z

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_6

    invoke-static {v1, v0, v3, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_6
    :goto_3
    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public getAllowExtraTranslationX()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getAvailableHeightForSyncOnGuide()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lha/q;->p:Lha/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lha/n;->d()I

    move-result v1

    iget v2, v0, Lha/n;->c:I

    sub-int/2addr v2, v1

    invoke-virtual {v0}, Lha/n;->b()I

    move-result v0

    sub-int/2addr v2, v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getStatusBarHeight()I

    move-result p0

    sub-int/2addr v2, p0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0

    :cond_2
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public getAvailableWidthForSyncOnGuide()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lha/q;->p:Lha/n;

    if-eqz p0, :cond_0

    iget p0, p0, Lha/n;->b:I

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "coverSyncHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->c(I)Lka/d;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Lka/d;->e:Lga/a;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getFrViewTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->h:Ljava/lang/String;

    return-object p0
.end method

.method public getPageSpacingForSyncOnGuide()I
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getAppsPageSpacing()I

    move-result p0

    return p0
.end method

.method public final getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "preferenceDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getShowPageIndicatorJob()Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public getSupportLoopPage()Z
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getHomeUp()Lcom/honeyspace/sdk/source/HomeUpDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource;->getPageLooping()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/HomeUpDataSource$PageLoopingData;->getEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_2

    const/4 v1, 0x0

    const-string v2, "viewModel"

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->u0:Z

    if-nez p0, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public getSyncOnGuideCountKey()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->m:Ljava/lang/String;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public getTopMarginForSyncOnGuide()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A:Lha/q;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lha/q;->p:Lha/n;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lha/n;->d()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getStatusBarHeight()I

    move-result p0

    add-int/2addr v0, p0

    return v0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final bridge synthetic getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->c(I)Lka/d;

    move-result-object p0

    return-object p0
.end method

.method public final insertNavigatePageEventLog(Z)V
    .locals 10

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {p0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "204"

    goto :goto_0

    :cond_0
    const-string p0, "201"

    :goto_0
    move-object v2, p0

    const-string v3, "1004"

    if-eqz p1, :cond_1

    const-wide/16 p0, 0x1

    goto :goto_1

    :cond_1
    const-wide/16 p0, 0x0

    :goto_1
    move-wide v4, p0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x30

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_2
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final isGridState()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v0, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_0
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final measureChild(Landroid/view/View;II)V
    .locals 0

    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->measureChild(Landroid/view/View;II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->setLayout()V

    return-void
.end method

.method public final needToResetTranslationX()Z
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getTranslationX()F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :cond_0
    const/4 p0, 0x0

    invoke-static {v1, p0}, Lgi/k;->c(Ljava/lang/Float;F)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2

    :cond_2
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final needToSyncOnGuide(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_1

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k1:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->needToSyncOnGuide(Landroid/content/Context;)Z

    move-result p0

    :goto_0
    return p0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getAction()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    const/4 v4, 0x1

    const/4 v5, -0x1

    const-string v6, "viewModel"

    const/4 v7, 0x0

    if-nez v3, :cond_1

    goto :goto_3

    :cond_1
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-ne v8, v4, :cond_6

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_26

    instance-of v3, v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v3, :cond_5

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    const-string v1, "ACTION_DRAG_STARTED"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result v1

    if-eqz v1, :cond_3

    iput-boolean v4, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->j:Z

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v1

    invoke-virtual {v1, v4, v7}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateEmptyPage(ZZ)V

    invoke-virtual {v0, v5}, Lcom/honeyspace/ui/common/FastRecyclerView;->bindEmptyViewHolder(I)V

    goto :goto_1

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v1

    iput v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->l:I

    :goto_1
    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->showHintPages(Z)V

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->setDragging(Z)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v4}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->d(FZ)V

    return v4

    :cond_4
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_2
    const-string v1, "not valid type"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v7

    :cond_6
    :goto_3
    const/4 v8, 0x2

    if-nez v3, :cond_7

    goto :goto_4

    :cond_7
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    if-ne v9, v8, :cond_8

    goto :goto_5

    :cond_8
    :goto_4
    if-nez v3, :cond_9

    goto :goto_6

    :cond_9
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v9

    const/4 v10, 0x3

    if-ne v9, v10, :cond_a

    :goto_5
    move v9, v4

    goto :goto_7

    :cond_a
    :goto_6
    move v9, v7

    :goto_7
    if-eqz v9, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isDragging()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v2

    if-eqz v2, :cond_27

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getX()F

    move-result v6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v9

    div-int/2addr v9, v8

    int-to-float v9, v9

    cmpg-float v6, v6, v9

    if-gez v6, :cond_b

    goto :goto_8

    :cond_b
    add-int/lit8 v3, v3, 0x1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v6

    add-int/2addr v5, v6

    if-le v3, v5, :cond_d

    move v3, v5

    goto :goto_8

    :cond_c
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v3

    :cond_d
    :goto_8
    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->getViewHolder(I)Landroidx/recyclerview/widget/t2;

    move-result-object v2

    if-eqz v2, :cond_27

    check-cast v2, Lka/d;

    iget-object v2, v2, Lka/d;->e:Lga/a;

    iget-object v2, v2, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    new-array v3, v8, [I

    invoke-virtual {v2, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    new-array v5, v8, [I

    invoke-virtual {v0, v5}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v0, Landroid/graphics/Point;

    aget v6, v3, v7

    aget v7, v5, v7

    sub-int/2addr v6, v7

    aget v3, v3, v4

    aget v5, v5, v4

    sub-int/2addr v3, v5

    invoke-direct {v0, v6, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v2, v1, v0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;->onDrag(Landroid/view/DragEvent;Landroid/graphics/Point;)V

    goto/16 :goto_11

    :cond_e
    if-nez v3, :cond_f

    goto :goto_a

    :cond_f
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x5

    if-ne v8, v9, :cond_15

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getSupportWorkTabLandscape()Z

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_11

    :cond_10
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_11

    invoke-static {v1, v2, v4, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_11
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_14

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->R0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_13

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y0()V

    goto :goto_9

    :cond_12
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_13
    :goto_9
    invoke-static/range {p0 .. p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lka/c0;

    invoke-direct {v10, v0, v2}, Lka/c0;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    goto/16 :goto_11

    :cond_14
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_15
    :goto_a
    if-nez v3, :cond_16

    goto :goto_b

    :cond_16
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    const/4 v9, 0x6

    if-ne v8, v9, :cond_17

    goto/16 :goto_11

    :cond_17
    :goto_b
    if-nez v3, :cond_18

    goto/16 :goto_10

    :cond_18
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v8, 0x4

    if-ne v3, v8, :cond_26

    const-string v3, "ACTION_DRAG_ENDED"

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/FastRecyclerView;->hideHintPages(Z)V

    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/common/FastRecyclerView;->setDragging(Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v3

    const-string v8, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.presentation.AppListFastRecyclerViewAdapter"

    invoke-static {v3, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lka/q;

    invoke-virtual/range {p2 .. p2}, Landroid/view/DragEvent;->getLocalState()Ljava/lang/Object;

    move-result-object v1

    const-string v8, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo"

    invoke-static {v1, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragInfo;

    iget-object v8, v3, Lka/q;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->N()Ljava/util/ArrayList;

    move-result-object v9

    invoke-static {v9}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object v9

    invoke-virtual {v3, v9}, Lka/q;->t(Ljava/util/List;)V

    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->z()Z

    move-result v9

    if-nez v9, :cond_1a

    iget-object v9, v3, Lka/q;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v9

    sget-object v10, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq v9, v10, :cond_19

    goto :goto_c

    :cond_19
    move v9, v7

    goto :goto_d

    :cond_1a
    :goto_c
    move v9, v4

    :goto_d
    iget v10, v8, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "endDrag: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v3, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v10, v8, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    if-eq v10, v4, :cond_1c

    if-eqz v9, :cond_1c

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    xor-int/2addr v9, v4

    if-eqz v9, :cond_1b

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v9

    invoke-interface {v9, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v9

    if-eqz v9, :cond_1b

    sget-object v10, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v10, v9}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v9

    if-eqz v9, :cond_1b

    invoke-interface {v9}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_1b
    iget-object v10, v3, Lka/q;->l:Lkotlinx/coroutines/CoroutineScope;

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lka/g;

    invoke-direct {v13, v1, v3, v2}, Lka/g;-><init>(Lcom/honeyspace/ui/common/drag/DragInfo;Lka/q;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1c
    iput v7, v8, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->p0:I

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v1

    sub-int/2addr v1, v4

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v3, v1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    if-eqz v3, :cond_1d

    check-cast v1, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayoutContainer;

    goto :goto_e

    :cond_1d
    move-object v1, v2

    :goto_e
    if-eqz v1, :cond_22

    invoke-virtual {v1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_22

    iput-boolean v7, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->j:Z

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-nez v3, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v3

    if-eqz v3, :cond_1e

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v8

    sub-int/2addr v8, v4

    invoke-virtual {v3, v8}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->removePage(I)V

    :cond_1e
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->removeView(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v3

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "removeExtraEmptyPage getNextPage() ="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", pageCount ="

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v1

    invoke-virtual {v1, v7, v7}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateEmptyPage(ZZ)V

    goto :goto_f

    :cond_1f
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v1

    invoke-virtual {v1, v7, v4}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateEmptyPage(ZZ)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateSyncOnGuideAfterPagedAdded()V

    :goto_f
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v3

    if-le v3, v4, :cond_20

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v8

    rem-int/2addr v3, v8

    if-nez v3, :cond_20

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v8

    rem-int/2addr v3, v8

    if-eqz v3, :cond_20

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v3

    div-int/2addr v1, v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v3

    mul-int/2addr v1, v3

    :cond_20
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v8

    const-string v9, "adjustCurrentPage() getNextPage: "

    const-string v10, ", pageCount: "

    const-string v11, ", toPage: "

    invoke-static {v9, v3, v10, v8, v11}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl()Z

    move-result v3

    if-nez v3, :cond_21

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v8

    if-ge v3, v8, :cond_21

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v3

    if-eq v3, v1, :cond_22

    :cond_21
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->setCurrentPage(I)V

    :cond_22
    const/4 v1, 0x0

    invoke-virtual {v0, v1, v4}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->d(FZ)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->updateSyncOnGuideCount()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolledInDragState()Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    const-string v1, "context"

    invoke-static {v9, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "201"

    const-string v11, "1066"

    const-wide/16 v12, 0x0

    const-string v14, "2"

    const/4 v15, 0x0

    const/16 v16, 0x28

    const/16 v17, 0x0

    invoke-static/range {v8 .. v17}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_23
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v1, :cond_25

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result v1

    if-nez v1, :cond_24

    iget v1, v0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->l:I

    if-eq v1, v5, :cond_24

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    :cond_24
    invoke-virtual {v0, v7}, Lcom/honeyspace/ui/common/FastRecyclerView;->setScrolledInDragState(Z)V

    goto :goto_11

    :cond_25
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_26
    :goto_10
    move v4, v7

    :cond_27
    :goto_11
    return v4
.end method

.method public final onEndPageScrolling()V
    .locals 9

    invoke-super {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->onEndPageScrolling()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getNeedToShowPageIndicator()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->p:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lka/a0;

    invoke-direct {v6, p0, v1}, Lka/a0;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method

.method public final onStartPageScrolling()V
    .locals 3

    invoke-super {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->onStartPageScrolling()V

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getNeedToShowPageIndicator()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->p:Z

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->y0()V

    goto :goto_0

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    return-void
.end method

.method public final postResetOverScroll()V
    .locals 8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->cancelOverScrollEndJob()V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Grid;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Grid;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lka/b0;

    invoke-direct {v5, p0, v1}, Lka/b0;-><init>(Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setOverScrollEndJob(Lkotlinx/coroutines/Job;)V

    return-void

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final removeView(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->j:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateEmptyPage(ZZ)V

    iput-boolean v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->j:Z

    :cond_0
    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public final removeViewAt(I)V
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->j:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateEmptyPage(ZZ)V

    iput-boolean v1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->j:Z

    :cond_0
    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->removeViewAt(I)V

    return-void
.end method

.method public final setChildLayoutInMultiCellLayout(Landroid/view/View;IIIII)V
    .locals 5

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    mul-int/2addr v2, v1

    sub-int/2addr v0, v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v1

    div-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    add-int/2addr v1, p2

    mul-int v2, p3, v0

    add-int/2addr v2, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v3

    add-int/2addr v3, p4

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v4

    div-int/2addr v3, v4

    mul-int/2addr v3, v1

    add-int/2addr v3, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, p5

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p5

    iget p5, p5, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, p5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p5

    add-int/2addr p5, p2

    add-int/lit8 p3, p3, 0x1

    mul-int/2addr p3, v0

    add-int/2addr p3, p5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result p5

    add-int/2addr p5, p4

    add-int/lit8 p5, p5, -0x1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result p4

    div-int/2addr p5, p4

    mul-int/2addr p5, p2

    add-int/2addr p5, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    sub-int/2addr p6, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p6, p0

    invoke-virtual {p1, v3, v1, p5, p6}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public final setChildLayoutInSingleCellLayout(Landroid/view/View;IIIII)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v1

    add-int/2addr v1, p3

    mul-int/2addr p2, v0

    add-int/2addr v1, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p3

    iget p3, p3, Landroid/graphics/Rect;->left:I

    add-int/2addr v1, p3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result p3

    add-int/2addr p3, p4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p4

    iget p4, p4, Landroid/graphics/Rect;->top:I

    add-int/2addr p3, p4

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p4

    sub-int/2addr p5, p4

    add-int/2addr p5, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr p5, p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result p2

    sub-int/2addr p6, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr p6, p0

    invoke-virtual {p1, v1, p3, p5, p6}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public final setChildMeasure(II)V
    .locals 4

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v2

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v3

    if-eqz v0, :cond_4

    if-nez v2, :cond_0

    goto :goto_2

    :cond_0
    if-lez v1, :cond_3

    if-gtz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->left:I

    sub-int p1, v1, p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Rect;->right:I

    sub-int/2addr p1, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result p2

    div-int/2addr p1, p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSupportCoverSyncPage()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getVisibleCount()I

    move-result v0

    div-int/2addr p2, v0

    goto :goto_0

    :cond_2
    const/4 p2, 0x0

    :goto_0
    add-int/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    sub-int v0, v3, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getInsets()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v0, v2

    invoke-static {v0, p2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewGroup;->measureChildren(II)V

    invoke-virtual {p0, v1, v3}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void

    :cond_3
    :goto_1
    invoke-super {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->setChildMeasure(II)V

    return-void

    :cond_4
    :goto_2
    invoke-super {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->setChildMeasure(II)V

    return-void
.end method

.method public final setCoverSyncHelper(Lcom/honeyspace/common/utils/CoverSyncHelper;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    return-void
.end method

.method public final setLayout()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->getAppsPageSpacing()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setPageSpacing(I)V

    return-void
.end method

.method public final setPreferenceDataSource(Lcom/honeyspace/sdk/source/PreferenceDataSource;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-void
.end method

.method public final setShowPageIndicatorJob(Lkotlinx/coroutines/Job;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->n:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public setSupportLoopPage(Z)V
    .locals 0

    return-void
.end method

.method public final setup(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " - visibility:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", alpha:"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final updateCellLayoutAlphaInSelectMode(II)V
    .locals 6

    .line 6
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    const-string v1, "updateCellLayoutAlphaInSelectMode() pageCount: "

    const-string v2, ", from: "

    const-string v3, ", to: "

    .line 7
    invoke-static {v1, v0, v2, p1, v3}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 8
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 9
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_4

    .line 10
    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->c(I)Lka/d;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, v3, Lka/d;->e:Lga/a;

    if-eqz v3, :cond_0

    iget-object v3, v3, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    if-nez v3, :cond_1

    goto :goto_4

    .line 11
    :cond_1
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v5

    if-gt v2, v5, :cond_2

    if-gt v4, v2, :cond_2

    const/4 v4, 0x1

    goto :goto_2

    :cond_2
    move v4, v1

    :goto_2
    if-eqz v4, :cond_3

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    .line 12
    :goto_3
    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final updateCellLayoutAlphaInSelectMode(Z)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateCellLayoutAlphaInSelectMode() pageCount: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 3
    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->c(I)Lka/d;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, v2, Lka/d;->e:Lga/a;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    if-nez v2, :cond_1

    goto :goto_4

    :cond_1
    if-nez p1, :cond_3

    .line 4
    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isVisibleScreen(I)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/high16 v3, 0x3f800000    # 1.0f

    .line 5
    :goto_3
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method public final updateDragPageBackgroundAlpha(II)V
    .locals 5

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->c(I)Lka/d;

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const-string v3, "it.binding.cellLayout"

    if-eqz p1, :cond_0

    iget-object p1, p1, Lka/d;->e:Lga/a;

    iget-object p1, p1, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-static {p1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p1, v4, v2, v1, v0}, Lcom/honeyspace/ui/common/CellLayout;->setBackgroundAlpha$default(Lcom/honeyspace/ui/common/CellLayout;FZILjava/lang/Object;)Lmm/n;

    :cond_0
    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->c(I)Lka/d;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object p0, p0, Lka/d;->e:Lga/a;

    iget-object p0, p0, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p0, p1, v2, v1, v0}, Lcom/honeyspace/ui/common/CellLayout;->setBackgroundAlpha$default(Lcom/honeyspace/ui/common/CellLayout;FZILjava/lang/Object;)Lmm/n;

    :cond_1
    return-void
.end method

.method public final updateScrollingInDragState()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistFastRecyclerView;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setScrolledInDragState(Z)V

    :cond_0
    return-void

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
