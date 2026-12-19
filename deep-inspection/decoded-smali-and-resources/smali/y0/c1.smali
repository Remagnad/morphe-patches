.class public final Ly0/c1;
.super Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Landroid/view/ViewGroup;

.field public h:Landroid/view/View;

.field public i:I

.field public j:I

.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ly0/c1;->m:Landroid/view/ViewGroup;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/RestrictedSuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Ly0/c1;

    iget-object p0, p0, Ly0/c1;->m:Landroid/view/ViewGroup;

    invoke-direct {v0, p0, p2}, Ly0/c1;-><init>(Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Ly0/c1;->l:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcn/l;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ly0/c1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ly0/c1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ly0/c1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ly0/c1;->k:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, Ly0/c1;->j:I

    iget v4, p0, Ly0/c1;->i:I

    iget-object v5, p0, Ly0/c1;->e:Landroid/view/ViewGroup;

    iget-object v6, p0, Ly0/c1;->l:Ljava/lang/Object;

    check-cast v6, Lcn/l;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget v1, p0, Ly0/c1;->j:I

    iget v4, p0, Ly0/c1;->i:I

    iget-object v5, p0, Ly0/c1;->h:Landroid/view/View;

    iget-object v6, p0, Ly0/c1;->e:Landroid/view/ViewGroup;

    iget-object v7, p0, Ly0/c1;->l:Ljava/lang/Object;

    check-cast v7, Lcn/l;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, v7

    goto :goto_1

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ly0/c1;->l:Ljava/lang/Object;

    check-cast p1, Lcn/l;

    iget-object v1, p0, Ly0/c1;->m:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_6

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const-string v7, "getChildAt(index)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Ly0/c1;->l:Ljava/lang/Object;

    iput-object v1, p0, Ly0/c1;->e:Landroid/view/ViewGroup;

    iput-object v6, p0, Ly0/c1;->h:Landroid/view/View;

    iput v5, p0, Ly0/c1;->i:I

    iput v4, p0, Ly0/c1;->j:I

    iput v3, p0, Ly0/c1;->k:I

    invoke-virtual {p1, v6, p0}, Lcn/l;->a(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v0, :cond_3

    return-object v0

    :cond_3
    move-object v8, v6

    move-object v6, v1

    move v1, v4

    move v4, v5

    move-object v5, v8

    :goto_1
    instance-of v7, v5, Landroid/view/ViewGroup;

    if-eqz v7, :cond_5

    check-cast v5, Landroid/view/ViewGroup;

    invoke-static {v5}, Lk9/a;->H(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v5

    iput-object p1, p0, Ly0/c1;->l:Ljava/lang/Object;

    iput-object v6, p0, Ly0/c1;->e:Landroid/view/ViewGroup;

    const/4 v7, 0x0

    iput-object v7, p0, Ly0/c1;->h:Landroid/view/View;

    iput v4, p0, Ly0/c1;->i:I

    iput v1, p0, Ly0/c1;->j:I

    iput v2, p0, Ly0/c1;->k:I

    invoke-virtual {p1, v5, p0}, Lcn/l;->b(Ly0/b1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_4

    return-object v0

    :cond_4
    move-object v5, v6

    move-object v6, p1

    :goto_2
    move-object p1, v6

    move-object v8, v5

    move v5, v1

    move-object v1, v8

    goto :goto_3

    :cond_5
    move v5, v1

    move-object v1, v6

    :goto_3
    add-int/2addr v4, v3

    move v8, v5

    move v5, v4

    move v4, v8

    goto :goto_0

    :cond_6
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
