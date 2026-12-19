.class public final Lxd/w0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Z

.field public final synthetic h:Lxd/x0;

.field public final synthetic i:Z


# direct methods
.method public constructor <init>(ZLxd/x0;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-boolean p1, p0, Lxd/w0;->e:Z

    iput-object p2, p0, Lxd/w0;->h:Lxd/x0;

    iput-boolean p3, p0, Lxd/w0;->i:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lxd/w0;

    iget-object v0, p0, Lxd/w0;->h:Lxd/x0;

    iget-boolean v1, p0, Lxd/w0;->i:Z

    iget-boolean p0, p0, Lxd/w0;->e:Z

    invoke-direct {p1, p0, v0, v1, p2}, Lxd/w0;-><init>(ZLxd/x0;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxd/w0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/w0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/w0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p1, p0, Lxd/w0;->e:Z

    const/4 v0, 0x4

    iget-object v1, p0, Lxd/w0;->h:Lxd/x0;

    if-eqz p1, :cond_1

    iget-object p1, v1, Lxd/x0;->g:Landroid/widget/FrameLayout;

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    :goto_0
    iget-boolean p0, p0, Lxd/w0;->i:Z

    if-eqz p0, :cond_3

    iget-object p0, v1, Lxd/x0;->h:Landroid/widget/FrameLayout;

    if-nez p0, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
