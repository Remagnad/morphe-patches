.class public final Lxf/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lxf/p;

.field public final synthetic i:[B

.field public final synthetic j:Landroid/view/ViewGroup;

.field public final synthetic k:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Lxf/p;[BLandroid/view/ViewGroup;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxf/h;->h:Lxf/p;

    iput-object p2, p0, Lxf/h;->i:[B

    iput-object p3, p0, Lxf/h;->j:Landroid/view/ViewGroup;

    iput-object p4, p0, Lxf/h;->k:Landroid/os/Bundle;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lxf/h;

    iget-object v1, p0, Lxf/h;->h:Lxf/p;

    iget-object v2, p0, Lxf/h;->i:[B

    iget-object v3, p0, Lxf/h;->j:Landroid/view/ViewGroup;

    iget-object v4, p0, Lxf/h;->k:Landroid/os/Bundle;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lxf/h;-><init>(Lxf/p;[BLandroid/view/ViewGroup;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxf/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxf/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxf/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lxf/h;->e:I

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

    iput v2, p0, Lxf/h;->e:I

    sget p1, Lxf/p;->n:F

    iget-object p1, p0, Lxf/h;->h:Lxf/p;

    iget-object v1, p0, Lxf/h;->j:Landroid/view/ViewGroup;

    iget-object v2, p0, Lxf/h;->i:[B

    iget-object v3, p0, Lxf/h;->k:Landroid/os/Bundle;

    invoke-virtual {p1, v1, v2, v3, p0}, Lxf/p;->c(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
