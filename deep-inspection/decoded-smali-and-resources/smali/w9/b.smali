.class public final Lw9/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public e:I

.field public final synthetic h:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic i:Lw9/d;

.field public final synthetic j:Landroid/content/Context;

.field public final synthetic k:Landroid/net/Uri;

.field public final synthetic l:I

.field public final synthetic m:Ljava/lang/String;

.field public final synthetic n:Z

.field public final synthetic o:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final synthetic p:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lw9/b;->h:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lw9/b;->i:Lw9/d;

    iput-object p3, p0, Lw9/b;->j:Landroid/content/Context;

    iput-object p4, p0, Lw9/b;->k:Landroid/net/Uri;

    iput p5, p0, Lw9/b;->l:I

    iput-object p6, p0, Lw9/b;->m:Ljava/lang/String;

    iput-boolean p7, p0, Lw9/b;->n:Z

    iput-object p8, p0, Lw9/b;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p9, p0, Lw9/b;->p:Landroid/net/Uri;

    const/4 p1, 0x1

    invoke-direct {p0, p1, p10}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12

    new-instance v11, Lw9/b;

    iget-object v1, p0, Lw9/b;->h:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lw9/b;->i:Lw9/d;

    iget-object v3, p0, Lw9/b;->j:Landroid/content/Context;

    iget-object v4, p0, Lw9/b;->k:Landroid/net/Uri;

    iget v5, p0, Lw9/b;->l:I

    iget-object v6, p0, Lw9/b;->m:Ljava/lang/String;

    iget-boolean v7, p0, Lw9/b;->n:Z

    iget-object v8, p0, Lw9/b;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v9, p0, Lw9/b;->p:Landroid/net/Uri;

    move-object v0, v11

    move-object v10, p1

    invoke-direct/range {v0 .. v10}, Lw9/b;-><init>(Lkotlinx/coroutines/CoroutineScope;Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    return-object v11
.end method

.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1}, Lw9/b;->create(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lw9/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lw9/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lw9/b;->e:I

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

    new-instance p1, Lw9/a;

    iget-object v4, p0, Lw9/b;->i:Lw9/d;

    iget-object v5, p0, Lw9/b;->j:Landroid/content/Context;

    iget-object v6, p0, Lw9/b;->k:Landroid/net/Uri;

    iget v7, p0, Lw9/b;->l:I

    iget-object v8, p0, Lw9/b;->m:Ljava/lang/String;

    iget-boolean v9, p0, Lw9/b;->n:Z

    iget-object v10, p0, Lw9/b;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v11, p0, Lw9/b;->p:Landroid/net/Uri;

    const/4 v12, 0x0

    move-object v3, p1

    invoke-direct/range {v3 .. v12}, Lw9/a;-><init>(Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    iput v2, p0, Lw9/b;->e:I

    const-wide/16 v3, 0x1388

    invoke-static {v3, v4, p1, p0}, Lkotlinx/coroutines/TimeoutKt;->withTimeoutOrNull(JLum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Lmm/n;

    const-string v0, "uri.toString()"

    iget-object v1, p0, Lw9/b;->k:Landroid/net/Uri;

    if-nez p1, :cond_3

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const-string v4, "this as java.lang.String).getBytes(charset)"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x2

    invoke-static {p1, v4}, Landroid/util/Base64;->encode([BI)[B

    move-result-object p1

    const-string v4, "encode(uri.toString().to\u2026eArray(), Base64.NO_WRAP)"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p1, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string p1, "getDrawableFromScope: timeout "

    invoke-virtual {p1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v3, "iconMaker"

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    :cond_3
    iget-object p1, p0, Lw9/b;->h:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    invoke-static {p1, v3, v2, v3}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    iget-object p1, p0, Lw9/b;->i:Lw9/d;

    iget-object p1, p1, Lw9/d;->b:Ljava/util/HashMap;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lw9/b;->j:Landroid/content/Context;

    invoke-static {p0, v1}, Lw9/d;->g(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
