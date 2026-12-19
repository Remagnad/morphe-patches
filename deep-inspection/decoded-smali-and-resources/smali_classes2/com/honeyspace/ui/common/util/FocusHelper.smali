.class public final Lcom/honeyspace/ui/common/util/FocusHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field private static final DEBUG:Z = false

.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/FocusHelper;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/FocusHelper;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/FocusHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

    const-string v0, "FocusHelper"

    sput-object v0, Lcom/honeyspace/ui/common/util/FocusHelper;->tag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;
    .locals 0

    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Landroid/view/ViewGroup;

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    check-cast p0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p0, p2

    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$getCellLayoutChildrenForIndex$lambda$4$$inlined$filterIsInstance$1;

    invoke-static {p0, p1}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    invoke-static {p0}, Lcn/m;->D0(Lcn/g;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout;

    return-object p0

    :cond_1
    return-object p2
.end method

.method private final getFirstFocusableIconInReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;
    .locals 8

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    const/4 v3, 0x1

    if-eqz p2, :cond_0

    const/4 v4, -0x1

    goto :goto_1

    :cond_0
    move v4, v3

    :goto_1
    if-eqz p2, :cond_1

    add-int/lit8 v5, p0, -0x1

    goto :goto_2

    :cond_1
    move v5, v1

    :goto_2
    if-ltz v5, :cond_2

    if-ge v5, p0, :cond_2

    move v6, v3

    goto :goto_3

    :cond_2
    move v6, v1

    :goto_3
    if-eqz v6, :cond_4

    invoke-virtual {p1, v5, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Landroid/view/View;->isFocusable()Z

    move-result v7

    if-eqz v7, :cond_3

    return-object v6

    :cond_3
    add-int/2addr v5, v4

    goto :goto_2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private final getFirstFocusableIconInReverseReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;
    .locals 7

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    const/4 v2, -0x1

    if-ge v2, v0, :cond_5

    if-eqz p2, :cond_0

    move v2, v1

    :cond_0
    const/4 v3, 0x0

    if-eqz p2, :cond_1

    move v4, v3

    goto :goto_1

    :cond_1
    add-int/lit8 v4, p0, -0x1

    :goto_1
    if-ltz v4, :cond_2

    if-ge v4, p0, :cond_2

    move v5, v1

    goto :goto_2

    :cond_2
    move v5, v3

    :goto_2
    if-eqz v5, :cond_4

    invoke-virtual {p1, v4, v0}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v5}, Landroid/view/View;->isFocusable()Z

    move-result v6

    if-eqz v6, :cond_3

    return-object v5

    :cond_3
    add-int/2addr v4, v2

    goto :goto_1

    :cond_4
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_5
    const/4 p0, 0x0

    return-object p0
.end method

.method private final getHomeView(Landroid/view/View;)Lcom/honeyspace/ui/common/ScreenView;
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    instance-of p1, p0, Lcom/honeyspace/ui/common/ScreenView;

    if-eqz p1, :cond_0

    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_0

    move-object p1, p0

    check-cast p1, Lcom/honeyspace/ui/common/ScreenView;

    invoke-interface {p1}, Lcom/honeyspace/ui/common/ScreenView;->isHomeScreenView()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private final getHotSeatPotView(Lcom/honeyspace/ui/common/ScreenView;)Landroid/view/ViewGroup;
    .locals 2

    instance-of p0, p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    check-cast p1, Landroid/view/ViewGroup;

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/ui/common/util/FocusHelper$getHotSeatPotView$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$getHotSeatPotView$$inlined$filterIsInstance$1;

    invoke-static {p0, p1}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    new-instance p1, Lcn/f;

    invoke-direct {p1, p0}, Lcn/f;-><init>(Lcn/g;)V

    :cond_0
    invoke-virtual {p1}, Lcn/f;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/ScreenView;

    invoke-interface {v1}, Lcom/honeyspace/ui/common/ScreenView;->isHotSeatPotView()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    :cond_2
    return-object v0
.end method

.method private final getMatrixForHandleIconKey(ILcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;)[[I
    .locals 0

    const/16 p0, 0x14

    if-ne p1, p0, :cond_0

    if-eqz p3, :cond_0

    sget-object p0, Lcom/honeyspace/ui/common/util/FocusLogic;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

    invoke-virtual {p0, p2, p3}, Lcom/honeyspace/ui/common/util/FocusLogic;->createSparseMatrixWithHotseat(Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;)[[I

    move-result-object p0

    return-object p0

    :cond_0
    sget-object p0, Lcom/honeyspace/ui/common/util/FocusLogic;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/util/FocusLogic;->createSparseMatrix(Lcom/honeyspace/ui/common/CellLayout;)[[I

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getMatrixForHandleIconKey$default(Lcom/honeyspace/ui/common/util/FocusHelper;ILcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;ILjava/lang/Object;)[[I
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/FocusHelper;->getMatrixForHandleIconKey(ILcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;)[[I

    move-result-object p0

    return-object p0
.end method

.method private final getWorkspacePotView(Lcom/honeyspace/ui/common/ScreenView;)Landroid/view/ViewGroup;
    .locals 2

    instance-of p0, p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    check-cast p1, Landroid/view/ViewGroup;

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/ui/common/util/FocusHelper$getWorkspacePotView$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$getWorkspacePotView$$inlined$filterIsInstance$1;

    invoke-static {p0, p1}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    new-instance p1, Lcn/f;

    invoke-direct {p1, p0}, Lcn/f;-><init>(Lcn/g;)V

    :cond_0
    invoke-virtual {p1}, Lcn/f;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/ScreenView;

    invoke-interface {v1}, Lcom/honeyspace/ui/common/ScreenView;->isWorkspacePotView()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/view/ViewGroup;

    :cond_2
    return-object v0
.end method

.method private final handleDefault(Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;ILandroid/view/View;)Landroid/view/View;
    .locals 1

    if-ltz p3, :cond_0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-ge p3, p0, :cond_0

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    if-eqz p2, :cond_1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    if-gt p0, p3, :cond_1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/2addr v0, p0

    if-ge p3, v0, :cond_1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    sub-int/2addr p3, p0

    invoke-virtual {p2, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p4

    :cond_1
    return-object p4
.end method

.method private final handleNextOrPrevPageLeftColumn(Landroid/view/View;IIILcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZLandroid/view/View;)Landroid/view/View;
    .locals 13

    move-object v0, p0

    move/from16 v1, p3

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move/from16 v4, p7

    move/from16 v11, p8

    add-int/lit8 v5, v1, 0x1

    const/4 v6, -0x5

    if-ne v4, v6, :cond_0

    add-int/lit8 v5, v1, -0x1

    :cond_0
    move v8, v5

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v5

    invoke-direct {p0, v2, v8}, Lcom/honeyspace/ui/common/util/FocusHelper;->getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v12

    if-nez v12, :cond_1

    return-object p9

    :cond_1
    sget-object v6, Lcom/honeyspace/ui/common/util/FocusLogic;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

    const/4 v7, -0x1

    invoke-virtual {v6, v12, v7, v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->createSparseMatrixWithPivotColumn(Lcom/honeyspace/ui/common/CellLayout;II)[[I

    move-result-object v7

    if-nez v7, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Matrix is null. Skip this event. newIconIndex : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object p9

    :cond_2
    const/16 v9, 0x64

    move-object v4, v6

    move v5, p2

    move-object v6, v7

    move v7, v9

    move/from16 v9, p4

    move/from16 v10, p8

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleKeyEvent(I[[IIIIZ)I

    move-result v4

    const/4 v5, -0x8

    if-eq v4, v5, :cond_4

    const/4 v5, -0x4

    if-eq v4, v5, :cond_3

    invoke-virtual {v12, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-direct {p0, v2, v3, v1, v11}, Lcom/honeyspace/ui/common/util/FocusHelper;->handlePreviousPageLastItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_4
    invoke-direct {p0, v2, v3, v1, v11}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleNextPageFirstItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private final handleNextPageFirstItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;
    .locals 3

    add-int/lit8 p3, p3, 0x1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v0

    const/4 v1, 0x0

    if-lt p3, v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_3

    invoke-static {v0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    sget-object v2, Lcom/honeyspace/ui/common/util/FocusHelper$handleNextPageFirstItem$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$handleNextPageFirstItem$$inlined$filterIsInstance$1;

    invoke-static {v0, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    invoke-static {v0}, Lcn/m;->C0(Lcn/g;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout;

    if-eqz v0, :cond_3

    invoke-direct {p0, v0, p4}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    if-eqz p2, :cond_2

    sget-object p0, Lcom/honeyspace/ui/common/util/FocusHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

    invoke-direct {p0, p2, p4}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    move-object p0, p2

    :cond_2
    return-object p0

    :cond_3
    return-object v1
.end method

.method private final handlePrevOrNextPageRightColumn(Landroid/view/View;IIILcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZLandroid/view/View;)Landroid/view/View;
    .locals 13

    move-object v0, p0

    move/from16 v1, p3

    move-object/from16 v2, p5

    move-object/from16 v3, p6

    move/from16 v4, p7

    move/from16 v11, p8

    add-int/lit8 v5, v1, -0x1

    const/16 v6, -0xa

    if-ne v4, v6, :cond_0

    add-int/lit8 v5, v1, 0x1

    :cond_0
    move v8, v5

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v5

    invoke-direct {p0, v2, v8}, Lcom/honeyspace/ui/common/util/FocusHelper;->getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v12

    if-nez v12, :cond_1

    return-object p9

    :cond_1
    sget-object v6, Lcom/honeyspace/ui/common/util/FocusLogic;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v7

    invoke-virtual {v6, v12, v7, v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->createSparseMatrixWithPivotColumn(Lcom/honeyspace/ui/common/CellLayout;II)[[I

    move-result-object v7

    if-nez v7, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Matrix is null. Skip this event. newIconIndex : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object p9

    :cond_2
    const/16 v9, 0x64

    move-object v4, v6

    move v5, p2

    move-object v6, v7

    move v7, v9

    move/from16 v9, p4

    move/from16 v10, p8

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleKeyEvent(I[[IIIIZ)I

    move-result v4

    const/4 v5, -0x8

    if-eq v4, v5, :cond_4

    const/4 v5, -0x4

    if-eq v4, v5, :cond_3

    invoke-virtual {v12, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-direct {p0, v2, v3, v1, v11}, Lcom/honeyspace/ui/common/util/FocusHelper;->handlePreviousPageLastItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;

    move-result-object v0

    goto :goto_0

    :cond_4
    invoke-direct {p0, v2, v3, v1, v11}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleNextPageFirstItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private final handlePrevPageFirstItem(Lcom/honeyspace/ui/common/FastRecyclerView;ILcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;
    .locals 3

    add-int/lit8 p2, p2, -0x1

    const/4 v0, 0x0

    if-gez p2, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p1, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_3

    invoke-static {v1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/ui/common/util/FocusHelper$handlePrevPageFirstItem$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$handlePrevPageFirstItem$$inlined$filterIsInstance$1;

    invoke-static {v1, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v1

    invoke-static {v1}, Lcn/m;->C0(Lcn/g;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout;

    if-eqz v1, :cond_3

    invoke-direct {p0, v1, p4}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_3

    if-eqz p3, :cond_2

    sget-object v0, Lcom/honeyspace/ui/common/util/FocusHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

    invoke-direct {v0, p3, p4}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object p3

    move-object v0, p3

    :cond_2
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    :cond_3
    return-object v0
.end method

.method private final handlePreviousPageLastItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;
    .locals 3

    add-int/lit8 v0, p3, -0x1

    const/4 v1, 0x0

    if-gez v0, :cond_0

    return-object v1

    :cond_0
    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    instance-of v2, p3, Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    check-cast p3, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_1
    move-object p3, v1

    :goto_0
    if-eqz p3, :cond_3

    invoke-static {p3}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p3

    sget-object v2, Lcom/honeyspace/ui/common/util/FocusHelper$handlePreviousPageLastItem$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper$handlePreviousPageLastItem$$inlined$filterIsInstance$1;

    invoke-static {p3, v2}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p3

    invoke-static {p3}, Lcn/m;->C0(Lcn/g;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/ui/common/CellLayout;

    if-eqz p3, :cond_3

    invoke-direct {p0, p3, p4}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReverseReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object p0

    if-nez p0, :cond_2

    if-eqz p2, :cond_2

    sget-object p0, Lcom/honeyspace/ui/common/util/FocusHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

    invoke-direct {p0, p2, p4}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReverseReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object p2

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    move-object p0, p2

    :cond_2
    return-object p0

    :cond_3
    return-object v1
.end method

.method private final requestFocusOfNewIcon(Landroid/view/View;ILandroid/view/View;)V
    .locals 0

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Landroid/view/View;->requestFocus()Z

    invoke-virtual {p0, p2, p1}, Lcom/honeyspace/ui/common/util/FocusHelper;->playSoundEffect(ILandroid/view/View;)V

    :cond_0
    return-void
.end method

.method private final requestFocusWithNewIcon(Landroid/view/View;ILandroid/view/ViewGroup;Landroid/view/ViewGroup;ILandroid/view/View;)V
    .locals 1

    if-ne p4, p3, :cond_0

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lt p5, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p3

    sub-int/2addr p5, p3

    :cond_0
    if-eqz p4, :cond_2

    if-nez p6, :cond_1

    if-ltz p5, :cond_1

    invoke-virtual {p4, p5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p6

    :cond_1
    invoke-direct {p0, p1, p2, p6}, Lcom/honeyspace/ui/common/util/FocusHelper;->requestFocusOfNewIcon(Landroid/view/View;ILandroid/view/View;)V

    :cond_2
    return-void
.end method

.method private final snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V
    .locals 0

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/FastRecyclerView;->snapToPage(I)V

    return-void
.end method


# virtual methods
.method public final getScreenView(Landroid/view/View;)Lcom/honeyspace/ui/common/ScreenView;
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    instance-of p1, p0, Lcom/honeyspace/ui/common/ScreenView;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/ui/common/ScreenView;

    return-object p0

    :cond_0
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/FocusHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final handleHotseatButtonKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p2

    const-string v2, "v"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "e"

    move-object/from16 v3, p3

    invoke-static {v3, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/ui/common/util/FocusLogic;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

    invoke-virtual {v2, v9}, Lcom/honeyspace/ui/common/util/FocusLogic;->shouldConsume(I)Z

    move-result v10

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v3

    const/4 v11, 0x1

    if-eq v3, v11, :cond_c

    if-nez v10, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout;

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/util/FocusHelper;->getHomeView(Landroid/view/View;)Lcom/honeyspace/ui/common/ScreenView;

    move-result-object v4

    invoke-direct {v0, v4}, Lcom/honeyspace/ui/common/util/FocusHelper;->getWorkspacePotView(Lcom/honeyspace/ui/common/ScreenView;)Landroid/view/ViewGroup;

    move-result-object v4

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz v4, :cond_1

    invoke-virtual {v4, v13}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    goto :goto_0

    :cond_1
    move-object v4, v12

    :goto_0
    instance-of v5, v4, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v5, :cond_2

    check-cast v4, Lcom/honeyspace/ui/common/FastRecyclerView;

    move-object v14, v4

    goto :goto_1

    :cond_2
    move-object v14, v12

    :goto_1
    if-nez v14, :cond_3

    return v11

    :cond_3
    invoke-virtual {v14}, Lcom/honeyspace/ui/common/FastRecyclerView;->getNextPage()I

    move-result v15

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v7

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v4

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v8

    if-nez v8, :cond_4

    return v11

    :cond_4
    const/16 v5, 0x13

    if-ne v9, v5, :cond_5

    invoke-virtual {v2, v8, v3}, Lcom/honeyspace/ui/common/util/FocusLogic;->createSparseMatrixWithHotseat(Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;)[[I

    move-result-object v3

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    add-int/2addr v5, v4

    move-object v4, v3

    move-object/from16 v16, v8

    goto :goto_2

    :cond_5
    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/util/FocusLogic;->createSparseMatrix(Lcom/honeyspace/ui/common/CellLayout;)[[I

    move-result-object v5

    move-object/from16 v16, v3

    move-object/from16 v19, v5

    move v5, v4

    move-object/from16 v4, v19

    :goto_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v3

    if-ne v3, v11, :cond_6

    move/from16 v17, v11

    goto :goto_3

    :cond_6
    move/from16 v17, v13

    :goto_3
    move/from16 v3, p2

    move v6, v15

    move-object/from16 v18, v8

    move/from16 v8, v17

    invoke-virtual/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleKeyEvent(I[[IIIIZ)I

    move-result v5

    const/16 v2, -0xa

    if-eq v5, v2, :cond_b

    const/16 v2, -0x9

    if-eq v5, v2, :cond_b

    const/4 v2, -0x8

    if-eq v5, v2, :cond_a

    const/4 v2, -0x5

    if-eq v5, v2, :cond_9

    const/4 v2, -0x4

    if-eq v5, v2, :cond_8

    const/4 v2, -0x3

    if-eq v5, v2, :cond_7

    const/4 v2, -0x2

    if-eq v5, v2, :cond_9

    goto :goto_5

    :cond_7
    sub-int/2addr v15, v11

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2, v13}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    goto :goto_4

    :cond_8
    sub-int/2addr v15, v11

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    sub-int/2addr v3, v11

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    goto :goto_4

    :cond_9
    sub-int/2addr v15, v11

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    goto :goto_5

    :cond_a
    add-int/2addr v15, v11

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getCellLayoutChildrenForIndex(Landroid/view/ViewGroup;I)Lcom/honeyspace/ui/common/CellLayout;

    move-result-object v2

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2, v13}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    :goto_4
    move-object v4, v2

    move-object v6, v3

    goto :goto_6

    :cond_b
    add-int/2addr v15, v11

    invoke-direct {v0, v14, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->snapToPageAndUpdateAlpha(Lcom/honeyspace/ui/common/FastRecyclerView;I)V

    :goto_5
    move-object v6, v12

    move-object/from16 v4, v16

    :goto_6
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v3, v18

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/FocusHelper;->requestFocusWithNewIcon(Landroid/view/View;ILandroid/view/ViewGroup;Landroid/view/ViewGroup;ILandroid/view/View;)V

    :cond_c
    :goto_7
    return v10
.end method

.method public final handleIconKeyEvent(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 17

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move/from16 v12, p2

    const-string v0, "v"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "e"

    move-object/from16 v1, p3

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/util/FocusLogic;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

    invoke-virtual {v0, v12}, Lcom/honeyspace/ui/common/util/FocusLogic;->shouldConsume(I)Z

    move-result v13

    invoke-virtual/range {p3 .. p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_5

    if-nez v13, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/ui/common/CellLayout;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v8

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.FastRecyclerView"

    invoke-static {v8, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v11}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/CellLayout;->getPageIndex()I

    move-result v9

    invoke-virtual {v8}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v14

    invoke-direct/range {p0 .. p1}, Lcom/honeyspace/ui/common/util/FocusHelper;->getHomeView(Landroid/view/View;)Lcom/honeyspace/ui/common/ScreenView;

    move-result-object v1

    invoke-direct {v10, v1}, Lcom/honeyspace/ui/common/util/FocusHelper;->getHotSeatPotView(Lcom/honeyspace/ui/common/ScreenView;)Landroid/view/ViewGroup;

    move-result-object v1

    const/4 v4, 0x0

    const/4 v15, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_1
    move-object v1, v15

    :goto_0
    instance-of v5, v1, Lcom/honeyspace/ui/common/CellLayout;

    if-eqz v5, :cond_2

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout;

    move-object v6, v1

    goto :goto_1

    :cond_2
    move-object v6, v15

    :goto_1
    invoke-direct {v10, v12, v7, v6}, Lcom/honeyspace/ui/common/util/FocusHelper;->getMatrixForHandleIconKey(ILcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;)[[I

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v1

    if-ne v1, v2, :cond_3

    move v4, v2

    :cond_3
    move/from16 v1, p2

    move-object v2, v5

    move v5, v4

    move v4, v9

    move/from16 p3, v5

    move v5, v14

    move-object/from16 v16, v6

    move/from16 v6, p3

    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleKeyEvent(I[[IIIIZ)I

    move-result v6

    packed-switch v6, :pswitch_data_0

    move v0, v6

    move-object/from16 v6, v16

    invoke-direct {v10, v7, v6, v0, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleDefault(Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;ILandroid/view/View;)Landroid/view/View;

    move-result-object v15

    goto/16 :goto_2

    :pswitch_0
    const/4 v15, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move v3, v9

    move v4, v14

    move-object v5, v8

    move v7, v6

    move-object/from16 v6, v16

    move/from16 v8, p3

    move-object v9, v15

    invoke-direct/range {v0 .. v9}, Lcom/honeyspace/ui/common/util/FocusHelper;->handlePrevOrNextPageRightColumn(Landroid/view/View;IIILcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZLandroid/view/View;)Landroid/view/View;

    move-result-object v15

    goto/16 :goto_2

    :pswitch_1
    move/from16 v15, p3

    move-object/from16 v6, v16

    invoke-direct {v10, v8, v9, v6, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->handlePrevPageFirstItem(Lcom/honeyspace/ui/common/FastRecyclerView;ILcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object v15

    goto/16 :goto_2

    :pswitch_2
    move/from16 v15, p3

    move-object/from16 v6, v16

    invoke-direct {v10, v8, v6, v9, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->handlePreviousPageLastItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;

    move-result-object v15

    goto/16 :goto_2

    :pswitch_3
    move/from16 v15, p3

    move v7, v6

    move-object/from16 v6, v16

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move v3, v9

    move v4, v14

    move-object v5, v8

    move v8, v15

    move-object/from16 v9, v16

    invoke-direct/range {v0 .. v9}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleNextOrPrevPageLeftColumn(Landroid/view/View;IIILcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZLandroid/view/View;)Landroid/view/View;

    move-result-object v15

    goto/16 :goto_2

    :pswitch_4
    move/from16 v15, p3

    move-object/from16 v6, v16

    invoke-direct {v10, v7, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_4

    if-eqz v6, :cond_4

    sget-object v0, Lcom/honeyspace/ui/common/util/FocusHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

    invoke-direct {v0, v6, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object v15

    invoke-virtual {v6}, Landroid/view/View;->requestFocus()Z

    goto/16 :goto_2

    :pswitch_5
    move/from16 v15, p3

    move-object/from16 v6, v16

    invoke-direct {v10, v7, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReverseReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_4

    if-eqz v6, :cond_4

    sget-object v0, Lcom/honeyspace/ui/common/util/FocusHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusHelper;

    invoke-direct {v0, v6, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->getFirstFocusableIconInReverseReadingOrder(Lcom/honeyspace/ui/common/CellLayout;Z)Landroid/view/View;

    move-result-object v15

    invoke-virtual {v6}, Landroid/view/View;->requestFocus()Z

    goto :goto_2

    :cond_4
    move-object v15, v0

    goto :goto_2

    :pswitch_6
    move/from16 v15, p3

    move-object/from16 v6, v16

    invoke-direct {v10, v8, v6, v9, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleNextPageFirstItem(Lcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZ)Landroid/view/View;

    move-result-object v15

    goto :goto_2

    :pswitch_7
    move/from16 v15, p3

    move v7, v6

    move-object/from16 v6, v16

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move v3, v9

    move v4, v14

    move-object v5, v8

    move v8, v15

    move-object/from16 v9, v16

    invoke-direct/range {v0 .. v9}, Lcom/honeyspace/ui/common/util/FocusHelper;->handleNextOrPrevPageLeftColumn(Landroid/view/View;IIILcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZLandroid/view/View;)Landroid/view/View;

    move-result-object v15

    goto :goto_2

    :pswitch_8
    move/from16 v15, p3

    move v7, v6

    move-object/from16 v6, v16

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move v3, v9

    move v4, v14

    move-object v5, v8

    move v8, v15

    move-object/from16 v9, v16

    invoke-direct/range {v0 .. v9}, Lcom/honeyspace/ui/common/util/FocusHelper;->handlePrevOrNextPageRightColumn(Landroid/view/View;IIILcom/honeyspace/ui/common/FastRecyclerView;Lcom/honeyspace/ui/common/CellLayout;IZLandroid/view/View;)Landroid/view/View;

    move-result-object v15

    :goto_2
    :pswitch_9
    invoke-direct {v10, v11, v12, v15}, Lcom/honeyspace/ui/common/util/FocusHelper;->requestFocusOfNewIcon(Landroid/view/View;ILandroid/view/View;)V

    :cond_5
    :goto_3
    return v13

    :pswitch_data_0
    .packed-switch -0xa
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_9
    .end packed-switch
.end method

.method public final playSoundEffect(ILandroid/view/View;)V
    .locals 0

    const-string p0, "v"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p0, 0x5c

    if-eq p1, p0, :cond_1

    const/16 p0, 0x5d

    if-eq p1, p0, :cond_0

    const/16 p0, 0x7a

    if-eq p1, p0, :cond_1

    const/16 p0, 0x7b

    if-eq p1, p0, :cond_0

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 p0, 0x3

    invoke-virtual {p2, p0}, Landroid/view/View;->playSoundEffect(I)V

    goto :goto_0

    :pswitch_1
    const/4 p0, 0x1

    invoke-virtual {p2, p0}, Landroid/view/View;->playSoundEffect(I)V

    goto :goto_0

    :cond_0
    :pswitch_2
    const/4 p0, 0x4

    invoke-virtual {p2, p0}, Landroid/view/View;->playSoundEffect(I)V

    goto :goto_0

    :cond_1
    :pswitch_3
    const/4 p0, 0x2

    invoke-virtual {p2, p0}, Landroid/view/View;->playSoundEffect(I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
