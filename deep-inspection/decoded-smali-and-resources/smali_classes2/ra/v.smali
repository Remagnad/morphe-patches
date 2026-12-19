.class public final Lra/v;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lra/g0;


# direct methods
.method public constructor <init>(Lra/g0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lra/v;->h:Lra/g0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lra/v;

    iget-object p0, p0, Lra/v;->h:Lra/g0;

    invoke-direct {v0, p0, p2}, Lra/v;-><init>(Lra/g0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lra/v;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lra/v;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lra/v;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lra/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lra/v;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    iget-object p0, p0, Lra/v;->h:Lra/g0;

    invoke-virtual {p0}, Lra/g0;->f()Lta/d;

    move-result-object p0

    iput-object p1, p0, Lta/d;->c:Lcom/honeyspace/sdk/source/entity/EneterAppscreenMethod;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
