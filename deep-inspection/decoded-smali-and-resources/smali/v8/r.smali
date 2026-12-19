.class public final Lv8/r;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:I

.field public final synthetic h:Lv8/i0;

.field public final synthetic i:Lcom/honeyspace/sdk/database/entity/IconData;


# direct methods
.method public constructor <init>(Lv8/i0;Lcom/honeyspace/sdk/database/entity/IconData;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lv8/r;->h:Lv8/i0;

    iput-object p2, p0, Lv8/r;->i:Lcom/honeyspace/sdk/database/entity/IconData;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lv8/r;

    iget-object v1, p0, Lv8/r;->h:Lv8/i0;

    iget-object p0, p0, Lv8/r;->i:Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-direct {v0, v1, p0, p1}, Lv8/r;-><init>(Lv8/i0;Lcom/honeyspace/sdk/database/entity/IconData;Lkotlin/coroutines/Continuation;)V

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lv8/r;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lv8/r;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lv8/r;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lv8/r;->e:I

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

    iget-object p1, p0, Lv8/r;->h:Lv8/i0;

    iget-object p1, p1, Lv8/i0;->h:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {p1}, Lcom/honeyspace/data/db/IconDB;->s()Lw8/o;

    move-result-object p1

    iput v2, p0, Lv8/r;->e:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lw8/g;

    iget-object v3, p0, Lv8/r;->i:Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-direct {v1, v2, p1, v3}, Lw8/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p1, Lw8/o;->a:Lf3/d0;

    invoke-static {p1, v1, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
