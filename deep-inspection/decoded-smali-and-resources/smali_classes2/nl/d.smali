.class public final Lnl/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lnl/m;


# direct methods
.method public constructor <init>(Lnl/m;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/d;->e:Lnl/m;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lnl/d;

    iget-object p0, p0, Lnl/d;->e:Lnl/m;

    invoke-direct {p1, p0, p2}, Lnl/d;-><init>(Lnl/m;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lnl/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lnl/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lnl/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "destroyHoney: finished"

    iget-object p0, p0, Lnl/d;->e:Lnl/m;

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, p0, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->onDestroy()V

    :cond_0
    const/4 p1, 0x0

    iput-object p1, p0, Lnl/m;->r:Lcom/honeyspace/sdk/Honey;

    iget-object v0, p0, Lnl/m;->s:Landroid/view/SurfaceControlViewHost;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/SurfaceControlViewHost;->release()V

    :cond_1
    iput-object p1, p0, Lnl/m;->s:Landroid/view/SurfaceControlViewHost;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
