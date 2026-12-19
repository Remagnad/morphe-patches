.class public final Leb/k;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Leb/o0;

.field public final synthetic i:Lcb/n;


# direct methods
.method public constructor <init>(Leb/o0;Lcb/n;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/k;->h:Leb/o0;

    iput-object p2, p0, Leb/k;->i:Lcb/n;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Leb/k;

    iget-object v0, p0, Leb/k;->h:Leb/o0;

    iget-object p0, p0, Leb/k;->i:Lcb/n;

    invoke-direct {p1, v0, p0, p2}, Leb/k;-><init>(Leb/o0;Lcb/n;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/k;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/k;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/k;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Leb/k;->e:I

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

    iput v2, p0, Leb/k;->e:I

    const-wide/16 v1, 0x64

    invoke-static {v1, v2, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    iget-object p1, p0, Leb/k;->h:Leb/o0;

    invoke-virtual {p1}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    iget v0, v0, Lhb/i0;->E:I

    invoke-virtual {p1}, Leb/o0;->n()Lhb/i0;

    move-result-object v1

    iget v1, v1, Lhb/i0;->F:I

    mul-int/2addr v0, v1

    iget-object p0, p0, Leb/k;->i:Lcb/n;

    invoke-virtual {p0}, Lcb/n;->e()I

    move-result v1

    div-int/2addr v1, v0

    const/16 v0, 0xe

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {p1, v1, v2, v3, v0}, Leb/o0;->x(Leb/o0;ILcom/honeyspace/sdk/HoneyState;ZI)V

    invoke-virtual {p1}, Leb/o0;->p()Leb/w2;

    move-result-object v0

    invoke-virtual {p0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    iget-object v0, v0, Leb/w2;->h:Leb/u1;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Leb/s1;->getOpenFolderFRView()Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getAdapter()Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getCurrentPage()I

    move-result v0

    invoke-virtual {v4, v1, v0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->findViewById(II)Landroid/view/View;

    move-result-object v0

    goto :goto_1

    :cond_3
    move-object v0, v2

    :goto_1
    instance-of v1, v0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v1, :cond_4

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_2

    :cond_4
    move-object v0, v2

    :goto_2
    sget-object v1, Lmm/n;->a:Lmm/n;

    if-eqz v0, :cond_5

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/iconview/IconView;->startBounceAnimation(Z)V

    invoke-virtual {p1}, Leb/o0;->n()Lhb/i0;

    move-result-object v0

    invoke-virtual {p0}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p0

    iput p0, v0, Lhb/i0;->c0:I

    move-object v2, v1

    :cond_5
    if-nez v2, :cond_6

    invoke-virtual {p1}, Leb/o0;->n()Lhb/i0;

    move-result-object p0

    invoke-virtual {p0}, Lhb/i0;->x0()V

    :cond_6
    return-object v1
.end method
