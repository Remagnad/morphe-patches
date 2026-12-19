.class public final Lfd/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lfd/y;

.field public final synthetic j:I

.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lfd/y;IILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfd/s;->i:Lfd/y;

    iput p2, p0, Lfd/s;->j:I

    iput p3, p0, Lfd/s;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    new-instance v0, Lfd/s;

    iget v1, p0, Lfd/s;->j:I

    iget v2, p0, Lfd/s;->k:I

    iget-object p0, p0, Lfd/s;->i:Lfd/y;

    invoke-direct {v0, p0, v1, v2, p2}, Lfd/s;-><init>(Lfd/y;IILkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lfd/s;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfd/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfd/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfd/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lfd/s;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lfd/s;->h:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lfd/s;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iput-object p1, p0, Lfd/s;->h:Ljava/lang/Object;

    iput v2, p0, Lfd/s;->e:I

    const-wide/16 v3, 0x190

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lfd/s;->i:Lfd/y;

    iget-object v0, p1, Lfd/y;->h:Landroidx/viewpager2/widget/ViewPager2;

    invoke-virtual {v0}, Landroidx/viewpager2/widget/ViewPager2;->getScrollState()I

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p1, Lfd/y;->w:Lfd/d;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    check-cast v0, Lfd/h;

    iget v3, p0, Lfd/s;->j:I

    iget p0, p0, Lfd/s;->k:I

    invoke-virtual {v0, v3, p0}, Lfd/h;->c(II)V

    iget-object v0, p1, Lfd/y;->h:Landroidx/viewpager2/widget/ViewPager2;

    invoke-static {p1, v0, p0}, Lfd/y;->e(Lfd/y;Landroidx/viewpager2/widget/ViewPager2;I)V

    iget-object p0, p1, Lfd/y;->r:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_3

    invoke-static {p0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_3
    iput-object v1, p1, Lfd/y;->r:Lkotlinx/coroutines/Job;

    iget-object v3, p1, Lfd/y;->j:Lkotlinx/coroutines/CoroutineScope;

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lfd/t;

    invoke-direct {v6, p1, v1}, Lfd/t;-><init>(Lfd/y;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    iput-object p0, p1, Lfd/y;->r:Lkotlinx/coroutines/Job;

    goto :goto_1

    :cond_4
    const-string p0, "stackedWidgetDragCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_5
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
