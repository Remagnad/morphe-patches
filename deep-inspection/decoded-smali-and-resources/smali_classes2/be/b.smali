.class public final Lbe/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:[Ljava/lang/String;

.field public h:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

.field public i:I

.field public j:I

.field public k:I

.field public final synthetic l:[Ljava/lang/String;

.field public final synthetic m:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;


# direct methods
.method public constructor <init>([Ljava/lang/String;Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lbe/b;->l:[Ljava/lang/String;

    iput-object p2, p0, Lbe/b;->m:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lbe/b;

    iget-object v0, p0, Lbe/b;->l:[Ljava/lang/String;

    iget-object p0, p0, Lbe/b;->m:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    invoke-direct {p1, v0, p0, p2}, Lbe/b;-><init>([Ljava/lang/String;Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lbe/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lbe/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lbe/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lbe/b;->k:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, Lbe/b;->j:I

    iget v3, p0, Lbe/b;->i:I

    iget-object v4, p0, Lbe/b;->h:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    iget-object v5, p0, Lbe/b;->e:[Ljava/lang/String;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lbe/b;->l:[Ljava/lang/String;

    if-eqz p1, :cond_3

    array-length v1, p1

    iget-object v3, p0, Lbe/b;->m:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    const/4 v4, 0x0

    move-object v5, p1

    move v9, v4

    move-object v4, v3

    move v3, v9

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object p1, v5, v3

    invoke-static {p1}, Luh/a;->D(Ljava/lang/String;)Lmm/f;

    move-result-object v6

    if-eqz v6, :cond_2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "delete lockId = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " by provider"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v4, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v6, v4, Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;->h:Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;->r()Lfe/g;

    move-result-object v6

    if-eqz v6, :cond_2

    new-instance v7, Lee/c;

    const-string v8, ""

    invoke-direct {v7, p1, v8}, Lee/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v5, p0, Lbe/b;->e:[Ljava/lang/String;

    iput-object v4, p0, Lbe/b;->h:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    iput v3, p0, Lbe/b;->i:I

    iput v1, p0, Lbe/b;->j:I

    iput v2, p0, Lbe/b;->k:I

    iget-object p1, v6, Lfe/g;->h:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    new-instance v8, Lfe/f;

    invoke-direct {v8, v6, v7, v2}, Lfe/f;-><init>(Lfe/g;Lee/c;I)V

    invoke-static {p1, v8, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_1
    add-int/2addr v3, v2

    goto :goto_0

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
