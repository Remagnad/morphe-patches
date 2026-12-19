.class public final Lof/m0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:J

.field public final synthetic j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

.field public final synthetic k:Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

.field public final synthetic l:Landroid/view/View;

.field public final synthetic m:Lcom/honeyspace/sdk/source/entity/BaseItem;

.field public final synthetic n:Lcom/honeyspace/ui/common/drag/DragType;


# direct methods
.method public constructor <init>(JLcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/drag/DragType;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-wide p1, p0, Lof/m0;->i:J

    iput-object p3, p0, Lof/m0;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iput-object p4, p0, Lof/m0;->k:Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    iput-object p5, p0, Lof/m0;->l:Landroid/view/View;

    iput-object p6, p0, Lof/m0;->m:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iput-object p7, p0, Lof/m0;->n:Lcom/honeyspace/ui/common/drag/DragType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    new-instance v9, Lof/m0;

    iget-wide v1, p0, Lof/m0;->i:J

    iget-object v3, p0, Lof/m0;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget-object v4, p0, Lof/m0;->k:Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    iget-object v5, p0, Lof/m0;->l:Landroid/view/View;

    iget-object v6, p0, Lof/m0;->m:Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v7, p0, Lof/m0;->n:Lcom/honeyspace/ui/common/drag/DragType;

    move-object v0, v9

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lof/m0;-><init>(JLcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/drag/DragType;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v9, Lof/m0;->h:Ljava/lang/Object;

    return-object v9
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lof/m0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lof/m0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lof/m0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lof/m0;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v0, p0, Lof/m0;->h:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lof/m0;->h:Ljava/lang/Object;

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    iput-object p1, p0, Lof/m0;->h:Ljava/lang/Object;

    iput v2, p0, Lof/m0;->e:I

    iget-wide v3, p0, Lof/m0;->i:J

    invoke-static {v3, v4, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v0, :cond_2

    return-object v0

    :cond_2
    move-object v0, p1

    :goto_0
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result p1

    if-eqz p1, :cond_b

    iget-object p1, p0, Lof/m0;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v0, "StackedWidgetEditJob is activated"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->h(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lof/m0;->k:Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    const-string v1, "destView"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, p0, Lof/m0;->l:Landroid/view/View;

    const-string v1, "dragWidget"

    invoke-static {v7, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v8, p0, Lof/m0;->m:Lcom/honeyspace/sdk/source/entity/BaseItem;

    const-string v1, "widgetItem"

    invoke-static {v8, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, p0, Lof/m0;->n:Lcom/honeyspace/ui/common/drag/DragType;

    const-string p0, "dragType"

    invoke-static {v10, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "onWidgetOverlappedOnToTarget"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getDropTargetType()I

    move-result p0

    const/4 v1, 0x0

    iget-object v4, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    const/4 v5, 0x0

    if-nez p0, :cond_6

    instance-of p0, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz p0, :cond_6

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Llf/i0;

    instance-of v9, v6, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    if-eqz v9, :cond_4

    check-cast v6, Lcom/honeyspace/sdk/source/entity/WidgetItem;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/WidgetItem;->getAppWidgetId()I

    move-result v6

    move-object v9, v0

    check-cast v9, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v9}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v9

    if-ne v6, v9, :cond_4

    move v6, v2

    goto :goto_1

    :cond_4
    move v6, v5

    :goto_1
    if-eqz v6, :cond_3

    move-object v1, v4

    :cond_5
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_a

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object p0

    invoke-virtual {p0, v5}, Lpf/k;->d(Z)V

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->F(Llf/i0;)V

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v6

    const/4 v9, 0x1

    invoke-virtual/range {v3 .. v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I(IIILandroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;ZLcom/honeyspace/ui/common/drag/DragType;)V

    goto :goto_3

    :cond_6
    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getDropTargetType()I

    move-result p0

    if-ne p0, v2, :cond_a

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Llf/i0;

    invoke-virtual {v6}, Llf/i0;->getId()I

    move-result v6

    invoke-interface {v0}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getContainerId()I

    move-result v9

    if-ne v6, v9, :cond_8

    move v6, v2

    goto :goto_2

    :cond_8
    move v6, v5

    :goto_2
    if-eqz v6, :cond_7

    move-object v1, v4

    :cond_9
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v6

    const/4 v9, 0x1

    invoke-virtual/range {v3 .. v10}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I(IIILandroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;ZLcom/honeyspace/ui/common/drag/DragType;)V

    :cond_a
    :goto_3
    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->g(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)Lof/a0;

    move-result-object p0

    invoke-virtual {p0}, Lof/a0;->a()V

    :cond_b
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
