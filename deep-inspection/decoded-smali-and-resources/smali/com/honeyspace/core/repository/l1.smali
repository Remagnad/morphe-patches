.class public final Lcom/honeyspace/core/repository/l1;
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

    iput-object p1, p0, Lcom/honeyspace/core/repository/l1;->i:Lcom/honeyspace/core/repository/q1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lcom/honeyspace/core/repository/l1;

    iget-object p0, p0, Lcom/honeyspace/core/repository/l1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/core/repository/l1;-><init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/core/repository/l1;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/l1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/l1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/l1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/l1;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/core/repository/l1;->h:Ljava/lang/Object;

    check-cast p1, Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v4, "android.intent.extra.PACKAGE_NAME"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "android.intent.extra.USER"

    const-class v6, Landroid/os/UserHandle;

    invoke-virtual {p1, v5, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    if-eqz v1, :cond_4

    if-eqz v4, :cond_4

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    const-string v5, "receive "

    const-string v6, " "

    invoke-static {v5, v1, v6, v4, v6}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/honeyspace/core/repository/l1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-static {v6, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v5, "com.samsung.android.intent.action.PACKAGE_UNINSTALL_STARTED"

    invoke-static {v1, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    invoke-direct {v1, v4, p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto :goto_0

    :cond_3
    new-instance v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    sget-object v5, Lnm/o;->e:Lnm/o;

    invoke-direct {v1, v4, p1, v5}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;-><init>(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;)V

    :goto_0
    iget-object p1, v6, Lcom/honeyspace/core/repository/q1;->m:Lkotlinx/coroutines/flow/MutableSharedFlow;

    iput v3, p0, Lcom/honeyspace/core/repository/l1;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    return-object v2
.end method
