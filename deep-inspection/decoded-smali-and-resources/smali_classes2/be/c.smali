.class public final Lbe/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Landroid/content/ContentValues;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;


# direct methods
.method public constructor <init>(Landroid/content/ContentValues;Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lbe/c;->h:Landroid/content/ContentValues;

    iput-object p2, p0, Lbe/c;->i:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lbe/c;

    iget-object v0, p0, Lbe/c;->h:Landroid/content/ContentValues;

    iget-object p0, p0, Lbe/c;->i:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    invoke-direct {p1, v0, p0, p2}, Lbe/c;-><init>(Landroid/content/ContentValues;Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lbe/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lbe/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lbe/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lbe/c;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 p1, 0x0

    iget-object v1, p0, Lbe/c;->h:Landroid/content/ContentValues;

    if-eqz v1, :cond_2

    const-string v3, "lock_id"

    invoke-virtual {v1, v3}, Landroid/content/ContentValues;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, p1

    :goto_0
    instance-of v3, v1, Ljava/lang/String;

    if-eqz v3, :cond_3

    move-object p1, v1

    check-cast p1, Ljava/lang/String;

    :cond_3
    if-eqz p1, :cond_4

    invoke-static {p1}, Luh/a;->D(Ljava/lang/String;)Lmm/f;

    move-result-object v1

    if-eqz v1, :cond_4

    const-string v1, "insert lockId = "

    const-string v3, " by provider"

    invoke-static {v1, p1, v3}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Lbe/c;->i:Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;

    invoke-static {v3, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/tasklist/data/db/InternalTaskLockProvider;->h:Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;->r()Lfe/g;

    move-result-object v1

    if-eqz v1, :cond_4

    new-instance v3, Lee/c;

    const-string v4, ""

    invoke-direct {v3, p1, v4}, Lee/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput v2, p0, Lbe/c;->e:I

    iget-object p1, v1, Lfe/g;->h:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    new-instance v2, Lfe/f;

    const/4 v4, 0x0

    invoke-direct {v2, v1, v3, v4}, Lfe/f;-><init>(Lfe/g;Lee/c;I)V

    invoke-static {p1, v2, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
