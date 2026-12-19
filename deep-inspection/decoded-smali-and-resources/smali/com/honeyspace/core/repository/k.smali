.class public final Lcom/honeyspace/core/repository/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/core/repository/o;

.field public final synthetic i:Lcom/honeyspace/sdk/database/entity/DenyIconData;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/o;Lcom/honeyspace/sdk/database/entity/DenyIconData;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/k;->h:Lcom/honeyspace/core/repository/o;

    iput-object p2, p0, Lcom/honeyspace/core/repository/k;->i:Lcom/honeyspace/sdk/database/entity/DenyIconData;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lcom/honeyspace/core/repository/k;

    iget-object v0, p0, Lcom/honeyspace/core/repository/k;->h:Lcom/honeyspace/core/repository/o;

    iget-object p0, p0, Lcom/honeyspace/core/repository/k;->i:Lcom/honeyspace/sdk/database/entity/DenyIconData;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/core/repository/k;-><init>(Lcom/honeyspace/core/repository/o;Lcom/honeyspace/sdk/database/entity/DenyIconData;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/k;->e:I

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

    iget-object p1, p0, Lcom/honeyspace/core/repository/k;->h:Lcom/honeyspace/core/repository/o;

    iget-object p1, p1, Lcom/honeyspace/core/repository/o;->e:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->r()Lw8/h;

    move-result-object p1

    iput v2, p0, Lcom/honeyspace/core/repository/k;->e:I

    iget-object v1, p1, Lw8/h;->h:Ljava/lang/Object;

    check-cast v1, Lf3/d0;

    new-instance v2, Lw8/g;

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/honeyspace/core/repository/k;->i:Lcom/honeyspace/sdk/database/entity/DenyIconData;

    invoke-direct {v2, v3, p1, v4}, Lw8/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1, v2, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
