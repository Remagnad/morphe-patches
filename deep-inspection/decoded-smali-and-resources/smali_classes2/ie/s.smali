.class public final Lie/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lie/u;

.field public final synthetic i:Ljava/util/ArrayList;

.field public final synthetic j:Ljava/util/ArrayList;

.field public final synthetic k:Ljava/util/ArrayList;

.field public final synthetic l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lie/u;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lie/s;->h:Lie/u;

    iput-object p2, p0, Lie/s;->i:Ljava/util/ArrayList;

    iput-object p3, p0, Lie/s;->j:Ljava/util/ArrayList;

    iput-object p4, p0, Lie/s;->k:Ljava/util/ArrayList;

    iput-object p5, p0, Lie/s;->l:Ljava/util/ArrayList;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lie/s;

    iget-object v1, p0, Lie/s;->h:Lie/u;

    iget-object v2, p0, Lie/s;->i:Ljava/util/ArrayList;

    iget-object v3, p0, Lie/s;->j:Ljava/util/ArrayList;

    iget-object v4, p0, Lie/s;->k:Ljava/util/ArrayList;

    iget-object v5, p0, Lie/s;->l:Ljava/util/ArrayList;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lie/s;-><init>(Lie/u;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lie/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lie/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lie/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lie/s;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lie/s;->h:Lie/u;

    iget-object v1, p1, Lie/u;->p:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v9, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    iget-object v4, p0, Lie/s;->i:Ljava/util/ArrayList;

    iget-object v5, p0, Lie/s;->j:Ljava/util/ArrayList;

    iget-object v6, p0, Lie/s;->k:Ljava/util/ArrayList;

    iget-object v7, p0, Lie/s;->l:Ljava/util/ArrayList;

    new-instance v8, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    const/4 v3, 0x2

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    invoke-static {v3}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v3

    new-instance v10, La7/g;

    const/16 v11, 0xb

    invoke-direct {v10, v11, p1}, La7/g;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v3, v10}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    new-instance v10, Lie/q;

    invoke-direct {v10, p1, v2}, Lie/q;-><init>(Lie/u;I)V

    invoke-virtual {v3, v10}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    new-instance v10, Lie/q;

    const/4 v11, 0x0

    invoke-direct {v10, p1, v11}, Lie/q;-><init>(Lie/u;I)V

    invoke-virtual {v3, v10}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-direct {v8, v3, v10}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;-><init>(Landroid/animation/Animator;Landroid/animation/Animator$AnimatorListener;)V

    move-object v3, v9

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;)V

    iput v2, p0, Lie/s;->e:I

    invoke-interface {v1, v9, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method
