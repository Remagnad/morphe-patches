.class public Lcom/honeyspace/ui/common/FastRecyclerViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;
    }
.end annotation


# instance fields
.field private _currentPage:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _defaultRank:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private _emptyPage:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private final _indicatorA11y:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _indicatorAlpha:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final _isPreview:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _loading:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _movePage:Landroidx/lifecycle/MutableLiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/MutableLiveData<",
            "Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;",
            ">;"
        }
    .end annotation
.end field

.field private _nextPage:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private _pageCount:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _showMinusOnePage:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _state:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private currentPage:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private currentPageForSync:I

.field private defaultRank:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private emptyPage:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

.field private indicatorA11y:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private indicatorAlpha:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private isPreview:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private loading:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final movePage:Landroidx/lifecycle/LiveData;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/lifecycle/LiveData<",
            "Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;",
            ">;"
        }
    .end annotation
.end field

.field private nextPage:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private pageCount:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private pageSnapAnimationDuration:I

.field private showMinusOnePage:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final state:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final updateCoverSetting$delegate:Lmm/d;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneyScreenManager;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 6
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "preference"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p4, "FastRecyclerViewModel"

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->tag:Ljava/lang/String;

    const/4 p4, 0x0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_currentPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPage:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_nextPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->nextPage:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_pageCount:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->pageCount:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Lmm/f;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-direct {v1, v2, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_emptyPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->emptyPage:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    new-instance v3, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct {v3, p4, p4, v4, v5}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;-><init>(IIILkotlin/jvm/internal/f;)V

    invoke-direct {v1, v3}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_movePage:Landroidx/lifecycle/MutableLiveData;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->movePage:Landroidx/lifecycle/LiveData;

    const/4 p4, -0x1

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-static {p4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->state:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {p4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_defaultRank:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->defaultRank:Lkotlinx/coroutines/flow/StateFlow;

    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_loading:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->loading:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_showMinusOnePage:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->showMinusOnePage:Lkotlinx/coroutines/flow/StateFlow;

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p4

    invoke-static {p4}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_indicatorAlpha:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->indicatorAlpha:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_indicatorA11y:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->indicatorA11y:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p4

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_isPreview:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p4, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPreview:Lkotlinx/coroutines/flow/StateFlow;

    new-instance p4, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;

    invoke-direct {p4, p2, p0, p3}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$updateCoverSetting$2;-><init>(Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lcom/honeyspace/common/utils/CoverSyncHelper;)V

    invoke-static {p4}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCoverSetting$delegate:Lmm/d;

    if-nez p5, :cond_0

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p5

    :cond_0
    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    new-instance p4, Lcom/honeyspace/ui/common/FastRecyclerViewModel$special$$inlined$filterNot$1;

    invoke-direct {p4, p2, p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$special$$inlined$filterNot$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    new-instance p2, Lcom/honeyspace/ui/common/FastRecyclerViewModel$2;

    invoke-direct {p2, p0, v5}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$2;-><init>(Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {p4, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    invoke-static {p2, p5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultCoverHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p2, Lcom/honeyspace/ui/common/FastRecyclerViewModel$special$$inlined$filter$1;

    invoke-direct {p2, p1, p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$special$$inlined$filter$1;-><init>(Lkotlinx/coroutines/flow/Flow;Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    new-instance p1, Lcom/honeyspace/ui/common/FastRecyclerViewModel$4;

    invoke-direct {p1, p0, v5}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$4;-><init>(Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, p1}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-static {p1, p5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPage:Lkotlinx/coroutines/flow/StateFlow;

    new-instance p2, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;

    invoke-direct {p2, p0, p3, v5}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$5;-><init>(Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lcom/honeyspace/common/utils/CoverSyncHelper;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string p1, "created()"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getCurrentPageForSync$p(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPageForSync:I

    return p0
.end method

.method public static final synthetic access$get_defaultRank$p(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_defaultRank:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$setCurrentPageForSync$p(Lcom/honeyspace/ui/common/FastRecyclerViewModel;I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPageForSync:I

    return-void
.end method

.method public static synthetic moveToPage$default(Lcom/honeyspace/ui/common/FastRecyclerViewModel;IIILjava/lang/Object;)V
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    iget p2, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->pageSnapAnimationDuration:I

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->moveToPage(II)V

    return-void

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: moveToPage"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final clearAppTransition()V
    .locals 1

    const-string v0, "clearAppTransition in frvModel"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->honeyScreenManager:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->clearAppTransition()V

    return-void
.end method

.method public final getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPage:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getDefaultRank()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->defaultRank:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getEmptyPage()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lmm/f;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->emptyPage:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getIndicatorA11y()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->indicatorA11y:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getIndicatorAlpha()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->indicatorAlpha:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getLoading()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->loading:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getMovePage()Landroidx/lifecycle/LiveData;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/lifecycle/LiveData<",
            "Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->movePage:Landroidx/lifecycle/LiveData;

    return-object p0
.end method

.method public final getNextPage()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->nextPage:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getPageCount()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->pageCount:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getPageRangeCenterOnScreen()Lan/c;
    .locals 2

    new-instance v0, Lan/c;

    iget-object v1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPage:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPageForSync:I

    invoke-direct {v0, v1, p0}, Lan/c;-><init>(II)V

    return-object v0
.end method

.method public final getPageSnapAnimationDuration()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->pageSnapAnimationDuration:I

    return p0
.end method

.method public final getShowMinusOnePage()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->showMinusOnePage:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getState()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->state:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getUpdateCoverSetting()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->updateCoverSetting$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public final isPageCenterOnScreen(I)Z
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getPageRangeCenterOnScreen()Lan/c;

    move-result-object p0

    invoke-virtual {p0, p1}, Lan/c;->v(I)Z

    move-result p0

    return p0
.end method

.method public final isPreview()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPreview:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final loadComplete()V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_loading:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final moveToPage(II)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "moveToPage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_movePage:Landroidx/lifecycle/MutableLiveData;

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    invoke-direct {v0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;-><init>(II)V

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final moveToPageImmediately(I)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "moveToPageImmediately "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_movePage:Landroidx/lifecycle/MutableLiveData;

    new-instance v0, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, p1, v3, v1, v2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel$PageMoveInfo;-><init>(IIILkotlin/jvm/internal/f;)V

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setCurrentPage(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->currentPage:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setDefaultRank(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->defaultRank:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setEmptyPage(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lmm/f;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->emptyPage:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setIndicatorA11y(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->indicatorA11y:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setIndicatorAlpha(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Float;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->indicatorAlpha:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setLoading(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->loading:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setNextPage(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->nextPage:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setPageCount(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->pageCount:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setPageSnapAnimationDuration(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->pageSnapAnimationDuration:I

    return-void
.end method

.method public final setPreview(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->isPreview:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setPreview(Z)V
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_isPreview:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final setShowMinusOnePage(Lkotlinx/coroutines/flow/StateFlow;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->showMinusOnePage:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public final setState(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setState "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_state:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public updateCurrentPage(I)V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_currentPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateCurrentPage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_currentPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final updateEmptyPage(ZZ)V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_emptyPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmm/f;

    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_emptyPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v0, Lmm/f;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {v0, p1, p2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final updateIndicatorAccessibility(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_indicatorA11y:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final updateIndicatorAlpha(F)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_indicatorAlpha:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final updateMinusOnePage(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_showMinusOnePage:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final updateNextPage(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateNextPage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_nextPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final updatePageCount(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updatePageCount "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->_pageCount:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method
