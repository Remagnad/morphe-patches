.class public final Lt8/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/android/systemui/shared/navigationbar/NavBarEvents;

.field public final synthetic i:Lt8/u;


# direct methods
.method public constructor <init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents;Lt8/u;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lt8/e;->h:Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    iput-object p2, p0, Lt8/e;->i:Lt8/u;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lt8/e;

    iget-object v0, p0, Lt8/e;->h:Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    iget-object p0, p0, Lt8/e;->i:Lt8/u;

    invoke-direct {p1, v0, p0, p2}, Lt8/e;-><init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents;Lt8/u;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lt8/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lt8/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lt8/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lt8/e;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    :try_start_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lt8/e;->h:Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    if-eqz p1, :cond_3

    iget-object v1, p0, Lt8/e;->i:Lt8/u;

    :try_start_1
    const-string v3, "handleNavigationBarEvent"

    invoke-static {v3}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    invoke-virtual {v1}, Lt8/u;->Z()Lcom/honeyspace/core/repository/t2;

    move-result-object v1

    new-instance v3, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$HandleNavigationBarEvent;

    invoke-direct {v3, p1}, Lcom/honeyspace/sdk/source/entity/TaskbarEvent$HandleNavigationBarEvent;-><init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents;)V

    iput v2, p0, Lt8/e;->e:I

    invoke-virtual {v1, v3, p0}, Lcom/honeyspace/core/repository/t2;->a(Lcom/honeyspace/sdk/source/entity/TaskbarEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    invoke-static {}, Landroid/os/Trace;->endSection()V

    goto :goto_2

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p0

    :cond_3
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
