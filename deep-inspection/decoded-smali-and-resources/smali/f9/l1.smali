.class public final Lf9/l1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lf9/p1;


# direct methods
.method public constructor <init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/l1;->h:Lf9/p1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lf9/l1;

    iget-object p0, p0, Lf9/l1;->h:Lf9/p1;

    invoke-direct {v0, p0, p2}, Lf9/l1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lf9/l1;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lf9/c1;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lf9/l1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lf9/l1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lf9/l1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lf9/l1;->e:Ljava/lang/Object;

    check-cast p1, Lf9/c1;

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->flowOf(Ljava/lang/Object;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v0, Lf9/j1;

    const/4 v1, 0x0

    iget-object p0, p0, Lf9/l1;->h:Lf9/p1;

    invoke-direct {v0, p1, p0, v1}, Lf9/j1;-><init>(Lkotlinx/coroutines/flow/Flow;Lf9/p1;I)V

    new-instance p1, Lf9/j1;

    const/4 v1, 0x1

    invoke-direct {p1, v0, p0, v1}, Lf9/j1;-><init>(Lkotlinx/coroutines/flow/Flow;Lf9/p1;I)V

    return-object p1
.end method
