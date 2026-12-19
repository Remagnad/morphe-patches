.class public final Lie/q1;
.super Lcom/honeyspace/ui/common/entity/HoneyPot;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnUnhandledKeyEventListener;


# static fields
.field public static final F:Lcom/honeyspace/sdk/source/entity/SettingsKey;


# instance fields
.field public A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

.field public B:Lie/f;

.field public final C:Lmm/j;

.field public D:Landroidx/recyclerview/widget/x1;

.field public E:Lke/d;

.field public final e:Lcom/honeyspace/sdk/HoneySharedData;

.field public gestureEventController:Lie/n;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public gestureRecentViewController:Lie/u;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final h:Lcom/honeyspace/recents/OverviewEventHandler;

.field public final i:Lsf/d;

.field public final j:Lsf/b;

.field public final k:Lsf/e;

.field public final l:Lsf/f;

.field public final m:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final n:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final o:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

.field public overviewCommandController:Lie/b0;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final p:Lsf/a;

.field public final q:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;

.field public final r:Ljava/lang/String;

.field public final s:Landroidx/lifecycle/ViewModelLazy;

.field public final t:Landroidx/lifecycle/ViewModelLazy;

.field public u:Z

.field public v:Z

.field public vibrator:Lre/g;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public w:Z

.field public x:I

.field public y:I

