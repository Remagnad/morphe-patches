.class public final Lhc/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnHoverListener;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcc/c;

.field public final h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final i:Landroid/content/Context;

.field public final j:Ljava/lang/String;

.field public k:Landroid/graphics/Rect;

.field public final l:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcc/c;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Landroid/content/Context;)V
    .locals 1

    const-string v0, "previewPresenter"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhc/b;->e:Lcc/c;

    iput-object p2, p0, Lhc/b;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p3, p0, Lhc/b;->i:Landroid/content/Context;

    const-string p1, "DockedTaskbarHoverOperator"

    iput-object p1, p0, Lhc/b;->j:Ljava/lang/String;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lhc/b;->l:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/b;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final onHover(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v3, "view"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "event"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    instance-of v4, v3, Lfc/i;

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    check-cast v3, Lfc/i;

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    const/4 v4, 0x0

    if-eqz v3, :cond_4

    iget-boolean v3, v3, Lfc/i;->h:Z

    if-nez v3, :cond_3

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Lfc/i;

    if-eqz v2, :cond_1

    check-cast v0, Lfc/i;

    goto :goto_1

    :cond_1
    move-object v0, v5

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/CharSequence;

    :cond_2
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    return v4

    :cond_3
    invoke-virtual {v1, v5}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    :cond_4
    const/16 v3, 0x2002

    invoke-virtual {v2, v3}, Landroid/view/InputEvent;->isFromSource(I)Z

    move-result v3

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-nez v3, :cond_6

    invoke-virtual {v2, v4}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result v3

    if-ne v3, v6, :cond_5

    goto :goto_2

    :cond_5
    move v3, v4

    goto :goto_3

    :cond_6
    :goto_2
    move v3, v7

    :goto_3
    if-eqz v3, :cond_e

    iget-object v3, v0, Lhc/b;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->isQuickOptionWindowOpen()Z

    move-result v3

    if-eqz v3, :cond_7

    goto/16 :goto_6

    :cond_7
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/16 v8, 0x9

    if-ne v3, v8, :cond_a

    iget-object v3, v0, Lhc/b;->e:Lcc/c;

    iget-boolean v3, v3, Lcc/c;->g:Z

    if-nez v3, :cond_a

    new-array v2, v6, [I

    invoke-virtual {v1, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Lcom/honeyspace/ui/honeypots/hotseat/presentation/MoreTaskRecyclerView;

    iget-object v6, v0, Lhc/b;->i:Landroid/content/Context;

    if-eqz v3, :cond_8

    new-instance v3, Landroid/graphics/Rect;

    aget v8, v2, v4

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v9, 0x7f070072

    invoke-virtual {v6, v9}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    sub-int/2addr v8, v6

    aget v6, v2, v7

    aget v9, v2, v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v10

    add-int/2addr v10, v9

    aget v2, v2, v7

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v9

    add-int/2addr v9, v2

    invoke-direct {v3, v8, v6, v10, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    goto :goto_4

    :cond_8
    new-instance v3, Landroid/graphics/Rect;

    aget v8, v2, v4

    aget v9, v2, v7

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v10, 0x7f070073

    invoke-virtual {v6, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v6

    sub-int/2addr v9, v6

    aget v6, v2, v4

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getWidth()I

    move-result v10

    add-int/2addr v10, v6

    aget v2, v2, v7

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v6, v2

    invoke-direct {v3, v8, v9, v10, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    :goto_4
    iput-object v3, v0, Lhc/b;->k:Landroid/graphics/Rect;

    iget-object v0, v0, Lhc/b;->e:Lcc/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v0, Lcc/c;->b:Lcom/honeyspace/common/log/SALogging;

    iget-object v9, v0, Lcc/c;->c:Landroid/content/Context;

    const-string v10, "900"

    const-string v11, "D073"

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    const/16 v17, 0x0

    invoke-static/range {v8 .. v17}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    iget-object v2, v0, Lcc/c;->f:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_9

    invoke-static {v2, v5, v7, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_9
    iput-object v5, v0, Lcc/c;->f:Lkotlinx/coroutines/Job;

    sget-object v2, Lcom/honeyspace/common/data/PanelState;->OPEN:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {v0, v1, v2}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lcc/c;->e:Lkotlinx/coroutines/Job;

    goto/16 :goto_6

    :cond_a
    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v3

    const/16 v6, 0xa

    if-ne v3, v6, :cond_d

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual/range {p2 .. p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    float-to-int v2, v2

    const-string v6, "isInsideItemRect x="

    const-string v8, "isInsideItemRect itemViewRect="

    iget-object v9, v0, Lhc/b;->l:Ljava/lang/Object;

    monitor-enter v9

    :try_start_0
    iget-object v10, v0, Lhc/b;->k:Landroid/graphics/Rect;

    if-eqz v10, :cond_b

    invoke-virtual {v10, v3, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v10

    iget-object v11, v0, Lhc/b;->k:Landroid/graphics/Rect;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", y="

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " result="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :cond_b
    move v10, v4

    :goto_5
    monitor-exit v9

    if-nez v10, :cond_d

    iget-object v0, v0, Lhc/b;->e:Lcc/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v0, Lcc/c;->e:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_c

    invoke-static {v2, v5, v7, v5}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_c
    iput-object v5, v0, Lcc/c;->e:Lkotlinx/coroutines/Job;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Lcc/c;->a(Landroid/view/View;J)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lcc/c;->f:Lkotlinx/coroutines/Job;

    move v4, v7

    goto :goto_6

    :catchall_0
    move-exception v0

    monitor-exit v9

    throw v0

    :cond_d
    iget-object v0, v0, Lhc/b;->e:Lcc/c;

    iput-boolean v4, v0, Lcc/c;->g:Z

    :cond_e
    :goto_6
    return v4
.end method
