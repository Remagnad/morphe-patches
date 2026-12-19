.class public final Lfd/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lfd/y;

.field public final synthetic i:Lcom/honeyspace/ui/common/drag/DragInfo;


# direct methods
.method public constructor <init>(Lfd/y;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfd/o;->h:Lfd/y;

    iput-object p2, p0, Lfd/o;->i:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lfd/o;

    iget-object v0, p0, Lfd/o;->h:Lfd/y;

    iget-object p0, p0, Lfd/o;->i:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-direct {p1, v0, p0, p2}, Lfd/o;-><init>(Lfd/y;Lcom/honeyspace/ui/common/drag/DragInfo;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfd/o;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfd/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfd/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lfd/o;->e:I

    const/4 v3, 0x1

    iget-object v4, v0, Lfd/o;->h:Lfd/y;

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v5, v4, Lfd/y;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

    sget-object v6, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x1c2

    const/4 v15, 0x0

    const/16 v16, 0x17e

    const/16 v17, 0x0

    invoke-static/range {v5 .. v17}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    iget-object v2, v4, Lfd/y;->l:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v5, "AddToHome"

    invoke-static {v2, v5}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getEvent(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v2

    if-eqz v2, :cond_3

    iget-object v5, v0, Lfd/o;->i:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v5

    new-instance v7, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v5, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v6

    invoke-interface {v7, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    const/4 v10, 0x0

    const/16 v11, 0xc

    const/4 v12, 0x0

    new-instance v5, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;

    const/4 v8, 0x1

    const/4 v9, 0x0

    move-object v6, v5

    invoke-direct/range {v6 .. v12}, Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;-><init>(Ljava/util/List;ZZLjava/lang/String;ILkotlin/jvm/internal/f;)V

    iput v3, v0, Lfd/o;->e:I

    invoke-interface {v2, v5, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_3

    return-object v1

    :cond_3
    :goto_1
    iget-object v0, v4, Lfd/y;->w:Lfd/d;

    if-eqz v0, :cond_4

    iget v1, v4, Lfd/y;->x:I

    check-cast v0, Lfd/h;

    iget-object v0, v0, Lfd/h;->k:Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/stackedwidget/viewmodel/StackedWidgetViewModel;->t(I)V

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    :cond_4
    const-string v0, "stackedWidgetDragCallback"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method
