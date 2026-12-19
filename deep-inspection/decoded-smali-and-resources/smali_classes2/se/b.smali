.class public final Lse/b;
.super Lse/j;
.source "SourceFile"


# instance fields
.field public final G:Loj/i;


# direct methods
.method public constructor <init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V
    .locals 1

    const-string v0, "lifecycleOwner"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskListViewModel"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskLockDelegator"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskIconDelegator"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskSceneDelegator"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "digitalWellBeingDelegator"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p10}, Lse/j;-><init>(Lde/i;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskViewModel;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;ILqh/a;Lie/r0;Lie/r0;Lie/r0;Lie/s0;)V

    iget-object p1, p1, Lde/i;->i:Landroidx/databinding/ViewStubProxy;

    const-string p3, "binding.taskLockStub"

    invoke-static {p1, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p3, Lse/a;

    invoke-direct {p3, p0}, Lse/a;-><init>(Lse/b;)V

    invoke-virtual {p0, p1, p2, p3}, Lse/j;->g(Landroidx/databinding/ViewStubProxy;Landroidx/lifecycle/LifecycleOwner;Lum/c;)V

    new-instance p1, Loj/i;

    const/4 p2, 0x0

    invoke-direct {p1, p4, p2}, Loj/i;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    iput-object p1, p0, Lse/b;->G:Loj/i;

    return-void
.end method


# virtual methods
.method public final G()Loe/c;
    .locals 0

    iget-object p0, p0, Lse/b;->G:Loj/i;

    return-object p0
.end method

.method public final q(F)V
    .locals 0

    return-void
.end method

.method public final y(IIIIILandroid/graphics/RectF;)V
    .locals 1

    const-string v0, "taskViewCoordinate"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p6}, Lse/j;->y(IIIIILandroid/graphics/RectF;)V

    iget-object p0, p0, Lse/j;->x:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {p0, p6}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->setSizeLayoutParams(Landroid/graphics/RectF;)V

    return-void
.end method
