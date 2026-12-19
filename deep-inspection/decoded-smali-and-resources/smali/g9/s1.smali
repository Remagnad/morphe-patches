.class public final Lg9/s1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lg9/u1;

.field public final synthetic j:Lkotlin/jvm/internal/z;

.field public final synthetic k:Lg9/v;


# direct methods
.method public constructor <init>(Lg9/u1;Lkotlin/jvm/internal/z;Lg9/v;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/s1;->i:Lg9/u1;

    iput-object p2, p0, Lg9/s1;->j:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Lg9/s1;->k:Lg9/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lg9/s1;

    iget-object v1, p0, Lg9/s1;->j:Lkotlin/jvm/internal/z;

    iget-object v2, p0, Lg9/s1;->k:Lg9/v;

    iget-object p0, p0, Lg9/s1;->i:Lg9/u1;

    invoke-direct {v0, p0, v1, v2, p2}, Lg9/s1;-><init>(Lg9/u1;Lkotlin/jvm/internal/z;Lg9/v;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lg9/s1;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lg9/s1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lg9/s1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lg9/s1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lg9/s1;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg9/s1;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lg9/s1;->i:Lg9/u1;

    iget-object v3, v1, Lg9/u1;->n:Lf9/r1;

    iget-object v3, v3, Lf9/r1;->a:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v4, Lg9/r1;

    iget-object v5, p0, Lg9/s1;->j:Lkotlin/jvm/internal/z;

    iget-object v6, p0, Lg9/s1;->k:Lg9/v;

    invoke-direct {v4, v1, v5, v6, p1}, Lg9/r1;-><init>(Lg9/u1;Lkotlin/jvm/internal/z;Lg9/v;Lkotlinx/coroutines/CoroutineScope;)V

    iput v2, p0, Lg9/s1;->e:I

    invoke-interface {v3, v4, p0}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0
.end method
