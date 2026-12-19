.class public final Lie/u0;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lqe/a;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Lie/r0;

.field public final B:Lie/r0;

.field public final C:Lie/r0;

.field public final D:Lqh/a;

.field public E:Landroid/animation/AnimatorSet;

.field public e:I

.field public final h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

.field public final j:Landroidx/lifecycle/LifecycleOwner;

.field public final k:Lcom/honeyspace/common/utils/AccessibilityUtils;

.field public final l:Lcom/honeyspace/recents/OverviewEventHandler;

.field public final m:Ljava/lang/String;

.field public final n:Lmm/j;

.field public final o:Ljava/util/ArrayList;

.field public p:Landroidx/recyclerview/widget/RecyclerView;

.field public q:I

.field public final r:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public s:I

.field public t:I

.field public u:Lum/a;

.field public v:Lum/a;

.field public w:Lum/e;

.field public x:Lum/a;

.field public y:Lum/e;

.field public final z:Lqh/a;


# direct methods
.method public constructor <init>(ILcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lie/q1;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 1

    const-string v0, "taskListViewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "lifecycleOwner"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "accessibilityUtils"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventHandler"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput p1, p0, Lie/u0;->e:I

    iput-object p2, p0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p3, p0, Lie/u0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iput-object p4, p0, Lie/u0;->j:Landroidx/lifecycle/LifecycleOwner;

    iput-object p5, p0, Lie/u0;->k:Lcom/honeyspace/common/utils/AccessibilityUtils;

    iput-object p6, p0, Lie/u0;->l:Lcom/honeyspace/recents/OverviewEventHandler;

    const-string p1, "TaskAdapter"

    iput-object p1, p0, Lie/u0;->m:Ljava/lang/String;

    new-instance p1, Lhc/c;

    const/16 p2, 0x16

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lie/u0;->n:Lmm/j;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lie/u0;->o:Ljava/util/ArrayList;

    const/4 p1, -0x1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lie/u0;->r:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 p1, 0x2

    iput p1, p0, Lie/u0;->s:I

    const/4 p1, 0x3

    iput p1, p0, Lie/u0;->t:I

    new-instance p1, Lqh/a;

    invoke-direct {p1}, Lqh/a;-><init>()V

    iput-object p1, p0, Lie/u0;->z:Lqh/a;

    new-instance p1, Lie/r0;

    invoke-direct {p1, p0}, Lie/r0;-><init>(Lie/u0;)V

    iput-object p1, p0, Lie/u0;->A:Lie/r0;

    new-instance p1, Lie/r0;

    invoke-direct {p1, p0}, Lie/r0;-><init>(Lie/u0;)V

    iput-object p1, p0, Lie/u0;->B:Lie/r0;

    new-instance p1, Lie/r0;

    invoke-direct {p1, p0}, Lie/r0;-><init>(Lie/u0;)V

    iput-object p1, p0, Lie/u0;->C:Lie/r0;

    new-instance p1, Lqh/a;

    invoke-direct {p1}, Lqh/a;-><init>()V

    iput-object p1, p0, Lie/u0;->D:Lqh/a;

    return-void
.end method


# virtual methods
.method public final a(I)I
    .locals 6

    iget-object p0, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_5

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lee/b;

    iget-object v3, v3, Lee/b;->a:Ljava/util/List;

    instance-of v4, v3, Ljava/util/Collection;

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v4, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v4, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    const/4 v5, 0x1

    if-ne v4, p1, :cond_2

    move v4, v5

    goto :goto_1

    :cond_2
    move v4, v1

    :goto_1
    if-eqz v4, :cond_1

    goto :goto_3

    :cond_3
    :goto_2
    move v5, v1

    :goto_3
    if-eqz v5, :cond_4

    return v2

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    const/4 p0, -0x1

    return p0
.end method

.method public final b(Ljava/util/List;)V
    .locals 7

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, p0, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v2, 0x0

    const-string v3, "recentsView"

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v4, 0x7f130049

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v4, "recentsView.context.reso\u2026ring(R.string.app_closed)"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Object;

    iget-object v0, v0, Lcom/android/systemui/shared/recents/model/Task;->titleDescription:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    const/4 v6, 0x0

    aput-object v0, v5, v6

    invoke-static {v5, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(format, *args)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    return-void
.end method

.method public final c(I)Z
    .locals 2

    iget-object p0, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lee/b;

    iget-object p0, p0, Lee/b;->c:Lw8/h0;

    iget-object p0, p0, Lw8/h0;->a:Ljava/lang/Object;

    check-cast p0, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :goto_0
    return v1
.end method

.method public final d()Z
    .locals 0

    iget-object p0, p0, Lie/u0;->l:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->getCurrentActivity()Ljava/lang/ref/WeakReference;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->semIsResumed()Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final e(I)Z
    .locals 3

    iget-object p0, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lee/b;

    iget-object p0, p0, Lee/b;->a:Ljava/util/List;

    instance-of v0, p0, Ljava/util/Collection;

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v0, v0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v0, v0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    const/4 v2, 0x1

    if-ne v0, p1, :cond_3

    move v0, v2

    goto :goto_0

    :cond_3
    move v0, v1

    :goto_0
    if-eqz v0, :cond_2

    move v1, v2

    :cond_4
    :goto_1
    return v1
.end method

.method public final f(IIZ)V
    .locals 3

    invoke-virtual {p0}, Lie/u0;->getItemCount()I

    move-result v0

    if-ge p1, v0, :cond_5

    if-gez p1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lee/b;

    iget-object v1, v1, Lee/b;->a:Ljava/util/List;

    iget-object v2, p0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {v2, v1, p3}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->n(Ljava/util/List;Z)V

    if-eqz p3, :cond_1

    iget-object p3, p0, Lie/u0;->k:Lcom/honeyspace/common/utils/AccessibilityUtils;

    invoke-virtual {p3}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isAccessibilityEnabled()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lee/b;

    iget-object p3, p3, Lee/b;->a:Ljava/util/List;

    invoke-virtual {p0, p3}, Lie/u0;->b(Ljava/util/List;)V

    :cond_1
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {p0, p1}, Landroidx/recyclerview/widget/k1;->notifyItemRemoved(I)V

    iget-object p3, p0, Lie/u0;->w:Lum/e;

    const/4 v0, 0x0

    if-eqz p3, :cond_4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lie/u0;->getItemCount()I

    move-result p1

    if-nez p1, :cond_3

    invoke-virtual {p0}, Lie/u0;->d()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p0, p0, Lie/u0;->x:Lum/a;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    goto :goto_0

    :cond_2
    const-string p0, "finishRecentsScreen"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_0
    return-void

    :cond_4
    const-string p0, "updateAllItemsAfterDismiss"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5
    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "onItemRemoved, invalid position "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final g(Lse/r;)V
    .locals 10

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->getBindingAdapterPosition()I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lee/b;

    invoke-virtual {p1, v2, v0}, Lse/r;->r(Lee/b;I)V

    iget-object v2, p0, Lie/u0;->n:Lmm/j;

    invoke-virtual {v2}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getIconSize()I

    move-result v4

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getIconGravity()I

    move-result v5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getIconStarMargin()I

    move-result v6

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneTopMargin()I

    move-result v7

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getSceneStartMargin()I

    move-result v8

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$RecentStyleData;->getTaskViewCoordinate()Landroid/graphics/RectF;

    move-result-object v9

    move-object v3, p1

    invoke-virtual/range {v3 .. v9}, Lse/r;->y(IIIIILandroid/graphics/RectF;)V

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lee/b;

    iget-object v3, v3, Lee/b;->a:Ljava/util/List;

    const/4 v4, 0x0

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v3, v3, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v3}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v3

    iget v5, p0, Lie/u0;->s:I

    iget v6, p0, Lie/u0;->t:I

    iget-object p1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v7, "attach [position: "

    const-string v8, "], taskData size: "

    const-string v9, ", item: "

    invoke-static {v7, v0, v8, v2, v9}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", animReady: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", firstBindingComplete: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", view: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget p1, p0, Lie/u0;->s:I

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-le v2, p1, :cond_1

    sub-int/2addr p1, v3

    if-eq v0, p1, :cond_2

    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v3

    if-ne v0, p1, :cond_3

    :cond_2
    move p1, v3

    goto :goto_0

    :cond_3
    move p1, v4

    :goto_0
    const/4 v2, 0x0

    if-eqz p1, :cond_4

    iget-object p1, p0, Lie/u0;->u:Lum/a;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    iput-object v2, p0, Lie/u0;->u:Lum/a;

    :cond_4
    iget p1, p0, Lie/u0;->t:I

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-le v5, p1, :cond_5

    sub-int/2addr p1, v3

    if-eq v0, p1, :cond_6

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v3

    if-ne v0, p1, :cond_7

    :cond_6
    move v4, v3

    :cond_7
    if-eqz v4, :cond_9

    iget-object p1, p0, Lie/u0;->v:Lum/a;

    if-eqz p1, :cond_9

    iget-object p1, p0, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_8

    new-instance v0, Landroid/support/v4/media/j;

    const/16 v1, 0x8

    invoke-direct {v0, p1, p0, v1}, Landroid/support/v4/media/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p1, v0}, Ly0/y;->a(Landroid/view/View;Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_8
    const-string p0, "recentsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_9
    :goto_1
    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final getItemViewType(I)I
    .locals 0

    iget p0, p0, Lie/u0;->e:I

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lie/u0;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Lse/r;)V
    .locals 7

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroidx/recyclerview/widget/t2;->getBindingAdapterPosition()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lie/u0;->o:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_0

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lee/b;

    iget-object v1, v1, Lee/b;->a:Ljava/util/List;

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v1, v1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    iget-object v3, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v4, "detach [position: "

    const-string v5, "], taskData size: "

    const-string v6, ", item: "

    invoke-static {v4, v0, v5, v2, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", view: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Lse/r;->z()V

    return-void
.end method

.method public final onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lie/u0;->p:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f07018e

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lie/u0;->q:I

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 0

    check-cast p1, Lse/r;

    const-string p0, "holder"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const-string v3, "parent"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    const v4, 0x7f0d0227

    const-string v5, "inflate(inflater, parent, false)"

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    const/4 v7, 0x1

    if-eq v2, v7, :cond_2

    const/4 v7, 0x2

    if-eq v2, v7, :cond_1

    const/4 v4, 0x3

    if-eq v2, v4, :cond_0

    sget v2, Lde/g;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v2

    const v4, 0x7f0d01d0

    invoke-static {v3, v4, v1, v6, v2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lde/g;

    invoke-static {v7, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lse/n;

    iget-object v8, v0, Lie/u0;->j:Landroidx/lifecycle/LifecycleOwner;

    iget-object v9, v0, Lie/u0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v10, v0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget v11, v0, Lie/u0;->q:I

    iget-object v12, v0, Lie/u0;->z:Lqh/a;

    iget-object v13, v0, Lie/u0;->A:Lie/r0;

    iget-object v14, v0, Lie/u0;->C:Lie/r0;

    iget-object v15, v0, Lie/u0;->D:Lqh/a;

    move-object v6, v1

    invoke-direct/range {v6 .. v15}, Lse/n;-><init>(Lde/g;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lqh/a;)V

    goto/16 :goto_0

    :cond_0
    sget v2, Lde/s;->p:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v2

    const v4, 0x7f0d0239

    invoke-static {v3, v4, v1, v6, v2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    move-object v7, v1

    check-cast v7, Lde/s;

    invoke-static {v7, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lse/w;

    iget-object v8, v0, Lie/u0;->j:Landroidx/lifecycle/LifecycleOwner;

    iget-object v9, v0, Lie/u0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v10, v0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget v11, v0, Lie/u0;->q:I

    iget-object v12, v0, Lie/u0;->z:Lqh/a;

    iget-object v13, v0, Lie/u0;->A:Lie/r0;

    iget-object v14, v0, Lie/u0;->B:Lie/r0;

    iget-object v15, v0, Lie/u0;->C:Lie/r0;

    iget-object v0, v0, Lie/u0;->D:Lqh/a;

    move-object v6, v1

    move-object/from16 v16, v0

    invoke-direct/range {v6 .. v16}, Lse/w;-><init>(Lde/s;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lqh/a;)V

    goto/16 :goto_0

    :cond_1
    sget v2, Lde/i;->o:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v2

    invoke-static {v3, v4, v1, v6, v2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lde/i;

    invoke-static {v9, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lse/p;

    iget-object v10, v0, Lie/u0;->j:Landroidx/lifecycle/LifecycleOwner;

    iget-object v11, v0, Lie/u0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v12, v0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget v13, v0, Lie/u0;->q:I

    iget-object v14, v0, Lie/u0;->z:Lqh/a;

    iget-object v15, v0, Lie/u0;->A:Lie/r0;

    iget-object v2, v0, Lie/u0;->B:Lie/r0;

    iget-object v3, v0, Lie/u0;->C:Lie/r0;

    new-instance v4, Lie/s0;

    invoke-direct {v4, v0, v7}, Lie/s0;-><init>(Lie/u0;I)V

    move-object v8, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    invoke-direct/range {v8 .. v18}, Lse/p;-><init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V

    goto :goto_0

    :cond_2
    sget v2, Lde/i;->o:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v2

    invoke-static {v3, v4, v1, v6, v2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Lde/i;

    invoke-static {v9, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lse/b;

    iget-object v10, v0, Lie/u0;->j:Landroidx/lifecycle/LifecycleOwner;

    iget-object v11, v0, Lie/u0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v12, v0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget v13, v0, Lie/u0;->q:I

    iget-object v14, v0, Lie/u0;->z:Lqh/a;

    iget-object v15, v0, Lie/u0;->A:Lie/r0;

    iget-object v2, v0, Lie/u0;->B:Lie/r0;

    iget-object v3, v0, Lie/u0;->C:Lie/r0;

    new-instance v4, Lie/s0;

    invoke-direct {v4, v0, v7}, Lie/s0;-><init>(Lie/u0;I)V

    move-object v8, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    invoke-direct/range {v8 .. v18}, Lse/b;-><init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V

    goto :goto_0

    :cond_3
    sget v2, Lde/i;->o:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v2

    invoke-static {v3, v4, v1, v6, v2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lde/i;

    invoke-static {v8, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lse/j;

    iget-object v9, v0, Lie/u0;->j:Landroidx/lifecycle/LifecycleOwner;

    iget-object v10, v0, Lie/u0;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v11, v0, Lie/u0;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget v12, v0, Lie/u0;->q:I

    iget-object v13, v0, Lie/u0;->z:Lqh/a;

    iget-object v14, v0, Lie/u0;->A:Lie/r0;

    iget-object v15, v0, Lie/u0;->B:Lie/r0;

    iget-object v2, v0, Lie/u0;->C:Lie/r0;

    new-instance v3, Lie/s0;

    invoke-direct {v3, v0, v6}, Lie/s0;-><init>(Lie/u0;I)V

    move-object v7, v1

    move-object/from16 v16, v2

    move-object/from16 v17, v3

    invoke-direct/range {v7 .. v17}, Lse/j;-><init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V

    :goto_0
    return-object v1
.end method

.method public final bridge synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/t2;)V
    .locals 0

    check-cast p1, Lse/r;

    invoke-virtual {p0, p1}, Lie/u0;->g(Lse/r;)V

    return-void
.end method

.method public final bridge synthetic onViewDetachedFromWindow(Landroidx/recyclerview/widget/t2;)V
    .locals 0

    check-cast p1, Lse/r;

    invoke-virtual {p0, p1}, Lie/u0;->h(Lse/r;)V

    return-void
.end method
