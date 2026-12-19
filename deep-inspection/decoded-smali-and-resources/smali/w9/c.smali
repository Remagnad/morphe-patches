.class public final Lw9/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lw9/d;

.field public final synthetic j:Landroid/content/Context;

.field public final synthetic k:Landroid/net/Uri;

.field public final synthetic l:I

.field public final synthetic m:Ljava/lang/String;

.field public final synthetic n:Z

.field public final synthetic o:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final synthetic p:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lw9/c;->i:Lw9/d;

    iput-object p2, p0, Lw9/c;->j:Landroid/content/Context;

    iput-object p3, p0, Lw9/c;->k:Landroid/net/Uri;

    iput p4, p0, Lw9/c;->l:I

    iput-object p5, p0, Lw9/c;->m:Ljava/lang/String;

    iput-boolean p6, p0, Lw9/c;->n:Z

    iput-object p7, p0, Lw9/c;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p8, p0, Lw9/c;->p:Landroid/net/Uri;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 11

    new-instance v10, Lw9/c;

    iget-object v1, p0, Lw9/c;->i:Lw9/d;

    iget-object v2, p0, Lw9/c;->j:Landroid/content/Context;

    iget-object v3, p0, Lw9/c;->k:Landroid/net/Uri;

    iget v4, p0, Lw9/c;->l:I

    iget-object v5, p0, Lw9/c;->m:Ljava/lang/String;

    iget-boolean v6, p0, Lw9/c;->n:Z

    iget-object v7, p0, Lw9/c;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v8, p0, Lw9/c;->p:Landroid/net/Uri;

    move-object v0, v10

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lw9/c;-><init>(Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v10, Lw9/c;->h:Ljava/lang/Object;

    return-object v10
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lw9/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lw9/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lw9/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lw9/c;->e:I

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

    iget-object p1, p0, Lw9/c;->h:Ljava/lang/Object;

    move-object v4, p1

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    sget-object p1, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Lw9/b;

    iget-object v5, p0, Lw9/c;->i:Lw9/d;

    iget-object v6, p0, Lw9/c;->j:Landroid/content/Context;

    iget-object v7, p0, Lw9/c;->k:Landroid/net/Uri;

    iget v8, p0, Lw9/c;->l:I

    iget-object v9, p0, Lw9/c;->m:Ljava/lang/String;

    iget-boolean v10, p0, Lw9/c;->n:Z

    iget-object v11, p0, Lw9/c;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v12, p0, Lw9/c;->p:Landroid/net/Uri;

    const/4 v13, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v13}, Lw9/b;-><init>(Lkotlinx/coroutines/CoroutineScope;Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lw9/c;->e:I

    const-string v2, "getDrawableFromUri"

    invoke-virtual {p1, v2, v1, p0}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTagSuspend(Ljava/lang/String;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
