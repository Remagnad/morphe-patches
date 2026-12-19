.class public final Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;
.super Landroidx/recyclerview/widget/x1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static final D:Landroid/view/animation/PathInterpolator;


# instance fields
.field public A:I

.field public B:Z

.field public C:I

.field public final v:Landroid/content/Context;

.field public final w:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

.field public final x:Ljava/lang/String;

.field public y:I

.field public final z:Landroid/graphics/Point;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/view/animation/PathInterpolator;

    const/high16 v1, 0x3e800000    # 0.25f

    const/high16 v2, 0x3f400000    # 0.75f

    invoke-direct {v0, v1, v2, v1, v2}, Landroid/view/animation/PathInterpolator;-><init>(FFFF)V

    sput-object v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->D:Landroid/view/animation/PathInterpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "styler"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/x1;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->v:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->w:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    const-string p1, "StackLayoutManager"

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->x:Ljava/lang/String;

    const p1, 0x7fffffff

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object p1

    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    float-to-int p1, p1

    invoke-direct {v0, v1, p1}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    invoke-interface {p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object p1

    iget p1, p1, Landroid/graphics/RectF;->left:F

    float-to-int p1, p1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->A:I

    const/4 p1, -0x1

    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->C:I

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    new-instance v0, Lme/a;

    invoke-direct {v0, p0}, Lme/a;-><init>(Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;)V

    invoke-virtual {p2, p1, p3, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->collectRecentStyleChange(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Lum/c;)V

    return-void
.end method


# virtual methods
.method public final G0(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/p2;I)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-ltz p3, :cond_2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result p2

    if-lt p3, p2, :cond_0

    goto :goto_1

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "smoothScrollToPosition: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->K0()Z

    move-result p2

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    if-eqz p2, :cond_1

    iget p2, v0, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    sub-int/2addr p2, p3

    iget p3, v0, Landroid/graphics/Point;->x:I

    :goto_0
    mul-int/2addr p3, p2

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    sub-int/2addr p3, p0

    new-instance p0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {p0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    const/16 p2, 0x12c

    const/4 v0, 0x0

    invoke-virtual {p1, p3, v0, p0, p2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollBy(IILandroid/view/animation/Interpolator;I)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final J0()I
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->K0()Z

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    if-eqz v0, :cond_0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    int-to-float p0, p0

    iget v0, v1, Landroid/graphics/Point;->x:I

    int-to-float v0, v0

    div-float/2addr p0, v0

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float p0, v0

    float-to-int p0, p0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    int-to-float p0, p0

    iget v1, v1, Landroid/graphics/Point;->x:I

    int-to-float v1, v1

    div-float/2addr p0, v1

    float-to-double v1, p0

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float p0, v1

    float-to-int p0, p0

    sub-int p0, v0, p0

    :goto_0
    return p0
.end method

.method public final K0()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->v:Landroid/content/Context;

    invoke-static {p0}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final L0(Landroidx/recyclerview/widget/f2;)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->J0()I

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->J0()I

    move-result v3

    add-int/lit8 v3, v3, 0x3

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-le v3, v4, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->K0()Z

    move-result v4

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    const/4 v6, 0x1

    if-eqz v4, :cond_1

    iget v4, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    int-to-float v4, v4

    iget v7, v5, Landroid/graphics/Point;->x:I

    int-to-float v7, v7

    rem-float/2addr v4, v7

    div-float/2addr v4, v7

    goto :goto_0

    :cond_1
    int-to-float v4, v6

    iget v7, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    int-to-float v7, v7

    iget v8, v5, Landroid/graphics/Point;->x:I

    int-to-float v8, v8

    rem-float/2addr v7, v8

    div-float/2addr v7, v8

    sub-float/2addr v4, v7

    :goto_0
    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v7, v4, v7

    if-nez v7, :cond_2

    move v7, v6

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    if-eqz v7, :cond_3

    const/4 v4, 0x0

    :cond_3
    iget v7, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v8

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "movePercent: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v11, ", scrollOffset: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", last: "

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ", first: "

    const-string v12, ", itemCount: "

    invoke-static {v10, v3, v7, v2, v12}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", childCount: "

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 v8, v2, -0x2

    if-gt v8, v3, :cond_6

    move v9, v8

    :goto_2
    if-gez v9, :cond_4

    move/from16 v17, v2

    move/from16 v16, v8

    move v8, v9

    move-object v9, v7

    goto/16 :goto_4

    :cond_4
    invoke-virtual {v1, v9}, Landroidx/recyclerview/widget/f2;->d(I)Landroid/view/View;

    move-result-object v10

    const-string v12, "recycler.getViewForPosition(i)"

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Landroidx/recyclerview/widget/x1;->d(Landroid/view/View;)V

    iget v12, v5, Landroid/graphics/Point;->x:I

    const/high16 v13, 0x40000000    # 2.0f

    invoke-static {v12, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v12

    iget v14, v5, Landroid/graphics/Point;->y:I

    invoke-static {v14, v13}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v13

    invoke-virtual {v10, v12, v13}, Landroid/view/View;->measure(II)V

    sub-int v12, v9, v2

    iget-boolean v13, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->B:Z

    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->w:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    const-string v15, ", "

    if-nez v13, :cond_5

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v13

    invoke-interface {v13}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneCoordinate()Landroid/graphics/RectF;

    move-result-object v13

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v16

    invoke-interface/range {v16 .. v16}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    move/from16 v17, v2

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneTopMargin()I

    move-result v2

    iput-boolean v6, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->B:Z

    iget v6, v0, Landroidx/recyclerview/widget/x1;->t:I

    invoke-virtual {v13}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v13}, Landroid/graphics/RectF;->height()F

    move-result v13

    move/from16 v16, v8

    iget v8, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    move/from16 v18, v3

    iget v3, v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->A:I

    move/from16 v19, v9

    new-instance v9, Ljava/lang/StringBuilder;

    move-object/from16 v20, v7

    const-string v7, "doLayout() => rv width: "

    invoke-direct {v9, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", childViewSize: "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ", thumbnailSize: "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", sceneTopMargin: "

    invoke-static {v9, v1, v15, v13, v6}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    const-string v1, ", startMargin: "

    invoke-static {v9, v2, v11, v8, v1}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    move/from16 v17, v2

    move/from16 v18, v3

    move-object/from16 v20, v7

    move/from16 v16, v8

    move/from16 v19, v9

    :goto_3
    rsub-int/lit8 v1, v12, 0x3

    int-to-float v1, v1

    add-float/2addr v1, v4

    sget-object v2, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    const/4 v3, 0x6

    const/4 v6, 0x0

    invoke-virtual {v2, v1, v6, v3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->getProgress(FII)F

    move-result v22

    const/16 v23, 0x0

    const/high16 v24, 0x3f800000    # 1.0f

    const/16 v25, 0x0

    const/high16 v26, 0x3f800000    # 1.0f

    sget-object v27, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->D:Landroid/view/animation/PathInterpolator;

    move-object/from16 v21, v2

    invoke-virtual/range {v21 .. v27}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFFFFLandroid/view/animation/Interpolator;)F

    move-result v1

    invoke-virtual {v10, v1}, Landroid/view/View;->setElevation(F)V

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object v1

    iget v1, v1, Landroid/graphics/RectF;->top:F

    float-to-int v1, v1

    iget v2, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v2, v1

    iget v3, v0, Landroidx/recyclerview/widget/x1;->t:I

    int-to-float v3, v3

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v3, v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->K0()Z

    move-result v7

    invoke-static {v12, v4, v3, v7}, Lme/b;->a(IFFZ)F

    move-result v3

    iget v7, v5, Landroid/graphics/Point;->x:I

    int-to-float v7, v7

    div-float/2addr v7, v6

    sub-float v6, v3, v7

    float-to-int v6, v6

    add-float/2addr v7, v3

    float-to-int v3, v7

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v7

    const-string v8, "doLayout() => pos: "

    const-string v9, ", layout: ["

    invoke-static {v8, v12, v9, v6, v15}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-static {v8, v1, v15, v3, v15}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "], view: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v9, v20

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/y1;

    iget-object v7, v7, Landroidx/recyclerview/widget/y1;->h:Landroid/graphics/Rect;

    iget v8, v7, Landroid/graphics/Rect;->left:I

    add-int/2addr v6, v8

    iget v8, v7, Landroid/graphics/Rect;->top:I

    add-int/2addr v1, v8

    iget v8, v7, Landroid/graphics/Rect;->right:I

    sub-int/2addr v3, v8

    iget v7, v7, Landroid/graphics/Rect;->bottom:I

    sub-int/2addr v2, v7

    invoke-virtual {v10, v6, v1, v3, v2}, Landroid/view/View;->layout(IIII)V

    move/from16 v3, v18

    move/from16 v8, v19

    :goto_4
    if-eq v8, v3, :cond_7

    add-int/lit8 v1, v8, 0x1

    const/4 v6, 0x1

    move-object v7, v9

    move/from16 v8, v16

    move/from16 v2, v17

    move v9, v1

    move-object/from16 v1, p1

    goto/16 :goto_2

    :cond_6
    move/from16 v16, v8

    :cond_7
    add-int/lit8 v8, v16, -0x1

    move-object/from16 v1, p1

    if-ltz v8, :cond_8

    invoke-virtual {v1, v8}, Landroidx/recyclerview/widget/f2;->d(I)Landroid/view/View;

    move-result-object v2

    const-string v4, "recycler.getViewForPosit\u2026tVisibleOverPosition - 1)"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1}, Landroidx/recyclerview/widget/x1;->s0(Landroid/view/View;Landroidx/recyclerview/widget/f2;)V

    :cond_8
    add-int/lit8 v3, v3, 0x1

    invoke-virtual/range {p0 .. p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v2

    if-ge v3, v2, :cond_9

    invoke-virtual {v1, v3}, Landroidx/recyclerview/widget/f2;->d(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "recycler.getViewForPosit\u2026(lastVisiblePosition + 1)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1}, Landroidx/recyclerview/widget/x1;->s0(Landroid/view/View;Landroidx/recyclerview/widget/f2;)V

    :cond_9
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->x:Ljava/lang/String;

    return-object p0
.end method

.method public final h()Z
    .locals 0

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final j0(Landroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)V
    .locals 4

    const-string v0, "recycler"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroidx/recyclerview/widget/p2;->b()I

    move-result p2

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->A()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onLayoutChildren() => itemCount: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", childCount: "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p2, 0x0

    iput-boolean p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->B:Z

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->q0(Landroidx/recyclerview/widget/f2;)V

    return-void

    :cond_0
    iget v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->C:I

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    const/4 v2, -0x1

    if-eq v0, v2, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->K0()Z

    move-result v3

    if-eqz v3, :cond_1

    iget v3, v1, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v3

    add-int/2addr v3, v2

    sub-int/2addr v3, v0

    iget v0, v1, Landroid/graphics/Point;->x:I

    :goto_0
    mul-int/2addr v0, v3

    iput v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    iput v2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->C:I

    :cond_2
    iget v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v3

    add-int/2addr v3, v2

    iget v1, v1, Landroid/graphics/Point;->x:I

    mul-int/2addr v3, v1

    invoke-static {v0, p2, v3}, Lk9/c;->k(III)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/x1;->t(Landroidx/recyclerview/widget/f2;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->L0(Landroidx/recyclerview/widget/f2;)V

    return-void
.end method

.method public final o(Landroidx/recyclerview/widget/p2;)I
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    return p0
.end method

.method public final v()Landroidx/recyclerview/widget/y1;
    .locals 2

    new-instance v0, Landroidx/recyclerview/widget/y1;

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    iget v1, p0, Landroid/graphics/Point;->x:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    invoke-direct {v0, v1, p0}, Landroidx/recyclerview/widget/y1;-><init>(II)V

    return-object v0
.end method

.method public final v0(ILandroidx/recyclerview/widget/f2;Landroidx/recyclerview/widget/p2;)I
    .locals 2

    const-string v0, "recycler"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "state"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget p3, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    add-int/2addr p3, p1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->z:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    mul-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {p3, v1, v0}, Lk9/c;->k(III)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    add-int/2addr v0, p1

    sub-int/2addr v0, p3

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, p2}, Landroidx/recyclerview/widget/x1;->t(Landroidx/recyclerview/widget/f2;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->L0(Landroidx/recyclerview/widget/f2;)V

    return v0
.end method

.method public final w0(I)V
    .locals 5

    if-ltz p1, :cond_1

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iput p1, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->C:I

    iget v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;->y:I

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->D()I

    move-result v1

    const-string v2, "scrollToPosition: "

    const-string v3, ", scrollOffset: "

    const-string v4, ", itemCount: "

    invoke-static {v2, p1, v3, v0, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/recyclerview/widget/x1;->u0()V

    :cond_1
    :goto_0
    return-void
.end method
