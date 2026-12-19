.class public final Lxf/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/sdk/HoneyScreen;

.field public final synthetic j:Lxf/p;

.field public final synthetic k:Ljava/util/List;

.field public final synthetic l:Landroid/content/res/Configuration;

.field public final synthetic m:I

.field public final synthetic n:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneyScreen;Lxf/p;Ljava/util/List;Landroid/content/res/Configuration;IZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxf/l;->i:Lcom/honeyspace/sdk/HoneyScreen;

    iput-object p2, p0, Lxf/l;->j:Lxf/p;

    iput-object p3, p0, Lxf/l;->k:Ljava/util/List;

    iput-object p4, p0, Lxf/l;->l:Landroid/content/res/Configuration;

    iput p5, p0, Lxf/l;->m:I

    iput-boolean p6, p0, Lxf/l;->n:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9

    new-instance v8, Lxf/l;

    iget-object v1, p0, Lxf/l;->i:Lcom/honeyspace/sdk/HoneyScreen;

    iget-object v2, p0, Lxf/l;->j:Lxf/p;

    iget-object v3, p0, Lxf/l;->k:Ljava/util/List;

    iget-object v4, p0, Lxf/l;->l:Landroid/content/res/Configuration;

    iget v5, p0, Lxf/l;->m:I

    iget-boolean v6, p0, Lxf/l;->n:Z

    move-object v0, v8

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lxf/l;-><init>(Lcom/honeyspace/sdk/HoneyScreen;Lxf/p;Ljava/util/List;Landroid/content/res/Configuration;IZLkotlin/coroutines/Continuation;)V

    iput-object p1, v8, Lxf/l;->h:Ljava/lang/Object;

    return-object v8
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxf/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxf/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxf/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lxf/l;->e:I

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

    iget-object p1, p0, Lxf/l;->h:Ljava/lang/Object;

    move-object v6, p1

    check-cast v6, Lkotlinx/coroutines/CoroutineScope;

    iget-object p1, p0, Lxf/l;->i:Lcom/honeyspace/sdk/HoneyScreen;

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.Honey"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getDrawingFinishingState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Lxf/k;

    iget-object v4, p0, Lxf/l;->j:Lxf/p;

    iget-object v5, p0, Lxf/l;->k:Ljava/util/List;

    iget-object v7, p0, Lxf/l;->l:Landroid/content/res/Configuration;

    iget v8, p0, Lxf/l;->m:I

    iget-boolean v9, p0, Lxf/l;->n:Z

    move-object v3, v1

    invoke-direct/range {v3 .. v9}, Lxf/k;-><init>(Lxf/p;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Landroid/content/res/Configuration;IZ)V

    iput v2, p0, Lxf/l;->e:I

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
