.class public final Lfd/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/drag/DragInfo;

.field public final synthetic h:Landroid/view/View;

.field public final synthetic i:Landroid/view/DragEvent;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/drag/DragInfo;Landroid/view/View;Landroid/view/DragEvent;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfd/n;->e:Lcom/honeyspace/ui/common/drag/DragInfo;

    iput-object p2, p0, Lfd/n;->h:Landroid/view/View;

    iput-object p3, p0, Lfd/n;->i:Landroid/view/DragEvent;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lfd/n;

    iget-object v0, p0, Lfd/n;->h:Landroid/view/View;

    iget-object v1, p0, Lfd/n;->i:Landroid/view/DragEvent;

    iget-object p0, p0, Lfd/n;->e:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-direct {p1, p0, v0, v1, p2}, Lfd/n;-><init>(Lcom/honeyspace/ui/common/drag/DragInfo;Landroid/view/View;Landroid/view/DragEvent;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfd/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfd/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfd/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lfd/n;->e:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getPoint()Landroid/graphics/Point;

    move-result-object p1

    const/4 v1, 0x2

    new-array v2, v1, [I

    iget-object v3, p0, Lfd/n;->h:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object p0, p0, Lfd/n;->i:Landroid/view/DragEvent;

    invoke-virtual {p0}, Landroid/view/DragEvent;->getX()F

    move-result v4

    aget v5, v2, v0

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual {p0}, Landroid/view/DragEvent;->getY()F

    move-result p0

    const/4 v5, 0x1

    aget v2, v2, v5

    int-to-float v2, v2

    sub-float/2addr p0, v2

    if-eqz p1, :cond_0

    iget v2, p1, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_0
    move v2, v0

    :goto_0
    int-to-float v2, v2

    sub-float/2addr v4, v2

    if-eqz p1, :cond_1

    iget v0, p1, Landroid/graphics/Point;->y:I

    :cond_1
    int-to-float p1, v0

    sub-float/2addr p0, p1

    new-array p1, v1, [F

    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    new-instance v0, Lic/b;

    invoke-direct {v0, v3, v4, p0, v5}, Lic/b;-><init>(Landroid/view/View;FFI)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance p0, Lm6/s;

    const/16 v0, 0xb

    invoke-direct {p0, v0, v3}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
