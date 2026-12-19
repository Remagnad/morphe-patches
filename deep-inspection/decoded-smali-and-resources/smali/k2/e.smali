.class public final Lk2/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Ll2/b;

.field public final synthetic i:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final synthetic j:Landroid/widget/ImageView;

.field public final synthetic k:Lcom/facebook/shimmer/ShimmerFrameLayout;


# direct methods
.method public constructor <init>(Ll2/b;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/widget/ImageView;Lcom/facebook/shimmer/ShimmerFrameLayout;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lk2/e;->h:Ll2/b;

    iput-object p2, p0, Lk2/e;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p3, p0, Lk2/e;->j:Landroid/widget/ImageView;

    iput-object p4, p0, Lk2/e;->k:Lcom/facebook/shimmer/ShimmerFrameLayout;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lk2/e;

    iget-object v1, p0, Lk2/e;->h:Ll2/b;

    iget-object v2, p0, Lk2/e;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    iget-object v3, p0, Lk2/e;->j:Landroid/widget/ImageView;

    iget-object v4, p0, Lk2/e;->k:Lcom/facebook/shimmer/ShimmerFrameLayout;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lk2/e;-><init>(Ll2/b;Lkotlinx/coroutines/CoroutineDispatcher;Landroid/widget/ImageView;Lcom/facebook/shimmer/ShimmerFrameLayout;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lk2/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lk2/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lk2/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lk2/e;->e:I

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

    iget-object p1, p0, Lk2/e;->h:Ll2/b;

    iget-object v1, p0, Lk2/e;->i:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {p1, v1}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v1, Lk2/d;

    iget-object v3, p0, Lk2/e;->k:Lcom/facebook/shimmer/ShimmerFrameLayout;

    const/4 v4, 0x0

    iget-object v5, p0, Lk2/e;->j:Landroid/widget/ImageView;

    invoke-direct {v1, v4, v5, v3}, Lk2/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput v2, p0, Lk2/e;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
