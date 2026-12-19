.class public final Lic/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lic/o;


# direct methods
.method public constructor <init>(Lic/o;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lic/c;->e:Lic/o;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lic/c;

    iget-object p0, p0, Lic/c;->e:Lic/o;

    invoke-direct {p1, p0, p2}, Lic/c;-><init>(Lic/o;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/n;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lic/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lic/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lic/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lic/c;->e:Lic/o;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "dropAnimation start()"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Landroid/animation/AnimatorSet;

    invoke-direct {p1}, Landroid/animation/AnimatorSet;-><init>()V

    iget-object v0, p0, Lic/o;->w:Lic/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    iget-object v2, v0, Lic/d;->a:Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v4, 0x1

    if-ltz v4, :cond_8

    check-cast v5, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget v5, v0, Lic/d;->c:I

    add-int/2addr v5, v4

    iget v7, v0, Lic/d;->b:I

    if-ge v4, v7, :cond_7

    iget-object v4, p0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v4, v5}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_7

    const/4 v8, 0x2

    new-array v9, v8, [F

    fill-array-data v9, :array_0

    invoke-static {v9}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v9

    instance-of v10, v7, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v10, :cond_0

    move-object v10, v7

    check-cast v10, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_1

    :cond_0
    move-object v10, v1

    :goto_1
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v11

    sub-int/2addr v11, v5

    add-int/lit8 v5, v11, -0x1

    :cond_1
    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v11

    mul-int/2addr v11, v5

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v5

    add-int/2addr v5, v11

    const/4 v12, 0x1

    if-eqz v10, :cond_3

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v13

    invoke-virtual {v13}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v13

    if-ne v13, v12, :cond_2

    move v13, v12

    goto :goto_2

    :cond_2
    move v13, v3

    :goto_2
    if-eqz v13, :cond_4

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconPadding()Landroid/graphics/Point;

    move-result-object v10

    iget v10, v10, Landroid/graphics/Point;->x:I

    add-int/2addr v11, v10

    goto :goto_3

    :cond_3
    move v13, v3

    :cond_4
    :goto_3
    const/high16 v10, 0x40000000    # 2.0f

    if-eqz v13, :cond_6

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v13

    if-ne v13, v12, :cond_5

    goto :goto_4

    :cond_5
    new-instance v5, Landroid/graphics/Point;

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v8, v10

    float-to-int v8, v8

    invoke-direct {v5, v11, v8}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_5

    :cond_6
    :goto_4
    new-instance v13, Landroid/graphics/Point;

    add-int/2addr v11, v5

    div-int/2addr v11, v8

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v10

    float-to-int v5, v5

    invoke-direct {v13, v11, v5}, Landroid/graphics/Point;-><init>(II)V

    move-object v5, v13

    :goto_5
    iget v8, v5, Landroid/graphics/Point;->x:I

    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v10

    add-int/2addr v10, v8

    int-to-float v8, v10

    iget v10, v0, Lic/d;->d:F

    sub-float/2addr v10, v8

    iget v5, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    add-int/2addr v4, v5

    int-to-float v4, v4

    iget v5, v0, Lic/d;->e:F

    sub-float/2addr v5, v4

    invoke-virtual {v7, v3}, Landroid/view/View;->setVisibility(I)V

    new-instance v4, Lic/b;

    invoke-direct {v4, v7, v10, v5, v3}, Lic/b;-><init>(Landroid/view/View;FFI)V

    invoke-virtual {v9, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-array v4, v12, [Landroid/animation/Animator;

    aput-object v9, v4, v3

    invoke-virtual {p1, v4}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    :cond_7
    move v4, v6

    goto/16 :goto_0

    :cond_8
    invoke-static {}, Luh/a;->k0()V

    throw v1

    :cond_9
    new-instance v0, Lm6/s;

    const/16 v2, 0xa

    invoke-direct {v0, v2, p0}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    :cond_a
    iput-object v1, p0, Lic/o;->w:Lic/d;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
