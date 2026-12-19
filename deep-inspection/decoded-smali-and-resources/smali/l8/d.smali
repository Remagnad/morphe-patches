.class public final Ll8/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Ll8/g;

.field public final synthetic h:Landroid/content/Context;


# direct methods
.method public constructor <init>(Ll8/g;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ll8/d;->e:Ll8/g;

    iput-object p2, p0, Ll8/d;->h:Landroid/content/Context;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Ll8/d;

    iget-object v0, p0, Ll8/d;->e:Ll8/g;

    iget-object p0, p0, Ll8/d;->h:Landroid/content/Context;

    invoke-direct {p1, v0, p0, p2}, Ll8/d;-><init>(Ll8/g;Landroid/content/Context;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ll8/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ll8/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ll8/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ll8/d;->e:Ll8/g;

    iget-object v0, p1, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getActivity()Ljava/lang/ref/WeakReference;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    iget-object p0, p0, Ll8/d;->h:Landroid/content/Context;

    invoke-static {v1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "clear activity data"

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getIntentLauncher()Landroidx/activity/result/d;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/activity/result/d;->b()V

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;->getPermissionLauncher()Landroidx/activity/result/d;

    move-result-object p0

    invoke-virtual {p0}, Landroidx/activity/result/d;->b()V

    :cond_0
    const-string p0, "clear complete"

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    iput-object p0, p1, Ll8/g;->j:Lcom/honeyspace/sdk/HoneySystemController$HoneyActivityData;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
