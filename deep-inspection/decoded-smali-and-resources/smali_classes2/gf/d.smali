.class public final Lgf/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lgf/f;

.field public h:Ljava/util/Iterator;

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:I

.field public final synthetic l:Lgf/f;


# direct methods
.method public constructor <init>(ILgf/f;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput p1, p0, Lgf/d;->k:I

    iput-object p2, p0, Lgf/d;->l:Lgf/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lgf/d;

    iget v1, p0, Lgf/d;->k:I

    iget-object p0, p0, Lgf/d;->l:Lgf/f;

    invoke-direct {v0, v1, p0, p2}, Lgf/d;-><init>(ILgf/f;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lgf/d;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lgf/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lgf/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lgf/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lgf/d;->i:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget-object v1, p0, Lgf/d;->h:Ljava/util/Iterator;

    iget-object v4, p0, Lgf/d;->e:Lgf/f;

    iget-object v5, p0, Lgf/d;->j:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lgf/d;->j:Ljava/lang/Object;

    move-object v5, p1

    check-cast v5, Lkotlinx/coroutines/flow/FlowCollector;

    iget p1, p0, Lgf/d;->k:I

    invoke-static {v2, p1}, Lk9/c;->X0(II)Lan/c;

    move-result-object p1

    invoke-virtual {p1}, Lan/a;->u()Lan/b;

    move-result-object v1

    iget-object v4, p0, Lgf/d;->l:Lgf/f;

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    move-object p1, v1

    check-cast p1, Lnm/t;

    invoke-virtual {p1}, Lnm/t;->a()I

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p1, Lef/k;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object p1

    iget-object v6, v4, Lgf/f;->b:Landroid/view/LayoutInflater;

    const v7, 0x7f0d009a

    const/4 v8, 0x0

    invoke-static {v6, v7, v8, v2, p1}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lef/k;

    const-string v6, "inflate(inflate, null, false)"

    invoke-static {p1, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v5, p0, Lgf/d;->j:Ljava/lang/Object;

    iput-object v4, p0, Lgf/d;->e:Lgf/f;

    iput-object v1, p0, Lgf/d;->h:Ljava/util/Iterator;

    iput v3, p0, Lgf/d;->i:I

    invoke-interface {v5, p1, p0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
