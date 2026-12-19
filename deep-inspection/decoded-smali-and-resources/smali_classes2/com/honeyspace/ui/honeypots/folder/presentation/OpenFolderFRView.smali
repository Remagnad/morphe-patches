.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;
.super Lcom/honeyspace/ui/common/FastRecyclerView;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# instance fields
.field public final e:Ljava/lang/String;

.field public final h:Ljava/lang/String;

.field public i:I

.field public j:I

.field public k:Lkotlinx/coroutines/Job;

.field public l:Lkotlinx/coroutines/Job;

.field public m:Lhb/i0;

.field public n:Lum/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "OpenFolderFRView"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->e:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->getTag()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->h:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->i:I

    iput p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->j:I

    sget-object p1, Lf9/y1;->u:Lf9/y1;

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->n:Lum/a;

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method

.method public static final synthetic c(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;)Lkotlinx/coroutines/Job;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->getScrollPauseJob()Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final getCanDragToLeftPage()Z
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    sub-int/2addr p0, v3

    if-ge v0, p0, :cond_1

    goto :goto_0

    :cond_0
    if-lez v0, :cond_1

    :goto_0
    move v2, v3

    :cond_1
    return v2
.end method

.method private final getCanDragToRightPage()Z
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_0

    if-lez v0, :cond_1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    sub-int/2addr p0, v3

    if-ge v0, p0, :cond_1

    :goto_0
    move v2, v3

    :cond_1
    return v2
.end method

