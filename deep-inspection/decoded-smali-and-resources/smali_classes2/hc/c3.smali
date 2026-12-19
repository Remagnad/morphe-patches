.class public final Lhc/c3;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lhc/k3;

.field public final synthetic h:Lmm/f;


# direct methods
.method public constructor <init>(Lhc/k3;Lmm/f;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/c3;->e:Lhc/k3;

    iput-object p2, p0, Lhc/c3;->h:Lmm/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lhc/c3;

    iget-object v0, p0, Lhc/c3;->e:Lhc/k3;

    iget-object p0, p0, Lhc/c3;->h:Lmm/f;

    invoke-direct {p1, v0, p0, p2}, Lhc/c3;-><init>(Lhc/k3;Lmm/f;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/c3;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/c3;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/c3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhc/c3;->e:Lhc/k3;

    invoke-virtual {p1}, Lhc/k3;->d()Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-result-object p1

    iget-object p0, p0, Lhc/c3;->h:Lmm/f;

    iget-object v0, p0, Lmm/f;->e:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "pn"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    new-instance v2, Ljc/r1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3, v0}, Ljc/r1;-><init>(IILjava/lang/Object;)V

    new-instance p0, Lcom/honeyspace/ui/common/widget/d;

    const/16 v0, 0xf

    invoke-direct {p0, v0, v2}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->g()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
