.class public final Leb/v;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Leb/o0;


# direct methods
.method public constructor <init>(Leb/o0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/v;->h:Leb/o0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Leb/v;

    iget-object p0, p0, Leb/v;->h:Leb/o0;

    invoke-direct {v0, p0, p2}, Leb/v;-><init>(Leb/o0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Leb/v;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/String;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/v;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/v;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/v;->e:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iget-object p0, p0, Leb/v;->h:Leb/o0;

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {v0}, Leb/w2;->i()Z

    move-result v0

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    iput-object p1, p0, Leb/o0;->s:Ljava/lang/String;

    const-string v0, "3"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    iget p1, p1, Lhb/i0;->P:I

    const/4 v0, 0x0

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p1

    iget-object p1, p1, Leb/w2;->h:Leb/u1;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Leb/s1;->getTitleView()Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isFocused()Z

    move-result p1

    if-ne p1, v2, :cond_1

    move p1, v2

    goto :goto_0

    :cond_1
    move p1, v0

    :goto_0
    if-eqz p1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v0

    :goto_1
    if-eqz v2, :cond_3

    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p1

    iget-object p1, p1, Leb/w2;->h:Leb/u1;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Leb/s1;->getTitleView()Landroid/widget/EditText;

    move-result-object p1

    if-eqz p1, :cond_3

    const/4 v2, 0x6

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->onEditorAction(I)V

    :cond_3
    invoke-virtual {p0}, Leb/o0;->p()Leb/w2;

    move-result-object p0

    iget-object p0, p0, Leb/w2;->h:Leb/u1;

    if-eqz p0, :cond_5

    iget-object p1, p0, Leb/u1;->p:Lcom/honeyspace/ui/common/tips/TipPopup;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/tips/TipPopup;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/tips/TipPopup;->dismiss(Z)V

    :cond_4
    const/4 p1, 0x0

    iput-object p1, p0, Leb/u1;->p:Lcom/honeyspace/ui/common/tips/TipPopup;

    :cond_5
    return-object v1
.end method
