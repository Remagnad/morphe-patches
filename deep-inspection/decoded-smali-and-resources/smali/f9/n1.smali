.class public final Lf9/n1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lf9/p1;


# direct methods
.method public constructor <init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lf9/n1;->e:Lf9/p1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lf9/n1;

    iget-object p0, p0, Lf9/n1;->e:Lf9/p1;

    invoke-direct {p1, p0, p2}, Lf9/n1;-><init>(Lf9/p1;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lf9/n1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lf9/n1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lf9/n1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lf9/n1;->e:Lf9/p1;

    invoke-virtual {p0}, Lf9/p1;->getCandidateSearchable()Ljava/util/Map;

    move-result-object p1

    invoke-virtual {p0, p1}, Lf9/p1;->setCandidateSearchableList(Ljava/util/Map;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
