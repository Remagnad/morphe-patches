.class public final Lo9/z;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lo9/k0;

.field public final synthetic i:Ll9/a;

.field public final synthetic j:Lg9/v;


# direct methods
.method public constructor <init>(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/z;->h:Lo9/k0;

    iput-object p2, p0, Lo9/z;->i:Ll9/a;

    iput-object p3, p0, Lo9/z;->j:Lg9/v;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lo9/z;

    iget-object v0, p0, Lo9/z;->i:Ll9/a;

    iget-object v1, p0, Lo9/z;->j:Lg9/v;

    iget-object p0, p0, Lo9/z;->h:Lo9/k0;

    invoke-direct {p1, p0, v0, v1, p2}, Lo9/z;-><init>(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lo9/z;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lo9/z;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lo9/z;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lo9/z;->e:I

    iget-object v2, p0, Lo9/z;->j:Lg9/v;

    iget-object v3, p0, Lo9/z;->i:Ll9/a;

    iget-object v4, p0, Lo9/z;->h:Lo9/k0;

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v6, :cond_1

    if-ne v1, v5, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iput v6, p0, Lo9/z;->e:I

    invoke-static {v4, v3, v2, p0}, Lo9/k0;->c(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_0
    iput v5, p0, Lo9/z;->e:I

    invoke-static {v4, v3, v2, p0}, Lo9/k0;->d(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
