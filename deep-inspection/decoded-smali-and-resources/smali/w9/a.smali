.class public final Lw9/a;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lw9/d;

.field public final synthetic h:Landroid/content/Context;

.field public final synthetic i:Landroid/net/Uri;

.field public final synthetic j:I

.field public final synthetic k:Ljava/lang/String;

.field public final synthetic l:Z

.field public final synthetic m:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final synthetic n:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lw9/a;->e:Lw9/d;

    iput-object p2, p0, Lw9/a;->h:Landroid/content/Context;

    iput-object p3, p0, Lw9/a;->i:Landroid/net/Uri;

    iput p4, p0, Lw9/a;->j:I

    iput-object p5, p0, Lw9/a;->k:Ljava/lang/String;

    iput-boolean p6, p0, Lw9/a;->l:Z

    iput-object p7, p0, Lw9/a;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object p8, p0, Lw9/a;->n:Landroid/net/Uri;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p9}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    new-instance p1, Lw9/a;

    iget-object v1, p0, Lw9/a;->e:Lw9/d;

    iget-object v2, p0, Lw9/a;->h:Landroid/content/Context;

    iget-object v3, p0, Lw9/a;->i:Landroid/net/Uri;

    iget v4, p0, Lw9/a;->j:I

    iget-object v5, p0, Lw9/a;->k:Ljava/lang/String;

    iget-boolean v6, p0, Lw9/a;->l:Z

    iget-object v7, p0, Lw9/a;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    iget-object v8, p0, Lw9/a;->n:Landroid/net/Uri;

    move-object v0, p1

    move-object v9, p2

    invoke-direct/range {v0 .. v9}, Lw9/a;-><init>(Lw9/d;Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;ZLkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lw9/a;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lw9/a;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lw9/a;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lw9/a;->e:Lw9/d;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lw9/a;->h:Landroid/content/Context;

    iget-object v1, p0, Lw9/a;->i:Landroid/net/Uri;

    iget v2, p0, Lw9/a;->j:I

    iget-object v3, p0, Lw9/a;->k:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lw9/d;->e(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iget-boolean v5, p0, Lw9/a;->l:Z

    iget-object p1, p1, Lw9/d;->a:Lw9/f;

    if-eqz v5, :cond_0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3}, Lw9/f;->b(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1, v4}, Lw9/f;->c(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    :cond_0
    if-nez v4, :cond_2

    iget-object v1, p0, Lw9/a;->n:Landroid/net/Uri;

    if-eqz v1, :cond_1

    invoke-static {v0, v1, v2, v3}, Lw9/d;->e(Landroid/content/Context;Landroid/net/Uri;ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v3}, Lw9/f;->b(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1, v4}, Lw9/f;->c(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.resource://"

    const-string v2, "/2131231288"

    invoke-static {v1, p1, v2}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Landroid/support/v4/media/n;

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    const-string v2, "parse(this)"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Landroid/support/v4/media/n;-><init>(Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/support/v4/media/n;->d(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    :cond_2
    :goto_0
    iget-object p0, p0, Lw9/a;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, v4}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
