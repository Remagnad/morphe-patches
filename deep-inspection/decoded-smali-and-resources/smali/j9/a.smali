.class public final Lj9/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;

.field public final synthetic i:Ljava/lang/String;

.field public final synthetic j:J

.field public final synthetic k:Z

.field public final synthetic l:Landroid/os/CancellationSignal;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;Ljava/lang/String;JZLandroid/os/CancellationSignal;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lj9/a;->h:Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;

    iput-object p2, p0, Lj9/a;->i:Ljava/lang/String;

    iput-wide p3, p0, Lj9/a;->j:J

    iput-boolean p5, p0, Lj9/a;->k:Z

    iput-object p6, p0, Lj9/a;->l:Landroid/os/CancellationSignal;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance p1, Lj9/a;

    iget-object v1, p0, Lj9/a;->h:Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;

    iget-object v2, p0, Lj9/a;->i:Ljava/lang/String;

    iget-wide v3, p0, Lj9/a;->j:J

    iget-boolean v5, p0, Lj9/a;->k:Z

    iget-object v6, p0, Lj9/a;->l:Landroid/os/CancellationSignal;

    move-object v0, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lj9/a;-><init>(Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;Ljava/lang/String;JZLandroid/os/CancellationSignal;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lj9/a;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lj9/a;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lj9/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lj9/a;->e:I

    const/4 v2, 0x1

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

    iget-object v1, p0, Lj9/a;->h:Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;

    const-string p1, "decodeKeyword"

    iget-object v3, p0, Lj9/a;->i:Ljava/lang/String;

    invoke-static {v3, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-wide v4, p0, Lj9/a;->j:J

    iget-boolean p1, p0, Lj9/a;->k:Z

    iget-object v6, p0, Lj9/a;->l:Landroid/os/CancellationSignal;

    if-nez v6, :cond_2

    new-instance v6, Landroid/os/CancellationSignal;

    invoke-direct {v6}, Landroid/os/CancellationSignal;-><init>()V

    :cond_2
    iput v2, p0, Lj9/a;->e:I

    move-object v2, v3

    move-wide v3, v4

    move v5, p1

    move-object v7, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;->a(Lcom/honeyspace/search/datamodel/provider/ApplicationProvider;Ljava/lang/String;JZLandroid/os/CancellationSignal;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    return-object p1
.end method
