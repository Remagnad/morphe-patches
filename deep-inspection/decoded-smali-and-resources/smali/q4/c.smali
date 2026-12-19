.class public final Lq4/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/android/homescreen/settings/AboutPageActivity;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/AboutPageActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/c;->i:Lcom/android/homescreen/settings/AboutPageActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lq4/c;

    iget-object p0, p0, Lq4/c;->i:Lcom/android/homescreen/settings/AboutPageActivity;

    invoke-direct {v0, p0, p2}, Lq4/c;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lq4/c;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lq4/c;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Lq4/c;->h:Ljava/lang/Object;

    check-cast p0, Lcom/android/homescreen/settings/AboutPageActivity;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lq4/c;->h:Ljava/lang/Object;

    move-object v3, p1

    check-cast v3, Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lq4/c;->i:Lcom/android/homescreen/settings/AboutPageActivity;

    iget-object v1, p1, Lcom/android/homescreen/settings/AboutPageActivity;->m:Ly1/a;

    const/4 v4, 0x0

    if-eqz v1, :cond_3

    iget-object v1, v1, Ly1/a;->b:Ljava/lang/Object;

    check-cast v1, Ljl/a;

    iget-object v1, v1, Ljl/a;->p:Landroid/widget/ProgressBar;

    const/4 v5, 0x0

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    const/4 v5, 0x0

    new-instance v6, Lq4/b;

    invoke-direct {v6, p1, v4}, Lq4/b;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    move-object v4, v1

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->async$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Deferred;

    move-result-object v1

    iput-object p1, p0, Lq4/c;->h:Ljava/lang/Object;

    iput v2, p0, Lq4/c;->e:I

    invoke-interface {v1, p0}, Lkotlinx/coroutines/Deferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    :goto_0
    check-cast p1, Ljava/lang/Integer;

    sget v0, Lcom/android/homescreen/settings/AboutPageActivity;->q:I

    invoke-virtual {p0, p1}, Lcom/android/homescreen/settings/AboutPageActivity;->n(Ljava/lang/Integer;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_3
    const-string p0, "binding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method
