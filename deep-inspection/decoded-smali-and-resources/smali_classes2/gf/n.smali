.class public final Lgf/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/ArrayList;

.field public h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

.field public i:Lef/i;

.field public j:Lgf/f;

.field public k:Lum/a;

.field public l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

.field public m:I

.field public final synthetic n:Lef/i;

.field public final synthetic o:Ljava/util/ArrayList;

.field public final synthetic p:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

.field public final synthetic q:Lgf/f;

.field public final synthetic r:Lum/a;


# direct methods
.method public constructor <init>(Lef/i;Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;Lgf/f;Lum/a;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lgf/n;->n:Lef/i;

    iput-object p2, p0, Lgf/n;->o:Ljava/util/ArrayList;

    iput-object p3, p0, Lgf/n;->p:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iput-object p4, p0, Lgf/n;->q:Lgf/f;

    iput-object p5, p0, Lgf/n;->r:Lum/a;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lgf/n;

    iget-object v1, p0, Lgf/n;->n:Lef/i;

    iget-object v2, p0, Lgf/n;->o:Ljava/util/ArrayList;

    iget-object v3, p0, Lgf/n;->p:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iget-object v4, p0, Lgf/n;->q:Lgf/f;

    iget-object v5, p0, Lgf/n;->r:Lum/a;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lgf/n;-><init>(Lef/i;Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;Lgf/f;Lum/a;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lgf/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lgf/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lgf/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lgf/n;->m:I

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    const-string v7, "widgetData"

    const/4 v8, 0x0

    if-eqz v2, :cond_4

    if-eq v2, v6, :cond_3

    if-eq v2, v5, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Lgf/n;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v4, v0, Lgf/n;->k:Lum/a;

    iget-object v5, v0, Lgf/n;->j:Lgf/f;

    iget-object v6, v0, Lgf/n;->i:Lef/i;

    iget-object v7, v0, Lgf/n;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iget-object v9, v0, Lgf/n;->e:Ljava/util/ArrayList;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v14, v4

    move-object v13, v5

    move-object v12, v6

    move-object v11, v7

    move-object v10, v9

    goto/16 :goto_2

    :cond_2
    iget-object v2, v0, Lgf/n;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v5, v0, Lgf/n;->k:Lum/a;

    iget-object v6, v0, Lgf/n;->j:Lgf/f;

    iget-object v9, v0, Lgf/n;->i:Lef/i;

    iget-object v10, v0, Lgf/n;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iget-object v11, v0, Lgf/n;->e:Ljava/util/ArrayList;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_3
    iget-object v2, v0, Lgf/n;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iget-object v6, v0, Lgf/n;->k:Lum/a;

    iget-object v9, v0, Lgf/n;->j:Lgf/f;

    iget-object v10, v0, Lgf/n;->i:Lef/i;

    iget-object v11, v0, Lgf/n;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iget-object v12, v0, Lgf/n;->e:Ljava/util/ArrayList;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v10, v0, Lgf/n;->n:Lef/i;

    iget-object v2, v10, Lef/i;->h:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    if-eqz v2, :cond_8

    iget-object v12, v0, Lgf/n;->o:Ljava/util/ArrayList;

    invoke-static {v12, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v9, Lhf/c;

    invoke-direct {v9, v12, v2, v8}, Lhf/c;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v9}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v9

    new-instance v11, Lue/i1;

    invoke-direct {v11, v6, v12}, Lue/i1;-><init>(ILjava/util/ArrayList;)V

    iput-object v12, v0, Lgf/n;->e:Ljava/util/ArrayList;

    iget-object v13, v0, Lgf/n;->p:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iput-object v13, v0, Lgf/n;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iput-object v10, v0, Lgf/n;->i:Lef/i;

    iget-object v14, v0, Lgf/n;->q:Lgf/f;

    iput-object v14, v0, Lgf/n;->j:Lgf/f;

    iget-object v15, v0, Lgf/n;->r:Lum/a;

    iput-object v15, v0, Lgf/n;->k:Lum/a;

    iput-object v2, v0, Lgf/n;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iput v6, v0, Lgf/n;->m:I

    invoke-interface {v9, v11, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_5

    return-object v1

    :cond_5
    move-object v11, v13

    move-object v9, v14

    move-object v6, v15

    :goto_0
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v13, Lhf/f;

    invoke-direct {v13, v12, v2, v8}, Lhf/f;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v13}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v13

    new-instance v14, Lue/i1;

    invoke-direct {v14, v5, v12}, Lue/i1;-><init>(ILjava/util/ArrayList;)V

    iput-object v12, v0, Lgf/n;->e:Ljava/util/ArrayList;

    iput-object v11, v0, Lgf/n;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iput-object v10, v0, Lgf/n;->i:Lef/i;

    iput-object v9, v0, Lgf/n;->j:Lgf/f;

    iput-object v6, v0, Lgf/n;->k:Lum/a;

    iput-object v2, v0, Lgf/n;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iput v5, v0, Lgf/n;->m:I

    invoke-interface {v13, v14, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v1, :cond_6

    return-object v1

    :cond_6
    move-object v5, v6

    move-object v6, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    :goto_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v11, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Lhf/b;

    invoke-direct {v7, v11, v2, v8}, Lhf/b;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v7}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v7

    new-instance v12, Lue/i1;

    invoke-direct {v12, v4, v11}, Lue/i1;-><init>(ILjava/util/ArrayList;)V

    iput-object v11, v0, Lgf/n;->e:Ljava/util/ArrayList;

    iput-object v10, v0, Lgf/n;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iput-object v9, v0, Lgf/n;->i:Lef/i;

    iput-object v6, v0, Lgf/n;->j:Lgf/f;

    iput-object v5, v0, Lgf/n;->k:Lum/a;

    iput-object v2, v0, Lgf/n;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iput v4, v0, Lgf/n;->m:I

    invoke-interface {v7, v12, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_7

    return-object v1

    :cond_7
    move-object v14, v5

    move-object v13, v6

    move-object v12, v9

    move-object/from16 v16, v11

    move-object v11, v10

    move-object/from16 v10, v16

    :goto_2
    new-instance v4, Lhb/a0;

    const/16 v5, 0xe

    invoke-direct {v4, v5}, Lhb/a0;-><init>(I)V

    new-instance v5, Lma/a0;

    const/4 v6, 0x5

    invoke-direct {v5, v4, v6}, Lma/a0;-><init>(Ljava/util/Comparator;I)V

    new-instance v4, Lma/a0;

    const/4 v6, 0x6

    invoke-direct {v4, v5, v6}, Lma/a0;-><init>(Ljava/util/Comparator;I)V

    invoke-static {v10, v4}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lhf/g;

    invoke-direct {v4, v10, v2, v8}, Lhf/g;-><init>(Ljava/util/List;Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4}, Lkotlinx/coroutines/flow/FlowKt;->flow(Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    new-instance v4, Lgf/l;

    move-object v9, v4

    invoke-direct/range {v9 .. v14}, Lgf/l;-><init>(Ljava/util/ArrayList;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;Lef/i;Lgf/f;Lum/a;)V

    iput-object v8, v0, Lgf/n;->e:Ljava/util/ArrayList;

    iput-object v8, v0, Lgf/n;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandContainer;

    iput-object v8, v0, Lgf/n;->i:Lef/i;

    iput-object v8, v0, Lgf/n;->j:Lgf/f;

    iput-object v8, v0, Lgf/n;->k:Lum/a;

    iput-object v8, v0, Lgf/n;->l:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    iput v3, v0, Lgf/n;->m:I

    invoke-interface {v2, v4, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_8

    return-object v1

    :cond_8
    :goto_3
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
