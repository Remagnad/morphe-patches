.class public final Lg9/r1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lg9/u1;

.field public final synthetic h:Lkotlin/jvm/internal/z;

.field public final synthetic i:Lg9/v;

.field public final synthetic j:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>(Lg9/u1;Lkotlin/jvm/internal/z;Lg9/v;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 0

    iput-object p1, p0, Lg9/r1;->e:Lg9/u1;

    iput-object p2, p0, Lg9/r1;->h:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Lg9/r1;->i:Lg9/v;

    iput-object p4, p0, Lg9/r1;->j:Lkotlinx/coroutines/CoroutineScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p2, Lg9/q1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg9/q1;

    iget v1, v0, Lg9/q1;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/q1;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/q1;

    invoke-direct {v0, p0, p2}, Lg9/q1;-><init>(Lg9/r1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg9/q1;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/q1;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lg9/q1;->h:Lkotlin/jvm/internal/z;

    iget-object p1, v0, Lg9/q1;->e:Lg9/r1;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p2, p0, Lg9/r1;->e:Lg9/u1;

    iget-object v2, p2, Lg9/f0;->h:Ljava/lang/String;

    iget-object v4, p1, Lmm/f;->e:Ljava/lang/Object;

    invoke-static {v2, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object p1, p1, Lmm/f;->h:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iput-object p0, v0, Lg9/q1;->e:Lg9/r1;

    iget-object v2, p0, Lg9/r1;->h:Lkotlin/jvm/internal/z;

    iput-object v2, v0, Lg9/q1;->h:Lkotlin/jvm/internal/z;

    iput v3, v0, Lg9/q1;->k:I

    iget-object v4, p0, Lg9/r1;->i:Lg9/v;

    invoke-static {p2, v4, p1, v0}, Lg9/u1;->j(Lg9/u1;Lg9/v;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_3

    return-object v1

    :cond_3
    move-object p1, p0

    move-object p0, v2

    :goto_1
    iput-object p2, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object p0, p1, Lg9/r1;->j:Lkotlinx/coroutines/CoroutineScope;

    const/4 p1, 0x0

    invoke-static {p0, p1, v3, p1}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_2

    :cond_4
    iget-object p0, p1, Lmm/f;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    iget-object p1, p2, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "queryImpl: not query for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    iget-object p1, p2, Lg9/u1;->p:Ljava/lang/String;

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lmm/f;

    invoke-virtual {p0, p1, p2}, Lg9/r1;->a(Lmm/f;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
