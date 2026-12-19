.class public final Lnl/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lnl/m;

.field public final synthetic i:Landroid/view/View;

.field public final synthetic j:Ljava/lang/String;

.field public final synthetic k:Ljava/lang/Long;

.field public final synthetic l:I

.field public final synthetic m:I

.field public final synthetic n:Z


# direct methods
.method public constructor <init>(Lnl/m;Landroid/view/View;Ljava/lang/String;Ljava/lang/Long;IIZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/k;->h:Lnl/m;

    iput-object p2, p0, Lnl/k;->i:Landroid/view/View;

    iput-object p3, p0, Lnl/k;->j:Ljava/lang/String;

    iput-object p4, p0, Lnl/k;->k:Ljava/lang/Long;

    iput p5, p0, Lnl/k;->l:I

    iput p6, p0, Lnl/k;->m:I

    iput-boolean p7, p0, Lnl/k;->n:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9

    new-instance p1, Lnl/k;

    iget-object v1, p0, Lnl/k;->h:Lnl/m;

    iget-object v2, p0, Lnl/k;->i:Landroid/view/View;

    iget-object v3, p0, Lnl/k;->j:Ljava/lang/String;

    iget-object v4, p0, Lnl/k;->k:Ljava/lang/Long;

    iget v5, p0, Lnl/k;->l:I

    iget v6, p0, Lnl/k;->m:I

    iget-boolean v7, p0, Lnl/k;->n:Z

    move-object v0, p1

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lnl/k;-><init>(Lnl/m;Landroid/view/View;Ljava/lang/String;Ljava/lang/Long;IIZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lnl/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lnl/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lnl/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lnl/k;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lnl/k;->h:Lnl/m;

    invoke-virtual {p1}, Lnl/m;->c()Lnl/p;

    move-result-object v3

    iget-object v4, p0, Lnl/k;->i:Landroid/view/View;

    iget-object v1, p0, Lnl/k;->j:Ljava/lang/String;

    if-eqz v1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnl/k;->k:Ljava/lang/Long;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ".png"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lnl/m;->c()Lnl/p;

    move-result-object p1

    invoke-virtual {p1}, Lnl/p;->a()Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v5, p1

    iget v6, p0, Lnl/k;->l:I

    iget v7, p0, Lnl/k;->m:I

    iget-boolean v8, p0, Lnl/k;->n:Z

    iput v2, p0, Lnl/k;->e:I

    move-object v9, p0

    invoke-virtual/range {v3 .. v9}, Lnl/p;->d(Landroid/view/View;Ljava/lang/String;IIZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
