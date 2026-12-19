.class public final Lie/z;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:Lie/b0;

.field public final synthetic h:Ljava/lang/ref/WeakReference;

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final synthetic j:Lsf/b;


# direct methods
.method public constructor <init>(Lie/b0;Ljava/lang/ref/WeakReference;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lsf/b;)V
    .locals 0

    iput-object p1, p0, Lie/z;->e:Lie/b0;

    iput-object p2, p0, Lie/z;->h:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lie/z;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p4, p0, Lie/z;->j:Lsf/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p2, Lie/y;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lie/y;

    iget v1, v0, Lie/y;->k:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lie/y;->k:I

    goto :goto_0

    :cond_0
    new-instance v0, Lie/y;

    invoke-direct {v0, p0, p2}, Lie/y;-><init>(Lie/z;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lie/y;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lie/y;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lie/y;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object p1, v0, Lie/y;->e:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;

    const/4 v2, 0x3

    iget-object v4, p0, Lie/z;->h:Ljava/lang/ref/WeakReference;

    const/4 v5, 0x0

    iget-object v6, p0, Lie/z;->e:Lie/b0;

    if-eqz p2, :cond_8

    const-string p0, "OverviewToggleEvent"

    invoke-static {v6, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lie/f;

    if-eqz p0, :cond_d

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "rv.context"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p2, Ltf/d;

    invoke-direct {p2, p1}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p1, Ltf/a;

    invoke-direct {p1}, Ltf/a;-><init>()V

    const-string v0, "Direct switch previous app"

    iput-object v0, p1, Ltf/a;->a:Ljava/lang/String;

    invoke-static {p2, p1}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    const-string p1, "handleToggleRecents"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/f;->g()V

    iget-object p1, p0, Lie/f;->l:Lqe/p;

    if-eqz p1, :cond_3

    iget-object p1, p1, Lqe/p;->q:Lqe/k;

    iput-boolean v3, p1, Lqe/k;->G:Z

    :cond_3
    invoke-virtual {p0}, Lie/f;->getRunningTaskId()I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-nez p1, :cond_4

    invoke-static {p0, v5, v2}, Lie/f;->j(Lie/f;II)V

    goto/16 :goto_2

    :cond_4
    invoke-virtual {p0, v5}, Lie/f;->q(I)V

    goto/16 :goto_2

    :cond_5
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_2

    :cond_6
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    if-ne p1, v3, :cond_7

    invoke-virtual {p0, v5}, Lie/f;->q(I)V

    goto/16 :goto_2

    :cond_7
    invoke-virtual {p0, v3}, Lie/f;->q(I)V

    goto/16 :goto_2

    :cond_8
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    if-eqz p2, :cond_a

    const-string p0, "OverviewHidden"

    invoke-static {v6, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lie/f;

    if-eqz p0, :cond_d

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromAltTab()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromHomeKey()Z

    move-result p2

    if-nez p2, :cond_9

    const-string p2, "OverviewHidden triggeredFromAltTab"

    invoke-static {v6, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/f;->o()V

    :cond_9
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromHomeKey()Z

    move-result p2

    if-eqz p2, :cond_d

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromAltTab()Z

    move-result p1

    if-nez p1, :cond_d

    const-string p1, "OverviewHidden triggeredFromHomeKey"

    invoke-static {v6, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0, v5, v2}, Lie/f;->j(Lie/f;II)V

    goto :goto_2

    :cond_a
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$ScreenTurningOff;

    iget-object v7, p0, Lie/z;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p2, :cond_b

    const-string p0, "ScreenTurningOff"

    invoke-static {v6, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v7, v5, v2}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->r(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;II)V

    goto :goto_2

    :cond_b
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$PipStart;

    if-eqz p2, :cond_d

    const-string p2, "PipStart"

    invoke-static {v6, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lie/f;

    if-eqz p2, :cond_d

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->m()V

    const/4 v2, 0x0

    invoke-virtual {p2, v2}, Lie/f;->b(F)V

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object p2

    iput-object p1, v0, Lie/y;->e:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    iput-object v7, v0, Lie/y;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput v3, v0, Lie/y;->k:I

    iget-object p0, p0, Lie/z;->j:Lsf/b;

    invoke-virtual {p0, p2, v0}, Lsf/c;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_c

    return-object v1

    :cond_c
    move-object p0, v7

    :goto_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$PipStart;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$PipStart;->getTaskId()I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p0, p2, p1, v3}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->l(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Ljava/util/List;II)V

    :cond_d
    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    invoke-virtual {p0, p1, p2}, Lie/z;->a(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
