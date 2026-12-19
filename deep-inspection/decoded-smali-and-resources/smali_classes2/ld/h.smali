.class public final Lld/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lld/j;


# direct methods
.method public constructor <init>(Lld/j;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lld/h;->h:Lld/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lld/h;

    iget-object p0, p0, Lld/h;->h:Lld/j;

    invoke-direct {v0, p0, p2}, Lld/h;-><init>(Lld/j;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lld/h;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lld/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lld/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lld/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lld/h;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v1, :cond_1

    move p1, v1

    goto :goto_1

    :cond_1
    :goto_0
    move p1, v0

    :goto_1
    iget-object p0, p0, Lld/h;->h:Lld/j;

    iput-boolean p1, p0, Lld/j;->n:Z

    iget-boolean p1, p0, Lld/j;->o:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lld/j;->n:Z

    if-eqz p1, :cond_2

    move v0, v1

    :cond_2
    invoke-static {p0, v0}, Lld/j;->e(Lld/j;Z)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