.field public z:Lmm/f;


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v1, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->SECURE:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "key_toggle_plugin"

    invoke-direct {v0, v1, v4, v2, v3}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lie/q1;->F:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/recents/OverviewEventHandler;Lsf/d;Lsf/b;Lsf/e;Lsf/f;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Lsf/a;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "overviewEventHandler"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "needLoadTask"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "subViewsFullscreenProgress"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "suggestedAppsEnabledState"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "suggestedAppsTop"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "styler"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backKeyPressed"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "gestureTouchEventTracker"

    invoke-static {p12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;->HONEY_SPACE:Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/entity/ViewModelRetainPolicy;)V

    iput-object p2, p0, Lie/q1;->e:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p3, p0, Lie/q1;->h:Lcom/honeyspace/recents/OverviewEventHandler;

    iput-object p4, p0, Lie/q1;->i:Lsf/d;

    iput-object p5, p0, Lie/q1;->j:Lsf/b;

    iput-object p6, p0, Lie/q1;->k:Lsf/e;

    iput-object p7, p0, Lie/q1;->l:Lsf/f;

    iput-object p8, p0, Lie/q1;->m:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p9, p0, Lie/q1;->n:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p10, p0, Lie/q1;->o:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    iput-object p11, p0, Lie/q1;->p:Lsf/a;

    iput-object p12, p0, Lie/q1;->q:Lcom/honeyspace/ui/common/gesture/GestureTouchEventTracker;

    const-string p1, "TaskListPot"

    iput-object p1, p0, Lie/q1;->r:Ljava/lang/String;

    new-instance p5, Lie/o1;

    invoke-direct {p5, p0}, Lie/o1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance p4, Lr9/l;

    const/16 p1, 0x13

    invoke-direct {p4, p0, p1}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p1, Landroidx/lifecycle/ViewModelLazy;

    const-class p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-static {p2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p3

    const/4 p10, 0x0

    const/16 p11, 0x8

    const/4 p12, 0x0

    const/4 p6, 0x0

    const/16 p7, 0x8

    const/4 p8, 0x0

    move-object p2, p1

    invoke-direct/range {p2 .. p8}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lie/q1;->s:Landroidx/lifecycle/ViewModelLazy;

    new-instance p9, Lie/p1;

    invoke-direct {p9, p0}, Lie/p1;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;)V

    new-instance p8, Lr9/l;

    const/16 p1, 0x14

    invoke-direct {p8, p0, p1}, Lr9/l;-><init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V

    new-instance p1, Landroidx/lifecycle/ViewModelLazy;

    const-class p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-static {p2}, Lkotlin/jvm/internal/a0;->a(Ljava/lang/Class;)Lkotlin/jvm/internal/e;

    move-result-object p7

    move-object p6, p1

    invoke-direct/range {p6 .. p12}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lbn/c;Lum/a;Lum/a;Lum/a;ILkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lie/q1;->t:Landroidx/lifecycle/ViewModelLazy;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lie/q1;->w:Z

    new-instance p2, Lmm/f;

    const/4 p3, 0x0

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    invoke-direct {p2, p3, p3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object p2, p0, Lie/q1;->z:Lmm/f;

    new-instance p2, Lie/i1;

    invoke-direct {p2, p0, p1}, Lie/i1;-><init>(Lie/q1;I)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lie/q1;->C:Lmm/j;

    return-void
.end method

.method public static final a(Lie/q1;)Z
    .locals 1

    iget-boolean v0, p0, Lie/q1;->u:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lie/q1;->v:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lie/q1;->B:Lie/f;

    if-eqz p0, :cond_0

    instance-of p0, p0, Lie/y1;

    if-nez p0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const-string p0, "recentsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static final b(Lie/q1;)V
    .locals 8

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->W:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v1

    iget v1, v1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->a0:I

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v2

    iget-boolean v2, v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->d0:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onTaskViewAddComplete() => homeIsOnTop: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", enterWith: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", initScrollAfterAddComplete: "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lie/q1;->B:Lie/f;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lie/f;->v()V

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    const/4 v2, 0x1

    iput-boolean v2, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->c0:Z

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->d0:Z

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lie/q1;->e()Lie/u;

    move-result-object v0

    invoke-virtual {v0}, Lie/u;->f()V

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iput-boolean v3, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->d0:Z

    :cond_0
    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object p0

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->W:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/2addr v0, v2

    if-ne v0, v2, :cond_1

    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    if-eqz v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    if-eqz v4, :cond_2

    invoke-static {v4}, Lnm/m;->H0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lee/b;

    if-eqz v4, :cond_2

    iget-object v4, v4, Lee/b;->a:Ljava/util/List;

    if-eqz v4, :cond_2

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v4, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v6, v6, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v6}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    move-object v5, v1

    :cond_3
    if-eqz v5, :cond_4

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v4

    goto :goto_2

    :cond_4
    move v4, v3

    :goto_2
    move v6, v3

    :goto_3
    if-ge v6, v4, :cond_7

    if-nez v6, :cond_5

    const-string v7, ""

    goto :goto_4

    :cond_5
    const-string v7, "; "

    :goto_4
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_6

    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    goto :goto_5

    :cond_6
    move-object v7, v1

    :goto_5
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_7
    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "packageName.toString()"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object v0, v1, v3

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->i:Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ltf/d;

    invoke-direct {v0, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v2, "Enter recents"

    iput-object v2, p0, Ltf/a;->a:Ljava/lang/String;

    iput-object v1, p0, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v0, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    :cond_8
    return-void

    :cond_9
    const-string p0, "recentsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public static final c(Lie/q1;)V
    .locals 10

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "onTaskViewEnterAnimReady"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/q1;->e()Lie/u;

    move-result-object v0

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->W:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0}, Lie/u;->b()I

    move-result v2

    iget v3, v0, Lie/u;->o:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "startAppToRecents, enterWith: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", homeIsOnTop: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", runningTaskId: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v2, -0x1

    if-eqz v1, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    iget v3, v0, Lie/u;->o:I

    :goto_0
    iput v3, v0, Lie/u;->o:I

    invoke-virtual {v0}, Lie/u;->b()I

    move-result v3

    const-string v4, "viewModel"

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x1

    if-ne v3, v8, :cond_1

    goto/16 :goto_4

    :cond_1
    iget v3, v0, Lie/u;->o:I

    if-eq v3, v2, :cond_8

    invoke-virtual {v0}, Lie/u;->b()I

    move-result v3

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    if-nez v1, :cond_4

    iget-object v1, v0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v1, :cond_3

    invoke-virtual {v1, v9}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->p(Z)V

    goto :goto_1

    :cond_3
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_4
    :goto_1
    iget-object v1, v0, Lie/u;->m:Lie/f;

    if-eqz v1, :cond_7

    iget v2, v0, Lie/u;->o:I

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v3

    const-string v8, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter"

    invoke-static {v3, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lie/u0;

    invoke-virtual {v3, v2}, Lie/u0;->e(I)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-virtual {v1}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->x(I)V

    :cond_5
    invoke-virtual {v0}, Lie/u;->b()I

    move-result v1

    if-ne v1, v6, :cond_6

    const-string v1, "onTaskViewAddComplete ENTER_WITH_GESTURE"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_6
    invoke-virtual {v0}, Lie/u;->b()I

    move-result v1

    if-ne v1, v9, :cond_b

    const-string v1, "onTaskViewAddComplete ENTER_WITH_TOGGLE"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_7
    const-string p0, "rv"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_8
    :goto_2
    invoke-virtual {v0}, Lie/u;->b()I

    move-result v1

    if-ne v1, v9, :cond_a

    iget-object v0, v0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v0, :cond_9

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->x(I)V

    goto :goto_3

    :cond_9
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_a
    :goto_3
    move v9, v7

    :cond_b
    :goto_4
    if-eqz v9, :cond_c

    goto/16 :goto_5

    :cond_c
    invoke-virtual {p0}, Lie/q1;->e()Lie/u;

    move-result-object v0

    invoke-virtual {v0}, Lie/u;->b()I

    move-result v1

    const-string v2, "recentsView"

    if-eqz v1, :cond_11

    if-eq v1, v6, :cond_f

    iget-object v1, p0, Lie/q1;->B:Lie/f;

    if-eqz v1, :cond_e

    new-instance v2, Li1/a;

    const/16 v3, 0x19

    invoke-direct {v2, v3, v0, p0}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lie/q1;->e()Lie/u;

    move-result-object p0

    iget-object p0, p0, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz p0, :cond_d

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->e0:Z

    invoke-virtual {v1, p0, v2}, Lie/f;->k(ZLum/a;)Landroid/animation/AnimatorSet;

    move-result-object p0

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_5

    :cond_d
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_e
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_f
    iget-object p0, p0, Lie/q1;->B:Lie/f;

    if-eqz p0, :cond_10

    sget v0, Lie/f;->u:I

    sget-object v0, Lf9/y1;->C:Lf9/y1;

    invoke-virtual {p0, v7, v0}, Lie/f;->k(ZLum/a;)Landroid/animation/AnimatorSet;

    move-result-object p0

    if-eqz p0, :cond_12

    invoke-virtual {p0}, Landroid/animation/AnimatorSet;->start()V

    goto :goto_5

    :cond_10
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_11
    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->Y:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "onTaskViewAddComplete no enter animation, lastPosition: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lie/q1;->d()Lie/n;

    move-result-object v0

    invoke-virtual {v0}, Lie/n;->c()V

    iget-object v0, p0, Lie/q1;->B:Lie/f;

    if-eqz v0, :cond_13

    new-instance v1, Lcom/honeyspace/ui/common/widget/a;

    const/16 v2, 0xd

    invoke-direct {v1, v2, p0}, Lcom/honeyspace/ui/common/widget/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_12
    :goto_5
    return-void

    :cond_13
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method


# virtual methods
.method public final createView()Landroid/view/View;
    .locals 23

    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "createView itemId="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lre/b;

    invoke-direct {v2, v1}, Lre/b;-><init>(Landroid/content/Context;)V

    sput-object v2, Lre/b;->f:Lre/b;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0228

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v1

    check-cast v1, Lde/k;

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v2

    invoke-virtual {v1, v2}, Lde/k;->c(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    invoke-virtual {v1, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance v2, Lkotlin/jvm/internal/x;

    invoke-direct {v2}, Lkotlin/jvm/internal/x;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v5

    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->m0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    iput v5, v2, Lkotlin/jvm/internal/x;->e:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "createView type: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v5, "taskListContainer"

    iget-object v6, v1, Lde/k;->i:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    invoke-static {v6, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v6, v0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    iget-object v5, v1, Lde/k;->e:Lde/a;

    const-string v7, "clearAllContainer"

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v1, Lde/k;->h:Lde/e;

    const-string v8, "emptyMessageContainer"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v8, v2, Lkotlin/jvm/internal/x;->e:I

    invoke-virtual {v0, v5, v7, v8}, Lie/q1;->h(Lde/a;Lde/e;I)V

    const-string v7, "initViewModelObserver"

    invoke-static {v0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->O:Landroidx/lifecycle/MutableLiveData;

    new-instance v8, Lie/g1;

    const/4 v9, 0x1

    invoke-direct {v8, v0, v9}, Lie/g1;-><init>(Lie/q1;I)V

    new-instance v9, Lcom/honeyspace/ui/common/d;

    const/16 v10, 0x14

    invoke-direct {v9, v10, v8}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v7, v0, v9}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->f()Landroidx/lifecycle/MutableLiveData;

    move-result-object v7

    new-instance v8, Lie/g1;

    const/4 v9, 0x2

    invoke-direct {v8, v0, v9}, Lie/g1;-><init>(Lie/q1;I)V

    new-instance v9, Lcom/honeyspace/ui/common/d;

    const/16 v10, 0x15

    invoke-direct {v9, v10, v8}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v7, v0, v9}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->M:Landroidx/lifecycle/MutableLiveData;

    new-instance v8, Lie/g1;

    const/4 v9, 0x3

    invoke-direct {v8, v0, v9}, Lie/g1;-><init>(Lie/q1;I)V

    new-instance v11, Lcom/honeyspace/ui/common/d;

    const/16 v12, 0x16

    invoke-direct {v11, v12, v8}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v7, v0, v11}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v7

    invoke-virtual {v7, v4}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->p(Z)V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v7

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    new-instance v8, Lie/g1;

    const/4 v11, 0x4

    invoke-direct {v8, v0, v11}, Lie/g1;-><init>(Lie/q1;I)V

    new-instance v11, Lcom/honeyspace/ui/common/d;

    const/16 v12, 0x17

    invoke-direct {v11, v12, v8}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v7, v0, v11}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-virtual {v6, v0}, Landroid/view/View;->addOnUnhandledKeyEventListener(Landroid/view/View$OnUnhandledKeyEventListener;)V

    new-instance v7, Le2/a;

    invoke-direct {v7, v10, v0}, Le2/a;-><init>(ILjava/lang/Object;)V

    iget-object v5, v5, Lde/a;->e:Landroid/widget/Button;

    invoke-virtual {v5, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->e()Lie/u;

    move-result-object v5

    invoke-virtual {v5}, Lie/u;->b()I

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v5

    iget-boolean v5, v5, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->c0:Z

    if-eqz v5, :cond_2

    :cond_0
    iget-object v5, v0, Lie/q1;->i:Lsf/d;

    invoke-virtual {v5}, Lh8/p2;->getValue()Ljava/lang/Object;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "onCreate loadTaskListData: "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Lh8/p2;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v7

    invoke-static {v7, v3, v4, v9}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->l(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Ljava/util/List;II)V

    :cond_1
    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v5, v7}, Lh8/p2;->setValue(Ljava/lang/Object;)V

    :cond_2
    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v5

    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->m0:Landroidx/lifecycle/MutableLiveData;

    new-instance v7, Lg1/l;

    const/4 v8, 0x6

    invoke-direct {v7, v2, v0, v8, v1}, Lg1/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/ui/common/d;

    const/16 v8, 0x12

    invoke-direct {v2, v8, v7}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v5, v0, v2}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v9

    const/4 v10, 0x0

    const/16 v16, 0x0

    new-instance v12, Lie/b1;

    invoke-direct {v12, v0, v3}, Lie/b1;-><init>(Lie/q1;Lkotlin/coroutines/Continuation;)V

    const/4 v13, 0x3

    const/16 v19, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x0

    invoke-static/range {v9 .. v14}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->w()V

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lie/d1;

    invoke-direct {v14, v0, v1, v3}, Lie/d1;-><init>(Lie/q1;Lde/k;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    new-instance v2, Lie/e1;

    invoke-direct {v2, v0, v1, v3}, Lie/e1;-><init>(Lie/q1;Lde/k;Lkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    move-object/from16 v20, v2

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v2, Lie/f1;

    invoke-direct {v2, v0, v3}, Lie/f1;-><init>(Lie/q1;Lkotlin/coroutines/Continuation;)V

    iget-object v5, v0, Lie/q1;->p:Lsf/a;

    invoke-static {v5, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    invoke-static {v2, v5}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->q0:Landroidx/lifecycle/MutableLiveData;

    new-instance v5, Lie/g1;

    invoke-direct {v5, v0, v4}, Lie/g1;-><init>(Lie/q1;I)V

    new-instance v4, Lcom/honeyspace/ui/common/d;

    const/16 v7, 0x13

    invoke-direct {v4, v7, v5}, Lcom/honeyspace/ui/common/d;-><init>(ILum/c;)V

    invoke-virtual {v2, v0, v4}, Landroidx/lifecycle/LiveData;->observe(Landroidx/lifecycle/LifecycleOwner;Landroidx/lifecycle/Observer;)V

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v8

    const/4 v9, 0x0

    new-instance v11, Lie/h1;

    invoke-direct {v11, v0, v1, v3}, Lie/h1;-><init>(Lie/q1;Lde/k;Lkotlin/coroutines/Continuation;)V

    const/4 v12, 0x3

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v0

    const-string v1, "root"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final d()Lie/n;
    .locals 0

    iget-object p0, p0, Lie/q1;->gestureEventController:Lie/n;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "gestureEventController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final e()Lie/u;
    .locals 0

    iget-object p0, p0, Lie/q1;->gestureRecentViewController:Lie/u;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "gestureRecentViewController"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f()Lie/u0;
    .locals 0

    iget-object p0, p0, Lie/q1;->C:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lie/u0;

    return-object p0
.end method

.method public final g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;
    .locals 0

    iget-object p0, p0, Lie/q1;->s:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lie/q1;->r:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Lde/a;Lde/e;I)V
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setupViews: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    const-string v4, "containerView"

    const/4 v5, 0x0

    if-eqz v3, :cond_1f

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/view/ViewGroup;->setClipChildren(Z)V

    const/4 v3, 0x4

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eq v2, v9, :cond_2

    if-eq v2, v8, :cond_1

    if-eq v2, v7, :cond_0

    if-eq v2, v3, :cond_0

    new-instance v10, Lie/j0;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11, v5}, Lie/j0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_0

    :cond_0
    new-instance v10, Lie/y1;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11, v5}, Lie/y1;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_0

    :cond_1
    new-instance v10, Lie/n0;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11, v5}, Lie/n0;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    goto :goto_0

    :cond_2
    new-instance v10, Lie/x;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11, v5}, Lie/x;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    :goto_0
    iput-object v10, v0, Lie/q1;->B:Lie/f;

    const/16 v11, 0x11

    invoke-virtual {v10, v11}, Landroid/view/View;->setForegroundGravity(I)V

    iget-object v10, v0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz v10, :cond_1e

    iget-object v11, v0, Lie/q1;->B:Lie/f;

    const-string v12, "recentsView"

    if-eqz v11, :cond_1d

    invoke-virtual {v10, v11, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    iget-object v10, v0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz v10, :cond_1c

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v11

    iget-object v13, v0, Lie/q1;->B:Lie/f;

    if-eqz v13, :cond_1b

    invoke-virtual/range {p2 .. p2}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v14

    const-string v15, "emptyMessageContainer.root"

    invoke-static {v14, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "taskListViewModel"

    invoke-static {v11, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v13, v10, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->j:Landroid/view/View;

    iput-object v14, v10, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->k:Landroid/view/View;

    iget-object v10, v0, Lie/q1;->B:Lie/f;

    if-eqz v10, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v11

    const-string v13, "viewModel"

    invoke-static {v11, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10, v11}, Lie/f;->setTaskListViewModel(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    iget-object v11, v10, Lie/f;->e:Lne/a;

    if-eqz v11, :cond_3

    invoke-virtual {v10}, Lie/f;->getTaskListViewModel()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v10

    invoke-static {v10, v13}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v10, v11, Lne/a;->h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    :cond_3
    invoke-virtual/range {p0 .. p0}, Lie/q1;->f()Lie/u0;

    move-result-object v10

    iput v2, v10, Lie/u0;->e:I

    invoke-virtual/range {p0 .. p0}, Lie/q1;->f()Lie/u0;

    move-result-object v10

    new-instance v11, Lie/j1;

    iget-object v13, v0, Lie/q1;->B:Lie/f;

    if-eqz v13, :cond_19

    invoke-direct {v11, v6, v13}, Lie/j1;-><init>(ILie/f;)V

    new-instance v14, Lie/k1;

    invoke-direct {v14, v13}, Lie/k1;-><init>(Lie/f;)V

    new-instance v13, Lie/j1;

    iget-object v5, v0, Lie/q1;->B:Lie/f;

    if-eqz v5, :cond_18

    invoke-direct {v13, v9, v5}, Lie/j1;-><init>(ILie/f;)V

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v11, v10, Lie/u0;->w:Lum/e;

    iput-object v14, v10, Lie/u0;->x:Lum/a;

    iput-object v13, v10, Lie/u0;->y:Lum/e;

    iget-object v5, v0, Lie/q1;->B:Lie/f;

    if-eqz v5, :cond_17

    invoke-virtual/range {p0 .. p0}, Lie/q1;->f()Lie/u0;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/k1;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "updateLayout: "

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eq v2, v9, :cond_6

    if-eq v2, v8, :cond_5

    if-eq v2, v7, :cond_4

    if-eq v2, v3, :cond_4

    new-instance v5, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    invoke-direct {v5, v6, v9}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(IZ)V

    goto :goto_1

    :cond_4
    new-instance v5, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    invoke-direct {v5, v9, v9}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(IZ)V

    goto :goto_1

    :cond_5
    new-instance v5, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v11, v0, Lie/q1;->o:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    invoke-direct {v5, v10, v11, v13}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/layoutmanager/StackLayoutManager;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Lkotlinx/coroutines/CoroutineScope;)V

    goto :goto_1

    :cond_6
    new-instance v5, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    invoke-direct {v5, v8, v6, v9}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(IIZ)V

    :goto_1
    iput-object v5, v0, Lie/q1;->D:Landroidx/recyclerview/widget/x1;

    iget-object v10, v0, Lie/q1;->B:Lie/f;

    if-eqz v10, :cond_16

    invoke-virtual {v10, v5}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/x1;)V

    iget-object v5, v0, Lie/q1;->E:Lke/d;

    if-eqz v5, :cond_8

    iget-object v10, v0, Lie/q1;->B:Lie/f;

    if-eqz v10, :cond_7

    invoke-virtual {v10, v5}, Landroidx/recyclerview/widget/RecyclerView;->removeItemDecoration(Landroidx/recyclerview/widget/u1;)V

    goto :goto_2

    :cond_7
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_8
    :goto_2
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v10, "context"

    invoke-static {v5, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eq v2, v9, :cond_c

    if-eq v2, v8, :cond_b

    if-eq v2, v7, :cond_a

    if-eq v2, v3, :cond_9

    new-instance v2, Lke/b;

    invoke-direct {v2, v5}, Lke/b;-><init>(Landroid/content/Context;)V

    goto :goto_3

    :cond_9
    new-instance v2, Lke/c;

    invoke-direct {v2, v5, v6}, Lke/c;-><init>(Landroid/content/Context;I)V

    goto :goto_3

    :cond_a
    new-instance v2, Lke/c;

    invoke-direct {v2, v5, v8}, Lke/c;-><init>(Landroid/content/Context;I)V

    goto :goto_3

    :cond_b
    new-instance v2, Lke/c;

    invoke-direct {v2, v5, v9}, Lke/c;-><init>(Landroid/content/Context;I)V

    goto :goto_3

    :cond_c
    new-instance v2, Lke/a;

    invoke-direct {v2, v5}, Lke/a;-><init>(Landroid/content/Context;)V

    :goto_3
    iput-object v2, v0, Lie/q1;->E:Lke/d;

    iget-object v3, v0, Lie/q1;->B:Lie/f;

    if-eqz v3, :cond_15

    invoke-virtual {v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->addItemDecoration(Landroidx/recyclerview/widget/u1;)V

    iget-object v2, v0, Lie/q1;->overviewCommandController:Lie/b0;

    if-eqz v2, :cond_14

    iget-object v3, v0, Lie/q1;->B:Lie/f;

    if-eqz v3, :cond_13

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v5

    iget-object v6, v0, Lie/q1;->h:Lcom/honeyspace/recents/OverviewEventHandler;

    const-string v7, "overviewEventHandler"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v0, Lie/q1;->j:Lsf/b;

    const-string v8, "subViewsFullscreenProgress"

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v10, 0x0

    const/4 v11, 0x0

    new-instance v13, Lie/a0;

    const/16 v22, 0x0

    move-object/from16 v16, v13

    move-object/from16 v17, v6

    move-object/from16 v18, v2

    move-object/from16 v19, v8

    move-object/from16 v20, v5

    move-object/from16 v21, v7

    invoke-direct/range {v16 .. v22}, Lie/a0;-><init>(Lcom/honeyspace/recents/OverviewEventHandler;Lie/b0;Ljava/lang/ref/WeakReference;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lsf/b;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v16, v3

    move-object/from16 v17, v10

    move-object/from16 v18, v11

    move-object/from16 v19, v13

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lie/q1;->e()Lie/u;

    move-result-object v2

    iget-object v3, v0, Lie/q1;->B:Lie/f;

    if-eqz v3, :cond_12

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lie/q1;->f()Lie/u0;

    move-result-object v6

    const-string v7, "vm"

    invoke-static {v5, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "helper"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "init vm: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", this: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v3, v2, Lie/u;->m:Lie/f;

    iput-object v5, v2, Lie/u;->n:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView;->getEdgeEffectFactory()Landroidx/recyclerview/widget/o1;

    move-result-object v2

    const-string v3, "rv.edgeEffectFactory"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lie/q1;->e()Lie/u;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    new-instance v3, Lie/l1;

    const/4 v5, 0x0

    invoke-direct {v3, v0, v2, v5}, Lie/l1;-><init>(Lie/q1;Lie/u;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v19, v3

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p0 .. p0}, Lie/q1;->d()Lie/n;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Lie/q1;->e()Lie/u;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v5

    iget-object v6, v0, Lie/q1;->t:Landroidx/lifecycle/ViewModelLazy;

    invoke-interface {v6}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    invoke-static {v5, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "taskViewModel"

    invoke-static {v6, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v3, v2, Lie/n;->j:Lie/o;

    iput-object v5, v2, Lie/n;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object v6, v2, Lie/n;->l:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;

    iget-object v7, v2, Lie/n;->m:Lkotlinx/coroutines/CoroutineScope;

    if-eqz v7, :cond_d

    const/4 v8, 0x0

    invoke-static {v7, v8, v9, v8}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_d
    iget-object v7, v2, Lie/n;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v7}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v19, Lie/j;

    const/16 v27, 0x0

    move-object/from16 v22, v19

    move-object/from16 v23, v2

    move-object/from16 v24, v5

    move-object/from16 v25, v6

    move-object/from16 v26, v3

    invoke-direct/range {v22 .. v27}, Lie/j;-><init>(Lie/n;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lie/o;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v10, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v16, v7

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v11, Lie/k;

    const/4 v13, 0x0

    invoke-direct {v11, v3, v2, v13}, Lie/k;-><init>(Lie/o;Lie/n;Lkotlin/coroutines/Continuation;)V

    move-object/from16 v17, v8

    move-object/from16 v18, v9

    move-object/from16 v19, v11

    move/from16 v20, v6

    move-object/from16 v21, v10

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-object v7, v2, Lie/n;->m:Lkotlinx/coroutines/CoroutineScope;

    iget-boolean v3, v5, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->d0:Z

    if-eqz v3, :cond_e

    const-string v3, "sendTaskViewRects by init"

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lie/n;->d()V

    :cond_e
    invoke-virtual/range {p0 .. p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v2

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->K:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v3, Lie/m1;

    const/4 v5, 0x0

    invoke-direct {v3, v0, v1, v5}, Lie/m1;-><init>(Lie/q1;Lde/a;Lkotlin/coroutines/Continuation;)V

    iget-object v6, v0, Lie/q1;->k:Lsf/e;

    invoke-static {v2, v6, v3}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    iget-object v3, v0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz v3, :cond_11

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    iget-object v2, v0, Lie/q1;->B:Lie/f;

    if-eqz v2, :cond_10

    invoke-virtual {v2}, Lie/f;->getRecentsViewPaddingBottom()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    new-instance v3, Lie/n1;

    invoke-direct {v3, v0, v1, v5}, Lie/n1;-><init>(Lie/q1;Lde/a;Lkotlin/coroutines/Continuation;)V

    iget-object v1, v0, Lie/q1;->l:Lsf/f;

    invoke-static {v2, v1, v3}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object v1

    iget-object v0, v0, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz v0, :cond_f

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void

    :cond_f
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_10
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_11
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_12
    const/4 v5, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_13
    const/4 v5, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_14
    const/4 v5, 0x0

    const-string v0, "overviewCommandController"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_15
    const/4 v5, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_16
    const/4 v5, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_17
    const/4 v5, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_18
    const/4 v5, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_19
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1a
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1b
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1c
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1d
    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1e
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_1f
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final onDestroy()V
    .locals 4

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    iget v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->a0:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onDestroy(), enterWidth: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lie/q1;->B:Lie/f;

    const-string v1, "recentsView"

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lie/f;->g()V

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v3

    iget v3, v3, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->a0:I

    if-nez v3, :cond_1

    iget-object v3, p0, Lie/q1;->B:Lie/f;

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lie/f;->getCurrentAdapterPosition()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput v1, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->Y:I

    invoke-super {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->onDestroy()V

    invoke-virtual {p0}, Lie/q1;->d()Lie/n;

    move-result-object p0

    iget-object v0, p0, Lie/n;->m:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_2
    iget-object p0, p0, Lie/n;->n:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_3

    invoke-static {p0, v2, v1, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_3
    return-void

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onUnhandledKeyEvent(Landroid/view/View;Landroid/view/KeyEvent;)Z
    .locals 1

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 v0, 0x6f

    if-ne p1, v0, :cond_2

    :cond_0
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_2

    iget-object p0, p0, Lie/q1;->B:Lie/f;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lie/f;->e()V

    return p2

    :cond_1
    const-string p0, "recentsView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public final onViewCreated()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListPot$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListPot$onViewCreated$1;-><init>(Lie/q1;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V

    invoke-virtual {p0}, Lie/q1;->g()Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->h(Landroid/content/Context;)V

    return-void
.end method
