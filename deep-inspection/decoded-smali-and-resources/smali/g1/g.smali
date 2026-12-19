.class public final Lg1/g;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/Iterator;

.field public h:Ljava/lang/Object;

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ljava/util/List;

.field public final synthetic l:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg1/g;->k:Ljava/util/List;

    iput-object p2, p0, Lg1/g;->l:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lg1/g;

    iget-object v1, p0, Lg1/g;->k:Ljava/util/List;

    iget-object p0, p0, Lg1/g;->l:Ljava/util/List;

    invoke-direct {v0, v1, p0, p2}, Lg1/g;-><init>(Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lg1/g;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lg1/g;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lg1/g;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lg1/g;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    iget v0, p0, Lg1/g;->i:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    const/4 v3, 0x2

    if-eq v0, v1, :cond_1

    if-ne v0, v3, :cond_0

    iget-object v0, p0, Lg1/g;->e:Ljava/util/Iterator;

    iget-object v3, p0, Lg1/g;->j:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v0, p0, Lg1/g;->h:Ljava/lang/Object;

    iget-object v4, p0, Lg1/g;->e:Ljava/util/Iterator;

    iget-object v5, p0, Lg1/g;->j:Ljava/lang/Object;

    check-cast v5, Ljava/util/List;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_2

    move-object p1, v0

    move-object v0, v4

    move-object v3, v5

    goto :goto_0

    :cond_2
    new-instance p1, Lg1/f;

    invoke-direct {p1, v2}, Lg1/f;-><init>(Lkotlin/coroutines/Continuation;)V

    invoke-interface {v5, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iput-object v5, p0, Lg1/g;->j:Ljava/lang/Object;

    iput-object v4, p0, Lg1/g;->e:Ljava/util/Iterator;

    iput-object v2, p0, Lg1/g;->h:Ljava/lang/Object;

    iput v3, p0, Lg1/g;->i:I

    throw v2

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lg1/g;->j:Ljava/lang/Object;

    iget-object v0, p0, Lg1/g;->k:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object v3, p0, Lg1/g;->l:Ljava/util/List;

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-nez v4, :cond_4

    return-object p1

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Landroid/support/v4/media/e;->w(Ljava/lang/Object;)V

    iput-object v3, p0, Lg1/g;->j:Ljava/lang/Object;

    iput-object v0, p0, Lg1/g;->e:Ljava/util/Iterator;

    iput-object p1, p0, Lg1/g;->h:Ljava/lang/Object;

    iput v1, p0, Lg1/g;->i:I

    throw v2
.end method
