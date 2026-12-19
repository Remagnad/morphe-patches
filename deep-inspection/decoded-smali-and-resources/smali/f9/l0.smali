.class public final Lf9/l0;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public e:Lcom/netflix/partner/INetflixPartner;

.field public f:Lf9/g0;

.field public g:Ljava/lang/String;

.field public h:F

.field public i:Lcom/netflix/partner/NetflixPartnerRecoResults;

.field public final j:J

.field public final k:I

.field public final l:I

.field public final m:I

.field public final n:I

.field public final o:I

.field public p:I

.field public final q:Landroid/os/Handler;

.field public final r:Landroidx/activity/b;

.field public s:Lkotlinx/coroutines/channels/ProducerScope;

.field public final t:Lf9/j0;

.field public final u:Lf9/i0;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf9/l0;->a:Landroid/content/Context;

    const-string p1, "NetflixManager"

    iput-object p1, p0, Lf9/l0;->b:Ljava/lang/String;

    const-string p1, "com.netflix.mediaclient"

    iput-object p1, p0, Lf9/l0;->c:Ljava/lang/String;

    const-string p1, "com.netflix.intent.action.BIND"

    iput-object p1, p0, Lf9/l0;->d:Ljava/lang/String;

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lf9/l0;->h:F

    const-wide/16 v0, 0x2328

    iput-wide v0, p0, Lf9/l0;->j:J

    const/16 p1, 0xbb8

    iput p1, p0, Lf9/l0;->k:I

    const/16 p1, 0x1f4

    iput p1, p0, Lf9/l0;->l:I

    const/4 p1, 0x1

    iput p1, p0, Lf9/l0;->m:I

    const/4 p1, 0x2

    iput p1, p0, Lf9/l0;->n:I

    const/4 p1, 0x3

    iput p1, p0, Lf9/l0;->o:I

    iput p1, p0, Lf9/l0;->p:I

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lf9/l0;->q:Landroid/os/Handler;

    new-instance p1, Landroidx/activity/b;

    const/16 v0, 0x13

    invoke-direct {p1, v0, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lf9/l0;->r:Landroidx/activity/b;

    new-instance p1, Lf9/j0;

    invoke-direct {p1, p0}, Lf9/j0;-><init>(Lf9/l0;)V

    iput-object p1, p0, Lf9/l0;->t:Lf9/j0;

    new-instance p1, Lf9/i0;

    invoke-direct {p1, p0}, Lf9/i0;-><init>(Lf9/l0;)V

    iput-object p1, p0, Lf9/l0;->u:Lf9/i0;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    iget-object v0, p0, Lf9/l0;->b:Ljava/lang/String;

    :try_start_0
    const-string v1, "bindService"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    iput v1, p0, Lf9/l0;->p:I

    iget-object v1, p0, Lf9/l0;->a:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    iget-object v3, p0, Lf9/l0;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    iget-object v3, p0, Lf9/l0;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "Intent()\n            .se\u2026.setPackage(PACKAGE_NAME)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lf9/l0;->t:Lf9/j0;

    const/4 v3, 0x1

    invoke-virtual {v1, v2, p0, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fail to bindService: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public final b()Lkotlinx/coroutines/flow/Flow;
    .locals 3

    iget v0, p0, Lf9/l0;->p:I

    iget v1, p0, Lf9/l0;->n:I

    if-eq v0, v1, :cond_1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lf9/h0;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lf9/h0;-><init>(Lf9/l0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->callbackFlow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Service is already in used - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lf9/l0;->b:Ljava/lang/String;

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Lkotlinx/coroutines/flow/FlowKt;->flowOf(Ljava/lang/Object;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    return-object p0
.end method

.method public final c(Ljava/lang/String;Lg9/o2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p3, Lf9/k0;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lf9/k0;

    iget v1, v0, Lf9/k0;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lf9/k0;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lf9/k0;

    invoke-direct {v0, p0, p3}, Lf9/k0;-><init>(Lf9/l0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lf9/k0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lf9/k0;->k:I

    const-string v3, "search error"

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-wide p0, v0, Lf9/k0;->h:J

    iget-object p2, v0, Lf9/k0;->e:Lf9/l0;

    :try_start_0
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    move-wide v9, p0

    move-object p0, p2

    move-wide p1, v9

    goto :goto_1

    :catch_0
    move-exception p0

    goto :goto_2

    :catch_1
    move-exception p0

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p3, p0, Lf9/l0;->b:Ljava/lang/String;

    const-string v2, "requestSearch start"

    invoke-static {p3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lf9/l0;->g:Ljava/lang/String;

    iput-object p2, p0, Lf9/l0;->f:Lf9/g0;

    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    :cond_3
    :goto_1
    iget-object p3, p0, Lf9/l0;->e:Lcom/netflix/partner/INetflixPartner;

    if-eqz p3, :cond_4

    iget p3, p0, Lf9/l0;->p:I

    iget v2, p0, Lf9/l0;->n:I

    if-eq p3, v2, :cond_5

    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, p1

    iget p3, p0, Lf9/l0;->k:I

    int-to-long v7, p3

    cmp-long p3, v5, v7

    if-gez p3, :cond_5

    iget p3, p0, Lf9/l0;->l:I

    int-to-long v5, p3

    iput-object p0, v0, Lf9/k0;->e:Lf9/l0;

    iput-wide p1, v0, Lf9/k0;->h:J

    iput v4, v0, Lf9/k0;->k:I

    invoke-static {v5, v6, v0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_3

    return-object v1

    :cond_5
    iget-object p1, p0, Lf9/l0;->e:Lcom/netflix/partner/INetflixPartner;

    if-eqz p1, :cond_6

    iget-object p2, p0, Lf9/l0;->g:Ljava/lang/String;

    iget-object p3, p0, Lf9/l0;->u:Lf9/i0;

    const/16 v0, 0xc

    invoke-interface {p1, p2, v0, p3}, Lcom/netflix/partner/INetflixPartner;->search(Ljava/lang/String;ILcom/netflix/partner/INetflixPartnerCallback;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_5

    :catch_2
    move-exception p1

    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    move-object p2, p1

    :goto_2
    iget-object p1, p2, Lf9/l0;->b:Ljava/lang/String;

    invoke-static {p1, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_4

    :catch_3
    move-exception p1

    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    move-object p2, p1

    :goto_3
    iget-object p1, p2, Lf9/l0;->b:Ljava/lang/String;

    invoke-static {p1, v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4
    move-object p0, p2

    :cond_6
    :goto_5
    iget-object p0, p0, Lf9/l0;->b:Ljava/lang/String;

    const-string p1, "requestSearch end"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final d()V
    .locals 3

    iget-object v0, p0, Lf9/l0;->b:Ljava/lang/String;

    const/high16 v1, -0x40800000    # -1.0f

    iput v1, p0, Lf9/l0;->h:F

    :try_start_0
    const-string v1, "unbindService"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lf9/l0;->a:Landroid/content/Context;

    iget-object v2, p0, Lf9/l0;->t:Lf9/j0;

    invoke-virtual {v1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    iget v1, p0, Lf9/l0;->m:I

    iput v1, p0, Lf9/l0;->p:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "fail to unbindServices: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
