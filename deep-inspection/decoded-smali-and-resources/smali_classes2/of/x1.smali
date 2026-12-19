.class public final Lof/x1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

.field public final synthetic j:Landroid/content/Context;

.field public final synthetic k:I

.field public final synthetic l:Landroid/graphics/Point;

.field public final synthetic m:Z

.field public final synthetic n:Lof/n2;

.field public final synthetic o:Llf/h0;

.field public final synthetic p:Ljava/lang/Boolean;

.field public final synthetic q:Lkotlin/jvm/internal/z;

.field public final synthetic r:Lcom/honeyspace/ui/common/CellLayout;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;Landroid/content/Context;ILandroid/graphics/Point;ZLof/n2;Llf/h0;Ljava/lang/Boolean;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/common/CellLayout;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lof/x1;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    iput-object p2, p0, Lof/x1;->j:Landroid/content/Context;

    iput p3, p0, Lof/x1;->k:I

    iput-object p4, p0, Lof/x1;->l:Landroid/graphics/Point;

    iput-boolean p5, p0, Lof/x1;->m:Z

    iput-object p6, p0, Lof/x1;->n:Lof/n2;

    iput-object p7, p0, Lof/x1;->o:Llf/h0;

    iput-object p8, p0, Lof/x1;->p:Ljava/lang/Boolean;

    iput-object p9, p0, Lof/x1;->q:Lkotlin/jvm/internal/z;

    iput-object p10, p0, Lof/x1;->r:Lcom/honeyspace/ui/common/CellLayout;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 13

    new-instance v12, Lof/x1;

    iget-object v1, p0, Lof/x1;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    iget-object v2, p0, Lof/x1;->j:Landroid/content/Context;

    iget v3, p0, Lof/x1;->k:I

    iget-object v4, p0, Lof/x1;->l:Landroid/graphics/Point;

    iget-boolean v5, p0, Lof/x1;->m:Z

    iget-object v6, p0, Lof/x1;->n:Lof/n2;

    iget-object v7, p0, Lof/x1;->o:Llf/h0;

    iget-object v8, p0, Lof/x1;->p:Ljava/lang/Boolean;

    iget-object v9, p0, Lof/x1;->q:Lkotlin/jvm/internal/z;

    iget-object v10, p0, Lof/x1;->r:Lcom/honeyspace/ui/common/CellLayout;

    move-object v0, v12

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lof/x1;-><init>(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;Landroid/content/Context;ILandroid/graphics/Point;ZLof/n2;Llf/h0;Ljava/lang/Boolean;Lkotlin/jvm/internal/z;Lcom/honeyspace/ui/common/CellLayout;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v12, Lof/x1;->h:Ljava/lang/Object;

    return-object v12
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/x1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/x1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/x1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lof/x1;->e:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x1

    iget-object v6, v0, Lof/x1;->l:Landroid/graphics/Point;

    const/4 v7, 0x2

    const-string v8, "context"

    iget-object v11, v0, Lof/x1;->j:Landroid/content/Context;

    iget-object v9, v0, Lof/x1;->o:Llf/h0;

    iget-object v15, v0, Lof/x1;->n:Lof/n2;

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v7, :cond_0

    iget-object v1, v0, Lof/x1;->h:Ljava/lang/Object;

    check-cast v1, Landroid/appwidget/AppWidgetHostView;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v5, v15

    goto/16 :goto_5

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v2, p1

    goto/16 :goto_1

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Lof/x1;->h:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/CoroutineScope;

    iget-boolean v2, v0, Lof/x1;->m:Z

    iget v10, v0, Lof/x1;->k:I

    iget-object v12, v0, Lof/x1;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    if-eqz v12, :cond_3

    goto :goto_0

    :cond_3
    new-instance v12, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;

    invoke-static {v11, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v12, v11}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v10, v6}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->getLauncherAppWidgetInfo(ILandroid/graphics/Point;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v12

    if-nez v12, :cond_5

    if-eqz v2, :cond_4

    const/4 v12, 0x0

    goto :goto_0

    :cond_4
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v9, Llf/h0;->o:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Delete widget that has invalid widget info , widgetId : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  component : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v9}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    const-string v1, "by frv - invalid widget"

    iget-object v2, v15, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v2, v1, v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->B0(Ljava/lang/String;Ljava/util/List;)V

    return-object v3

    :cond_5
    :goto_0
    if-eqz v2, :cond_6

    iget-object v2, v15, Lof/n2;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-static {v11, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->createDummyWidget(Landroid/content/Context;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object v2

    goto :goto_2

    :cond_6
    iget-object v2, v15, Lof/n2;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    invoke-static {v11, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v11, v10, v12}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->createWidgetView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v2

    sget-object v10, Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;->INSTANCE:Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;

    invoke-virtual {v10, v2}, Lcom/honeyspace/ui/common/reflection/AppWidgetHostViewReflection;->getRemoteViewMode(Landroid/appwidget/AppWidgetHostView;)I

    move-result v10

    if-ne v10, v7, :cond_8

    const-string v2, "Remote view has error so try to retrieve it from main thread"

    invoke-static {v15, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    invoke-virtual {v2}, Lkotlinx/coroutines/MainCoroutineDispatcher;->getImmediate()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v2

    new-instance v10, Lof/w1;

    iget-object v13, v0, Lof/x1;->n:Lof/n2;

    iget-object v14, v0, Lof/x1;->j:Landroid/content/Context;

    iget v5, v0, Lof/x1;->k:I

    const/16 v21, 0x0

    move-object/from16 v16, v10

    move-object/from16 v17, v13

    move-object/from16 v18, v14

    move/from16 v19, v5

    move-object/from16 v20, v12

    invoke-direct/range {v16 .. v21}, Lof/w1;-><init>(Lof/n2;Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;Lkotlin/coroutines/Continuation;)V

    iput v4, v0, Lof/x1;->e:I

    invoke-static {v2, v10, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_7

    return-object v1

    :cond_7
    :goto_1
    check-cast v2, Landroid/appwidget/AppWidgetHostView;

    :cond_8
    :goto_2
    instance-of v4, v2, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v4, :cond_9

    move-object v5, v2

    check-cast v5, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    iget v10, v9, Llf/h0;->m:I

    invoke-virtual {v5, v10}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setItemId(I)V

    :cond_9
    iget v5, v9, Llf/h0;->p:I

    iget v10, v6, Landroid/graphics/Point;->x:I

    iget v12, v9, Llf/h0;->s:I

    sub-int/2addr v10, v12

    invoke-static {v5, v10}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v9, Llf/h0;->p:I

    iget v5, v9, Llf/h0;->q:I

    iget v6, v6, Landroid/graphics/Point;->y:I

    iget v10, v9, Llf/h0;->t:I

    sub-int/2addr v6, v10

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    iput v5, v9, Llf/h0;->q:I

    iget-object v5, v15, Lof/n2;->m:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget v10, v0, Lof/x1;->k:I

    invoke-static {v11, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v12, v9, Llf/h0;->p:I

    iget v13, v9, Llf/h0;->q:I

    iget-object v14, v0, Lof/x1;->l:Landroid/graphics/Point;

    if-eqz v4, :cond_a

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    goto :goto_3

    :cond_a
    const/4 v4, 0x0

    :goto_3
    if-eqz v4, :cond_b

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->isSmartSuggestion()Z

    move-result v4

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v4

    goto :goto_4

    :cond_b
    const/4 v4, 0x0

    :goto_4
    const/4 v6, 0x0

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v16

    iget-object v6, v0, Lof/x1;->p:Ljava/lang/Boolean;

    iget-object v8, v15, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v8}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->j0()Landroid/graphics/Point;

    move-result-object v18

    move-object v9, v5

    move-object v5, v15

    move-object v15, v4

    move-object/from16 v17, v6

    invoke-virtual/range {v9 .. v18}, Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;->updateWidgetSizeRanges(ILandroid/content/Context;IILandroid/graphics/Point;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;Landroid/graphics/Point;)V

    iget-object v4, v0, Lof/x1;->q:Lkotlin/jvm/internal/z;

    iget-object v4, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v4, Lkotlin/coroutines/CoroutineContext;

    new-instance v6, Lof/u1;

    iget-object v8, v0, Lof/x1;->r:Lcom/honeyspace/ui/common/CellLayout;

    iget-object v9, v0, Lof/x1;->o:Llf/h0;

    iget-object v10, v0, Lof/x1;->n:Lof/n2;

    iget-object v11, v0, Lof/x1;->j:Landroid/content/Context;

    iget v12, v0, Lof/x1;->k:I

    iget-object v13, v0, Lof/x1;->l:Landroid/graphics/Point;

    const/16 v30, 0x0

    move-object/from16 v22, v6

    move-object/from16 v23, v8

    move-object/from16 v24, v2

    move-object/from16 v25, v9

    move-object/from16 v26, v10

    move-object/from16 v27, v11

    move/from16 v28, v12

    move-object/from16 v29, v13

    invoke-direct/range {v22 .. v30}, Lof/u1;-><init>(Lcom/honeyspace/ui/common/CellLayout;Landroid/appwidget/AppWidgetHostView;Llf/h0;Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Lkotlin/coroutines/Continuation;)V

    iput-object v2, v0, Lof/x1;->h:Ljava/lang/Object;

    iput v7, v0, Lof/x1;->e:I

    invoke-static {v4, v6, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_c

    return-object v1

    :cond_c
    move-object v1, v2

    :goto_5
    instance-of v2, v1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz v2, :cond_d

    check-cast v1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    new-instance v2, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    iget-object v7, v0, Lof/x1;->o:Llf/h0;

    const/4 v8, 0x0

    const-string v9, "Widget"

    sget-object v10, Lof/v1;->e:Lof/v1;

    iget-object v11, v5, Lof/n2;->I:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object v12, v5, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object v6, v2

    invoke-direct/range {v6 .. v12}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-interface {v1, v2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    :cond_d
    return-object v3
.end method
