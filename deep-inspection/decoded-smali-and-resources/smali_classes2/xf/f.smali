.class public final Lxf/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/sdk/Honey;

.field public final synthetic j:Lxf/p;

.field public final synthetic k:Ljava/util/List;

.field public final synthetic l:Ljava/lang/String;

.field public final synthetic m:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/Honey;Lxf/p;Ljava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxf/f;->i:Lcom/honeyspace/sdk/Honey;

    iput-object p2, p0, Lxf/f;->j:Lxf/p;

    iput-object p3, p0, Lxf/f;->k:Ljava/util/List;

    iput-object p4, p0, Lxf/f;->l:Ljava/lang/String;

    iput-object p5, p0, Lxf/f;->m:Landroid/view/ViewGroup;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance v7, Lxf/f;

    iget-object v1, p0, Lxf/f;->i:Lcom/honeyspace/sdk/Honey;

    iget-object v2, p0, Lxf/f;->j:Lxf/p;

    iget-object v3, p0, Lxf/f;->k:Ljava/util/List;

    iget-object v4, p0, Lxf/f;->l:Ljava/lang/String;

    iget-object v5, p0, Lxf/f;->m:Landroid/view/ViewGroup;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lxf/f;-><init>(Lcom/honeyspace/sdk/Honey;Lxf/p;Ljava/util/List;Ljava/lang/String;Landroid/view/ViewGroup;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Lxf/f;->h:Ljava/lang/Object;

    return-object v7
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxf/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxf/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxf/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lxf/f;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-eq v1, v2, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_0
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lxf/f;->h:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lxf/f;->i:Lcom/honeyspace/sdk/Honey;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getDrawingFinishingState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Lgf/l;

    iget-object v4, p0, Lxf/f;->j:Lxf/p;

    iget-object v5, p0, Lxf/f;->k:Ljava/util/List;

    iget-object v7, p0, Lxf/f;->l:Ljava/lang/String;

    iget-object v8, p0, Lxf/f;->m:Landroid/view/ViewGroup;

    const/4 v9, 0x2

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lgf/l;-><init>(Ljava/lang/Object;Ljava/util/List;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput v2, p0, Lxf/f;->e:I

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
