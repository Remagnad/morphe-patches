.class public final Lu9/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lu9/h;

.field public final synthetic i:Lu9/c;


# direct methods
.method public constructor <init>(Lu9/h;Lu9/c;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lu9/e;->h:Lu9/h;

    iput-object p2, p0, Lu9/e;->i:Lu9/c;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lu9/e;

    iget-object v1, p0, Lu9/e;->h:Lu9/h;

    iget-object p0, p0, Lu9/e;->i:Lu9/c;

    invoke-direct {v0, v1, p0, p2}, Lu9/e;-><init>(Lu9/h;Lu9/c;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lu9/e;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/graphics/drawable/Drawable;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lu9/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lu9/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lu9/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lu9/e;->e:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Lu9/e;->i:Lu9/c;

    iget-object v1, v0, Lu9/c;->b:Ljava/lang/String;

    iget v2, v0, Lu9/c;->c:I

    iget-object p0, p0, Lu9/e;->h:Lu9/h;

    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v3

    const-string v4, "collectImageDrawable: "

    const-string v5, " "

    const-string v6, " take="

    invoke-static {v4, v1, v5, v2, v6}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lu9/h;->h:Landroidx/appcompat/widget/q0;

    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v2

    iput-object v2, v1, Landroidx/appcompat/widget/q0;->i:Landroid/view/View;

    iget-object v1, p0, Lu9/h;->h:Landroidx/appcompat/widget/q0;

    iget v0, v0, Lu9/c;->c:I

    iput v0, v1, Landroidx/appcompat/widget/q0;->h:I

    iput-object p1, v1, Landroidx/appcompat/widget/q0;->j:Ljava/lang/Object;

    invoke-virtual {p0}, Lu9/h;->r()Landroid/widget/ImageView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lu9/h;->h:Landroidx/appcompat/widget/q0;

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_0
    if-eqz p1, :cond_1

    iget-object p0, p0, Lu9/h;->e:Lkotlinx/coroutines/Job;

    if-eqz p0, :cond_1

    const/4 p1, 0x1

    const/4 v0, 0x0

    invoke-static {p0, v0, p1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
