.class public final Loc/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Loc/e;

.field public final synthetic h:Z

.field public final synthetic i:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Loc/e;ZLandroid/animation/ValueAnimator;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Loc/b;->e:Loc/e;

    iput-boolean p2, p0, Loc/b;->h:Z

    iput-object p3, p0, Loc/b;->i:Landroid/animation/ValueAnimator;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Loc/b;

    iget-boolean v0, p0, Loc/b;->h:Z

    iget-object v1, p0, Loc/b;->i:Landroid/animation/ValueAnimator;

    iget-object p0, p0, Loc/b;->e:Loc/e;

    invoke-direct {p1, p0, v0, v1, p2}, Loc/b;-><init>(Loc/e;ZLandroid/animation/ValueAnimator;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Loc/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Loc/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Loc/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Loc/b;->e:Loc/e;

    iget-object p1, p1, Loc/e;->e:Loc/k;

    if-eqz p1, :cond_0

    iget-object p1, p1, Loc/k;->c:Ln8/b;

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Loc/b;->h:Z

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    iget-object p0, p0, Loc/b;->i:Landroid/animation/ValueAnimator;

    invoke-virtual {p0}, Landroid/animation/ValueAnimator;->getAnimatedFraction()F

    move-result p0

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Ln8/b;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
