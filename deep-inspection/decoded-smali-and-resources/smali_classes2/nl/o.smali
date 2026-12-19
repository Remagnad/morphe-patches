.class public final Lnl/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Landroid/view/View;

.field public final synthetic h:Landroid/graphics/Canvas;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/graphics/Canvas;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/o;->e:Landroid/view/View;

    iput-object p2, p0, Lnl/o;->h:Landroid/graphics/Canvas;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lnl/o;

    iget-object v0, p0, Lnl/o;->e:Landroid/view/View;

    iget-object p0, p0, Lnl/o;->h:Landroid/graphics/Canvas;

    invoke-direct {p1, v0, p0, p2}, Lnl/o;-><init>(Landroid/view/View;Landroid/graphics/Canvas;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lnl/o;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lnl/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lnl/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lnl/o;->e:Landroid/view/View;

    instance-of v0, p1, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Landroid/widget/FrameLayout;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-static {v0}, Lk9/a;->H(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    sget-object v1, Lof/f1;->G:Lof/f1;

    invoke-static {v0, v1}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v0

    invoke-static {v0}, Lcn/m;->D0(Lcn/g;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->p()V

    :cond_1
    iget-object p0, p0, Lnl/o;->h:Landroid/graphics/Canvas;

    invoke-virtual {p1, p0}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
