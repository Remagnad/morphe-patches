.class public final Lu9/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lu9/o;


# direct methods
.method public constructor <init>(Lu9/o;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lu9/n;->h:Lu9/o;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lu9/n;

    iget-object p0, p0, Lu9/n;->h:Lu9/o;

    invoke-direct {v0, p0, p2}, Lu9/n;-><init>(Lu9/o;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lu9/n;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/graphics/drawable/Drawable;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lu9/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lu9/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lu9/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lu9/n;->e:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;

    iget-object p0, p0, Lu9/n;->h:Lu9/o;

    iget-object p0, p0, Lu9/o;->j:Ld9/l0;

    iget-object p0, p0, Ld9/l0;->n:Landroid/widget/ImageView;

    new-instance v0, Lu9/j;

    const/4 v1, 0x1

    invoke-direct {v0, p0, p1, v1}, Lu9/j;-><init>(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
