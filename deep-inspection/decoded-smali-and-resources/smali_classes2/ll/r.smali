.class public final Lll/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;


# direct methods
.method public constructor <init>(Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;)V
    .locals 0

    iput-object p1, p0, Lll/r;->e:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p2, Lll/q;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lll/q;

    iget v1, v0, Lll/q;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lll/q;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lll/q;

    invoke-direct {v0, p0, p2}, Lll/q;-><init>(Lll/r;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lll/q;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lll/q;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p1, v0, Lll/q;->h:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    iget-object p0, v0, Lll/q;->e:Lll/r;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    if-eqz p2, :cond_3

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->getStateFlags()J

    move-result-wide p0

    sput-wide p0, Lzl/b;->h:J

    goto :goto_2

    :cond_3
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$UpdateTaskbarAvailable;

    if-eqz p2, :cond_5

    iget-object p2, p0, Lll/r;->e:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    invoke-virtual {p2}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->d()Lcom/honeyspace/common/utils/UserUnlockSource;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/UserUnlockSource;->getUserUnlocked()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    new-instance v2, Lll/p;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lll/p;-><init>(Lkotlin/coroutines/Continuation;)V

    iput-object p0, v0, Lll/q;->e:Lll/r;

    iput-object p1, v0, Lll/q;->h:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    iput v3, v0, Lll/q;->k:I

    invoke-static {p2, v2, v0}, Lkotlinx/coroutines/flow/FlowKt;->first(Lkotlinx/coroutines/flow/Flow;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    iget-object p0, p0, Lll/r;->e:Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;

    sget p2, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->q:I

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/globalgesture/TouchInteractionService;->c()Lcom/honeyspace/common/ui/taskbar/TaskbarController;

    move-result-object p0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$UpdateTaskbarAvailable;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$UpdateTaskbarAvailable;->getAvailable()Z

    move-result p1

    invoke-interface {p0, p1}, Lcom/honeyspace/common/ui/taskbar/TaskbarController;->updateTaskbarAvailable(Z)V

    :cond_5
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    invoke-virtual {p0, p1, p2}, Lll/r;->a(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
