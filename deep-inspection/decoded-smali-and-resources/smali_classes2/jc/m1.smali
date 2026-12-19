.class public final Ljc/m1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lyc/g;

.field public final synthetic j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

.field public final synthetic k:Landroid/content/ComponentName;

.field public final synthetic l:I

.field public final synthetic m:Z


# direct methods
.method public constructor <init>(ILandroid/content/ComponentName;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;Z)V
    .locals 0

    iput-object p4, p0, Ljc/m1;->i:Lyc/g;

    iput-object p3, p0, Ljc/m1;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iput-object p2, p0, Ljc/m1;->k:Landroid/content/ComponentName;

    iput p1, p0, Ljc/m1;->l:I

    iput-boolean p6, p0, Ljc/m1;->m:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance v7, Ljc/m1;

    iget-object v4, p0, Ljc/m1;->i:Lyc/g;

    iget-object v3, p0, Ljc/m1;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v2, p0, Ljc/m1;->k:Landroid/content/ComponentName;

    iget v1, p0, Ljc/m1;->l:I

    iget-boolean v6, p0, Ljc/m1;->m:Z

    move-object v0, v7

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Ljc/m1;-><init>(ILandroid/content/ComponentName;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;Z)V

    iput-object p1, v7, Ljc/m1;->h:Ljava/lang/Object;

    return-object v7
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/m1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/m1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/m1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ljc/m1;->e:I

    const/4 v2, 0x1

    iget-object v3, p0, Ljc/m1;->i:Lyc/g;

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Ljc/m1;->h:Ljava/lang/Object;

    check-cast v0, Lyc/g;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ljc/m1;->h:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance p1, Ljc/l1;

    iget-object v9, p0, Ljc/m1;->k:Landroid/content/ComponentName;

    iget-object v10, p0, Ljc/m1;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v11, p0, Ljc/m1;->i:Lyc/g;

    iget v8, p0, Ljc/m1;->l:I

    iget-boolean v13, p0, Ljc/m1;->m:Z

    const/4 v12, 0x0

    move-object v7, p1

    invoke-direct/range {v7 .. v13}, Ljc/l1;-><init>(ILandroid/content/ComponentName;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;Z)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object p1

    iput-object v3, p0, Ljc/m1;->h:Ljava/lang/Object;

    iput v2, p0, Ljc/m1;->e:I

    invoke-interface {p1, p0}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, v3

    :goto_0
    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    iput-object p1, v0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget p1, v3, Lyc/g;->h:I

    iget-object v0, p0, Ljc/m1;->k:Landroid/content/ComponentName;

    iget-object v1, p0, Ljc/m1;->j:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    invoke-virtual {v1, p1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->c(ILandroid/content/ComponentName;)Lyc/g;

    move-result-object p1

    if-nez p1, :cond_3

    iput-boolean v2, v3, Lyc/g;->q:Z

    iget-object p0, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    const/4 p1, 0x0

    invoke-virtual {p0, p1, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->g()V

    goto :goto_1

    :cond_3
    iget-object v0, p1, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v0

    iget p0, p0, Ljc/m1;->l:I

    if-eq v0, p0, :cond_4

    iget-object v0, v3, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {v1, p1, p0, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->h(Lyc/g;ILandroid/app/ActivityManager$TaskDescription;)V

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
