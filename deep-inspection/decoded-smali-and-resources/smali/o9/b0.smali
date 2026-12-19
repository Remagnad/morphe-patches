.class public final Lo9/b0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lo9/k0;

.field public final synthetic i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/b0;->h:Lo9/k0;

    iput-object p2, p0, Lo9/b0;->i:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lo9/b0;

    iget-object v0, p0, Lo9/b0;->h:Lo9/k0;

    iget-object p0, p0, Lo9/b0;->i:Ljava/lang/String;

    invoke-direct {p1, v0, p0, p2}, Lo9/b0;-><init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lo9/b0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lo9/b0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lo9/b0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lo9/b0;->e:I

    const/4 v2, 0x1

    iget-object v3, p0, Lo9/b0;->i:Ljava/lang/String;

    iget-object v4, p0, Lo9/b0;->h:Lo9/k0;

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v4, Lo9/k0;->i:Lo9/q;

    invoke-virtual {p1, v3}, Lo9/q;->b(Ljava/lang/String;)V

    iget-object p1, v4, Lo9/k0;->e:Landroid/content/Context;

    invoke-static {v4}, Lo9/k0;->b(Lo9/k0;)Lg9/w;

    move-result-object v1

    iget-object v5, v4, Lo9/k0;->h:Ll9/b;

    invoke-virtual {v5, p1, v3, v1}, Ll9/b;->a(Landroid/content/Context;Ljava/lang/String;Lg9/w;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-interface {p0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v1, Ll9/d;

    iget-object v5, v4, Lo9/k0;->n:Ljava/util/List;

    invoke-direct {v1, v5, p1}, Ll9/d;-><init>(Ljava/util/List;Ljava/util/ArrayList;)V

    iput v2, p0, Lo9/b0;->e:I

    iget-object p1, v4, Lo9/k0;->s:Lo9/u;

    invoke-virtual {v1, p1, p0}, Ll9/d;->g(Lo9/u;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object v5, v4, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v5, :cond_3

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lo9/v;

    const/4 p0, 0x0

    invoke-direct {v8, v4, v3, p0}, Lo9/v;-><init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
