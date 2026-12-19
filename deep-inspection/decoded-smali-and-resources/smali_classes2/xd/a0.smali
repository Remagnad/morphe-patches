.class public final Lxd/a0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public h:I

.field public synthetic i:I

.field public final synthetic j:Lxd/r0;


# direct methods
.method public constructor <init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/a0;->j:Lxd/r0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lxd/a0;

    iget-object p0, p0, Lxd/a0;->j:Lxd/r0;

    invoke-direct {v0, p0, p2}, Lxd/a0;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lxd/a0;->i:I

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lxd/a0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/a0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/a0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lxd/a0;->h:I

    const/4 v2, 0x0

    iget-object v3, p0, Lxd/a0;->j:Lxd/r0;

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    iget v0, p0, Lxd/a0;->e:I

    iget p0, p0, Lxd/a0;->i:I

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lxd/a0;->i:I

    if-ne p1, v4, :cond_2

    move p1, v4

    goto :goto_0

    :cond_2
    move p1, v2

    :goto_0
    iget-object v1, v3, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v5, "IsTaskbarStashed"

    invoke-static {v1, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-interface {v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_1

    :cond_3
    move v1, v2

    :goto_1
    if-eqz v1, :cond_5

    if-nez p1, :cond_5

    invoke-virtual {v3}, Lxd/r0;->m()V

    iput p1, p0, Lxd/a0;->i:I

    iput v1, p0, Lxd/a0;->e:I

    iput v4, p0, Lxd/a0;->h:I

    const-wide/16 v5, 0x1f4

    invoke-static {v5, v6, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    move p0, p1

    move v0, v1

    :goto_2
    move p1, p0

    move v1, v0

    :cond_5
    if-eqz p1, :cond_6

    move p0, v4

    goto :goto_3

    :cond_6
    move p0, v2

    :goto_3
    invoke-virtual {v3, p0}, Lxd/r0;->t(Z)V

    const/16 p0, 0x3f

    invoke-static {v3, v2, v2, p0}, Lxd/r0;->s(Lxd/r0;IZI)V

    invoke-virtual {v3}, Lxd/r0;->r()V

    if-eqz p1, :cond_7

    invoke-virtual {v3}, Lxd/r0;->l()Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;

    move-result-object p0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/taskbar/viewmodel/TaskbarViewModel;->Z:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_7

    if-eqz v1, :cond_7

    goto :goto_4

    :cond_7
    move v4, v2

    :goto_4
    iget-object p0, v3, Lxd/r0;->C:Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;

    if-eqz p0, :cond_8

    new-instance p1, Lxd/z;

    invoke-direct {p1, v2}, Lxd/z;-><init>(I)V

    iget-object v0, v3, Lxd/r0;->o:Lxd/f1;

    invoke-virtual {v0, p0, v4, p1}, Lxd/f1;->a(Lcom/honeyspace/ui/honeypots/taskbar/presentation/TaskbarView;ZLjava/lang/Runnable;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_8
    const-string p0, "taskbarContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
