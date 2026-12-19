.class public final Lhc/y;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lhc/h0;

.field public h:Landroid/view/View;

.field public i:Lhc/d0;

.field public j:Lfc/i;

.field public k:I

.field public final synthetic l:Lhc/h0;

.field public final synthetic m:Landroid/view/View;

.field public final synthetic n:Z

.field public final synthetic o:Landroid/view/View;

.field public final synthetic p:Lhc/d0;


# direct methods
.method public constructor <init>(Landroid/view/View;Landroid/view/View;Lhc/d0;Lhc/h0;Lkotlin/coroutines/Continuation;Z)V
    .locals 0

    iput-object p4, p0, Lhc/y;->l:Lhc/h0;

    iput-object p1, p0, Lhc/y;->m:Landroid/view/View;

    iput-boolean p6, p0, Lhc/y;->n:Z

    iput-object p2, p0, Lhc/y;->o:Landroid/view/View;

    iput-object p3, p0, Lhc/y;->p:Lhc/d0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lhc/y;

    iget-object v4, p0, Lhc/y;->l:Lhc/h0;

    iget-object v1, p0, Lhc/y;->m:Landroid/view/View;

    iget-boolean v6, p0, Lhc/y;->n:Z

    iget-object v2, p0, Lhc/y;->o:Landroid/view/View;

    iget-object v3, p0, Lhc/y;->p:Lhc/d0;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v6}, Lhc/y;-><init>(Landroid/view/View;Landroid/view/View;Lhc/d0;Lhc/h0;Lkotlin/coroutines/Continuation;Z)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhc/y;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhc/y;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhc/y;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhc/y;->k:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    iget-object v0, p0, Lhc/y;->j:Lfc/i;

    iget-object v1, p0, Lhc/y;->i:Lhc/d0;

    iget-object v5, p0, Lhc/y;->h:Landroid/view/View;

    iget-object p0, p0, Lhc/y;->e:Lhc/h0;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lhc/y;->l:Lhc/h0;

    iget-object v1, p1, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Lfc/i;

    invoke-virtual {v7}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    iget-object v8, p0, Lhc/y;->m:Landroid/view/View;

    check-cast v8, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v8}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v8

    if-ne v7, v8, :cond_3

    move v7, v4

    goto :goto_0

    :cond_3
    move v7, v3

    :goto_0
    if-eqz v7, :cond_2

    goto :goto_1

    :cond_4
    move-object v5, v6

    :goto_1
    move-object v1, v5

    check-cast v1, Lfc/i;

    if-eqz v1, :cond_b

    iget-object v5, p1, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-boolean v7, p0, Lhc/y;->n:Z

    iget-object v8, p0, Lhc/y;->o:Landroid/view/View;

    if-eqz v7, :cond_7

    move-object v6, v8

    check-cast v6, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v6}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v6

    iput-object p1, p0, Lhc/y;->e:Lhc/h0;

    iput-object v8, p0, Lhc/y;->h:Landroid/view/View;

    iget-object v7, p0, Lhc/y;->p:Lhc/d0;

    iput-object v7, p0, Lhc/y;->i:Lhc/d0;

    iput-object v1, p0, Lhc/y;->j:Lfc/i;

    iput v4, p0, Lhc/y;->k:I

    invoke-virtual {v5, v6, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->H(ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_5

    return-object v0

    :cond_5
    move-object v0, v1

    move-object v1, v7

    move-object v5, v8

    move-object v9, p1

    move-object p1, p0

    move-object p0, v9

    :goto_2
    check-cast p1, Lfc/i;

    if-eqz p1, :cond_6

    iget-object p0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    new-array v2, v2, [Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    aput-object p1, v2, v3

    invoke-virtual {v0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    aput-object p1, v2, v4

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x(Ljava/util/List;)V

    :cond_6
    invoke-virtual {v1, v5}, Lhc/d0;->b(Landroid/view/View;)V

    goto :goto_4

    :cond_7
    iget-object p0, v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v0, p1

    check-cast v0, Lfc/i;

    invoke-virtual {v0}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    move-object v7, v8

    check-cast v7, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v7}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v7

    if-ne v0, v7, :cond_9

    move v0, v4

    goto :goto_3

    :cond_9
    move v0, v3

    :goto_3
    if-eqz v0, :cond_8

    move-object v6, p1

    :cond_a
    check-cast v6, Lfc/i;

    if-eqz v6, :cond_b

    new-array p0, v2, [Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v6}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    aput-object p1, p0, v3

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object p1

    aput-object p1, p0, v4

    invoke-static {p0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-virtual {v5, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->x(Ljava/util/List;)V

    :cond_b
    :goto_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