.method private final getScrollJob()Lkotlinx/coroutines/Job;
    .locals 6

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Leb/y1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Leb/y1;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final getScrollPauseJob()Lkotlinx/coroutines/Job;
    .locals 6

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Leb/z1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Leb/z1;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final announcePageInfo(ZZ)V
    .locals 2

    new-instance p1, Lcom/honeyspace/ui/common/AnnounceResources;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p1, p2}, Lcom/honeyspace/ui/common/AnnounceResources;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getPageCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    const/4 v1, -0x1

    invoke-virtual {p1, p2, v0, v1, v1}, Lcom/honeyspace/ui/common/AnnounceResources;->getPageInfo(IIII)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final createViewHolder(IZ)Landroidx/recyclerview/widget/t2;
    .locals 3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "createViewHolder "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object p2

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p2, p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRViewAdapter.CellLayoutHolder"

    invoke-static {p2, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Leb/e2;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p2, Leb/e2;->e:Lbb/i;

    move-object v2, v1

    check-cast v2, Lbb/j;

    iput-object v0, v2, Lbb/i;->j:Ljava/lang/Integer;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p2, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->addPage(Landroidx/recyclerview/widget/t2;I)V

    :cond_1
    iget-object p1, v1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->n:Lum/a;

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->setCancelCloseFolderOperation(Lum/a;)V

    return-object p2
.end method

.method public final d()V
    .locals 2

    const-string v0, "clearScrollHint()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/OverScroller;->isFinished()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/OverScroller;->abortAnimation()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final e(I)Leb/e2;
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
    const-string p0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRViewAdapter.CellLayoutHolder"

    invoke-static {v1, p0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Leb/e2;

    return-object v1
.end method

.method public final f(I)V
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "checkScrollHint() direction: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->i:I

    if-eq v0, p1, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "showScrollHint() direction: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez p1, :cond_0

    const v0, -0x4270a3d7    # -0.07f

    goto :goto_0

    :cond_0
    const v0, 0x3d8f5c29    # 0.07f

    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v0, v1

    float-to-int v0, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScrollForPage(I)I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    sub-int/2addr v1, v0

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getScroller()Lcom/honeyspace/ui/common/util/OverScroller;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    const/16 v3, 0x1f4

    invoke-virtual {v0, v2, v1, v3}, Lcom/honeyspace/ui/common/util/OverScroller;->startScroll(III)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_1
    iput p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->i:I

    :cond_2
    return-void
.end method

.method public getAllowOverScroll()Z
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result p0

    const/4 v0, 0x1

    if-le p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final getChildGap(II)I
    .locals 0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result p0

    add-int/2addr p0, p1

    return p0
.end method

.method public final getCurrentCellLayout(I)Lcom/honeyspace/ui/common/CellLayout;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->e(I)Leb/e2;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object p0, p0, Leb/e2;->e:Lbb/i;

    if-eqz p0, :cond_0

    iget-object p0, p0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public getFrViewTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->h:Ljava/lang/String;

    return-object p0
.end method

.method public getSupportCoverSyncPage()Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final bridge synthetic getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->e(I)Leb/e2;

    move-result-object p0

    return-object p0
.end method

.method public final insertNavigatePageEventLog(Z)V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    const/4 v1, 0x0

    const-string v2, "folderViewModel"

    if-eqz v0, :cond_8

    iget-object v0, v0, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v0

    if-ne v0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v4

    :goto_0
    if-eqz v3, :cond_1

    const-string v0, "304"

    goto :goto_2

    :cond_1
    const-string v0, "301"

    goto :goto_2

    :cond_2
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v0

    if-ne v0, v3, :cond_4

    goto :goto_1

    :cond_4
    move v3, v4

    :goto_1
    if-eqz v3, :cond_5

    const-string v0, "404"

    goto :goto_2

    :cond_5
    const-string v0, "401"

    :goto_2
    move-object v3, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string p0, "context"

    invoke-static {v2, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "1004"

    if-eqz p1, :cond_6

    const-wide/16 p0, 0x1

    goto :goto_3

    :cond_6
    const-wide/16 p0, 0x0

    :goto_3
    move-wide v5, p0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x30

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void

    :cond_7
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 13

    const/4 p1, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, p1

    :goto_0
    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "folderViewModel"

    if-nez v0, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_7

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    if-eqz v0, :cond_6

    iget-object v0, v0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_2

    sget-object v4, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-ne v0, v1, :cond_2

    move v0, v1

    goto :goto_1

    :cond_2
    move v0, v2

    :goto_1
    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    if-eqz v0, :cond_3

    invoke-virtual {v0, p2}, Lhb/i0;->q1(Landroid/view/DragEvent;)V

    goto :goto_2

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    if-eqz v0, :cond_5

    iget-object p1, v0, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p1, :cond_d

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "ACTION_DROP "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getFrViewModel()Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    move-result-object v0

    const/4 v3, 0x2

    new-array v3, v3, [I

    invoke-virtual {p0, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v4

    aget v2, v3, v2

    int-to-float v2, v2

    add-float/2addr v4, v2

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result p2

    aget v2, v3, v1

    int-to-float v2, v2

    add-float/2addr p2, v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->e(I)Leb/e2;

    move-result-object p0

    if-eqz p0, :cond_d

    iget-object p0, p0, Leb/e2;->e:Lbb/i;

    if-eqz p0, :cond_d

    iget-object p0, p0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    if-eqz p0, :cond_d

    sget v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->p:I

    invoke-virtual {p0, p1, v4, p2, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->e(Lcom/honeyspace/ui/common/drag/DragInfo;FFZ)Lmm/n;

    goto :goto_7

    :cond_5
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_6
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_3
    if-nez v0, :cond_8

    goto :goto_7

    :cond_8
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const/4 v0, 0x4

    if-ne p2, v0, :cond_d

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolledInDragState()Z

    move-result p2

    if-eqz p2, :cond_c

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    if-eqz p2, :cond_b

    iget-object p1, p2, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    sget-object p2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p1, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string p2, "context"

    invoke-static {v4, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz p1, :cond_9

    const-string p2, "301"

    goto :goto_4

    :cond_9
    const-string p2, "401"

    :goto_4
    move-object v5, p2

    const-string v6, "1066"

    const-wide/16 v7, 0x0

    if-eqz p1, :cond_a

    const-string p1, "3"

    goto :goto_5

    :cond_a
    const-string p1, "4"

    :goto_5
    move-object v9, p1

    const/4 v10, 0x0

    const/16 v11, 0x28

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_6

    :cond_b
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p1

    :cond_c
    :goto_6
    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView;->setScrolledInDragState(Z)V

    :cond_d
    :goto_7
    return v1
.end method

.method public final setCancelCloseFolderOperation(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "operation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->n:Lum/a;

    return-void
.end method

.method public final showScrollHintOnDragOver(FLcom/honeyspace/ui/common/CellLayout;)V
    .locals 5

    const-string v0, "cellLayout"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->l:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v0

    if-ne v0, v2, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez v0, :cond_c

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v3, 0x2

    if-ge v0, v3, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    sub-int/2addr v0, v3

    sub-int/2addr v0, v2

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    :goto_1
    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v4

    add-int/2addr v4, v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v3

    add-int/2addr v3, v4

    mul-int/2addr v3, v0

    invoke-virtual {p2}, Landroid/view/View;->getLeft()I

    move-result v0

    sub-int/2addr v0, v3

    invoke-virtual {p2}, Landroid/view/View;->getRight()I

    move-result v4

    sub-int/2addr v4, v3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result p2

    int-to-float p2, p2

    const v3, 0x3e99999a    # 0.3f

    mul-float/2addr p2, v3

    int-to-float v0, v0

    add-float/2addr v0, p2

    cmpg-float v0, p1, v0

    if-gez v0, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    int-to-float v3, v4

    sub-float/2addr v3, p2

    cmpl-float p1, p1, v3

    if-lez p1, :cond_4

    move p1, v2

    goto :goto_3

    :cond_4
    move p1, v1

    :goto_3
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->getCanDragToLeftPage()Z

    move-result p2

    const/4 v3, 0x0

    if-eqz p2, :cond_7

    if-eqz v0, :cond_7

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->f(I)V

    iget p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->j:I

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_5

    invoke-static {p1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_5
    iput-object v3, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    :cond_6
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    if-nez p1, :cond_c

    iput v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->j:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->getScrollJob()Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_7
    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->getCanDragToRightPage()Z

    move-result p2

    if-eqz p2, :cond_a

    if-eqz p1, :cond_a

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->f(I)V

    iget p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->j:I

    if-eq p1, v2, :cond_9

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_8

    invoke-static {p1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_8
    iput-object v3, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    :cond_9
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    if-nez p1, :cond_c

    iput v2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->j:I

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->getScrollJob()Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    goto :goto_4

    :cond_a
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    if-eqz p1, :cond_b

    invoke-static {p1, v3, v2, v3}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_b
    iput-object v3, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->k:Lkotlinx/coroutines/Job;

    iget p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->i:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_c

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->d()V

    iput p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->i:I

    :cond_c
    :goto_4
    return-void
.end method

.method public final updateScrollingInDragState()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;->m:Lhb/i0;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lhb/i0;->N0()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->setScrolledInDragState(Z)V

    :cond_0
    return-void

    :cond_1
    const-string p0, "folderViewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
