.class public final Lhc/e2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lhc/i2;

.field public final synthetic i:Landroid/widget/ImageView;

.field public final synthetic j:I

.field public final synthetic k:Lkotlin/jvm/internal/z;


# direct methods
.method public constructor <init>(Lhc/i2;Landroid/widget/ImageView;ILkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhc/e2;->h:Lhc/i2;

    iput-object p2, p0, Lhc/e2;->i:Landroid/widget/ImageView;

    iput p3, p0, Lhc/e2;->j:I

    iput-object p4, p0, Lhc/e2;->k:Lkotlin/jvm/internal/z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lhc/e2;

    iget-object v1, p0, Lhc/e2;->h:Lhc/i2;

    iget-object v2, p0, Lhc/e2;->i:Landroid/widget/ImageView;

    iget v3, p0, Lhc/e2;->j:I

    iget-object v4, p0, Lhc/e2;->k:Lkotlin/jvm/internal/z;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lhc/e2;-><init>(Lhc/i2;Landroid/widget/ImageView;ILkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/e2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/e2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/e2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhc/e2;->e:I

    iget-object v2, p0, Lhc/e2;->i:Landroid/widget/ImageView;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "this@apply"

    invoke-static {v2, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput v3, p0, Lhc/e2;->e:I

    iget-object p1, p0, Lhc/e2;->h:Lhc/i2;

    iget v1, p0, Lhc/e2;->j:I

    invoke-static {p1, v2, v1, p0}, Lhc/i2;->a(Lhc/i2;Landroid/widget/ImageView;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p0, p0, Lhc/e2;->k:Lkotlin/jvm/internal/z;

    iget-object p0, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast p0, Ljava/lang/CharSequence;

    invoke-virtual {v2, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
