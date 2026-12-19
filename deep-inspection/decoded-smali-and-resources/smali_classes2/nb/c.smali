.class public final Lnb/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Landroid/view/View;

.field public final synthetic h:Lcom/honeyspace/sdk/Honey;

.field public final synthetic i:Lnb/f;


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/sdk/Honey;Lnb/f;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnb/c;->e:Landroid/view/View;

    iput-object p2, p0, Lnb/c;->h:Lcom/honeyspace/sdk/Honey;

    iput-object p3, p0, Lnb/c;->i:Lnb/f;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lnb/c;

    iget-object v0, p0, Lnb/c;->h:Lcom/honeyspace/sdk/Honey;

    iget-object v1, p0, Lnb/c;->i:Lnb/f;

    iget-object p0, p0, Lnb/c;->e:Landroid/view/View;

    invoke-direct {p1, p0, v0, v1, p2}, Lnb/c;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/Honey;Lnb/f;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lnb/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lnb/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lnb/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const-string p1, "view"

    iget-object v0, p0, Lnb/c;->e:Landroid/view/View;

    invoke-static {v0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lnb/c;->h:Lcom/honeyspace/sdk/Honey;

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p1

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p0, p0, Lnb/c;->i:Lnb/f;

    iget-object p0, p0, Lnb/f;->j:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, p0, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-static {v0, p1, v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
