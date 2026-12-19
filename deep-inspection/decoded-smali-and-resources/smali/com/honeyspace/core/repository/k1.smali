.class public final Lcom/honeyspace/core/repository/k1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/core/repository/q1;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/k1;->i:Lcom/honeyspace/core/repository/q1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lcom/honeyspace/core/repository/k1;

    iget-object p0, p0, Lcom/honeyspace/core/repository/k1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/core/repository/k1;-><init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/core/repository/k1;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/k1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/k1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/k1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/k1;->e:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/core/repository/k1;->h:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    const-string v1, "android.intent.extra.USER"

    const-class v4, Landroid/os/UserHandle;

    invoke-virtual {p1, v1, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Landroid/os/UserHandle;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v4, "android.intent.action.MANAGED_PROFILE_UNAVAILABLE"

    invoke-static {v1, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v6, :cond_4

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v4, "android.intent.action.MANAGED_PROFILE_UNLOCKED"

    invoke-static {p1, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v4, 0x0

    iget-object v12, p0, Lcom/honeyspace/core/repository/k1;->i:Lcom/honeyspace/core/repository/q1;

    if-eqz p1, :cond_3

    iget-object p1, v12, Lcom/honeyspace/core/repository/q1;->j:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {p1, v6}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->updateShortcutListByUser(Landroid/os/UserHandle;)V

    new-instance p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    new-array v5, v4, [Ljava/lang/String;

    const/4 v7, 0x0

    const-string v8, "PROFILE_UNLOCKED"

    const/4 v9, 0x0

    const/16 v10, 0x10

    const/4 v11, 0x0

    move-object v4, p1

    invoke-direct/range {v4 .. v11}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;-><init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/f;)V

    iput v3, p0, Lcom/honeyspace/core/repository/k1;->e:I

    iget-object v1, v12, Lcom/honeyspace/core/repository/q1;->n:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {v1, p1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_3
    iget-object p1, v12, Lcom/honeyspace/core/repository/q1;->n:Lkotlinx/coroutines/flow/MutableSharedFlow;

    new-instance v3, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    new-array v4, v4, [Ljava/lang/String;

    invoke-direct {v3, v4, v6, v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;-><init>([Ljava/lang/String;Landroid/os/UserHandle;Z)V

    iput v2, p0, Lcom/honeyspace/core/repository/k1;->e:I

    invoke-interface {p1, v3, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
