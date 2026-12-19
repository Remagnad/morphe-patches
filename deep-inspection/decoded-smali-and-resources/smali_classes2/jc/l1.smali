.class public final Ljc/l1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Landroid/content/ComponentName;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

.field public final synthetic j:Lyc/g;

.field public final synthetic k:I

.field public final synthetic l:Z


# direct methods
.method public constructor <init>(ILandroid/content/ComponentName;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;Z)V
    .locals 0

    iput-object p2, p0, Ljc/l1;->h:Landroid/content/ComponentName;

    iput-object p3, p0, Ljc/l1;->i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iput-object p4, p0, Ljc/l1;->j:Lyc/g;

    iput p1, p0, Ljc/l1;->k:I

    iput-boolean p6, p0, Ljc/l1;->l:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Ljc/l1;

    iget-object v2, p0, Ljc/l1;->h:Landroid/content/ComponentName;

    iget-object v3, p0, Ljc/l1;->i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v4, p0, Ljc/l1;->j:Lyc/g;

    iget v1, p0, Ljc/l1;->k:I

    iget-boolean v6, p0, Ljc/l1;->l:Z

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Ljc/l1;-><init>(ILandroid/content/ComponentName;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;Z)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/l1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/l1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/l1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ljc/l1;->e:I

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

    iget-object p1, p0, Ljc/l1;->h:Landroid/content/ComponentName;

    if-eqz p1, :cond_3

    iget-object v1, p0, Ljc/l1;->i:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->h:Lgc/b;

    iget-object v3, p0, Ljc/l1;->j:Lyc/g;

    iget v3, v3, Lyc/g;->h:I

    iput v2, p0, Ljc/l1;->e:I

    check-cast v1, Ldc/r;

    invoke-virtual {v1, p1, v3, p0}, Ldc/r;->a(Landroid/content/ComponentName;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz p1, :cond_3

    move-object v0, p1

    check-cast v0, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget v1, p0, Ljc/l1;->k:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskId(I)V

    iget-boolean p0, p0, Ljc/l1;->l:Z

    invoke-virtual {v0, p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->setMultiInstance(Z)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->addTaskId(I)Z

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method
