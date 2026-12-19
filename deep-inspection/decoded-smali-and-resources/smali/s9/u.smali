.class public final Ls9/u;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lu9/c;

.field public h:I

.field public final synthetic i:Lu9/c;

.field public final synthetic j:Ls9/i0;

.field public final synthetic k:Landroid/content/Context;

.field public final synthetic l:Lc9/i0;


# direct methods
.method public constructor <init>(Lu9/c;Ls9/i0;Landroid/content/Context;Lc9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/u;->i:Lu9/c;

    iput-object p2, p0, Ls9/u;->j:Ls9/i0;

    iput-object p3, p0, Ls9/u;->k:Landroid/content/Context;

    iput-object p4, p0, Ls9/u;->l:Lc9/i0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Ls9/u;

    iget-object v1, p0, Ls9/u;->i:Lu9/c;

    iget-object v2, p0, Ls9/u;->j:Ls9/i0;

    iget-object v3, p0, Ls9/u;->k:Landroid/content/Context;

    iget-object v4, p0, Ls9/u;->l:Lc9/i0;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Ls9/u;-><init>(Lu9/c;Ls9/i0;Landroid/content/Context;Lc9/i0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ls9/u;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ls9/u;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ls9/u;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Ls9/u;->h:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Ls9/u;->e:Lu9/c;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Ls9/u;->j:Ls9/i0;

    iget-object p1, p1, Ls9/i0;->o:Lo9/f;

    iget-object v1, p0, Ls9/u;->i:Lu9/c;

    if-eqz p1, :cond_3

    iget-object v3, p0, Ls9/u;->l:Lc9/i0;

    iget-object v3, v3, Lc9/i0;->j:Ljava/lang/String;

    iput-object v1, p0, Ls9/u;->e:Lu9/c;

    iput v2, p0, Ls9/u;->h:I

    iget-object p0, p0, Ls9/u;->k:Landroid/content/Context;

    invoke-virtual {p1, p0, v3}, Lo9/f;->a(Landroid/content/Context;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    move-object p0, v1

    :goto_0
    check-cast p1, Lkotlinx/coroutines/flow/StateFlow;

    move-object v1, p0

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    iput-object p1, v1, Lu9/c;->B:Lkotlinx/coroutines/flow/StateFlow;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
