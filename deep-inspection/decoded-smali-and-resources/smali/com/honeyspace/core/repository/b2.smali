.class public final Lcom/honeyspace/core/repository/b2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/core/repository/f2;

.field public final synthetic i:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/b2;->h:Lcom/honeyspace/core/repository/f2;

    iput-object p2, p0, Lcom/honeyspace/core/repository/b2;->i:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lcom/honeyspace/core/repository/b2;

    iget-object v0, p0, Lcom/honeyspace/core/repository/b2;->h:Lcom/honeyspace/core/repository/f2;

    iget-object p0, p0, Lcom/honeyspace/core/repository/b2;->i:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/core/repository/b2;-><init>(Lcom/honeyspace/core/repository/f2;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/b2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/b2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/b2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/b2;->e:I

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

    iget-object p1, p0, Lcom/honeyspace/core/repository/b2;->h:Lcom/honeyspace/core/repository/f2;

    invoke-virtual {p1}, Lcom/honeyspace/core/repository/f2;->a()Lcom/honeyspace/data/db/PostPositionDB;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/data/db/PostPositionDB;->r()Lw8/x;

    move-result-object p1

    iput v2, p0, Lcom/honeyspace/core/repository/b2;->e:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lw8/s;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/honeyspace/core/repository/b2;->i:Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;

    invoke-direct {v1, p1, v3, v2}, Lw8/s;-><init>(Lw8/x;Lcom/honeyspace/sdk/database/entity/PostPositionFrontHomeData;I)V

    iget-object p1, p1, Lw8/x;->a:Lf3/d0;

    invoke-static {p1, v1, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
