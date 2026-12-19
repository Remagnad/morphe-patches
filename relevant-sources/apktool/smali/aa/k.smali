.class public final Laa/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

.field public final synthetic h:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Laa/k;->e:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iput-boolean p2, p0, Laa/k;->h:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Laa/k;

    iget-object v0, p0, Laa/k;->e:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iget-boolean p0, p0, Laa/k;->h:Z

    invoke-direct {p1, v0, p0, p2}, Laa/k;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Laa/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Laa/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Laa/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Laa/k;->e:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    iget-object v0, p1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-boolean p0, p0, Laa/k;->h:Z

    if-nez p0, :cond_0

    iget-object p0, p1, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->s:Lg9/a;

    iget-boolean p0, p0, Lg9/a;->a:Z

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
