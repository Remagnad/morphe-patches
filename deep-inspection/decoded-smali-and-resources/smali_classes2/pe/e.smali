.class public final Lpe/e;
.super Lpe/g;
.source "SourceFile"


# instance fields
.field public final i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final j:Lee/b;

.field public final k:Ljava/lang/String;

.field public final l:Z

.field public final m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/shared/recents/model/Task;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Lee/b;)V
    .locals 1

    const-string v0, "taskListVM"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lpe/g;-><init>(Landroid/content/Context;Lcom/android/systemui/shared/recents/model/Task;)V

    iput-object p3, p0, Lpe/e;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-object p4, p0, Lpe/e;->j:Lee/b;

    const-string p2, "TaskLockMenu"

    iput-object p2, p0, Lpe/e;->k:Ljava/lang/String;

    iget-object p2, p4, Lee/b;->c:Lw8/h0;

    iget-object p2, p2, Lw8/h0;->a:Ljava/lang/Object;

    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    :goto_0
    iput-boolean p2, p0, Lpe/e;->l:Z

    iget-boolean p3, p3, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->T:Z

    if-eqz p3, :cond_2

    if-eqz p2, :cond_1

    const p2, 0x7f1303d0

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    const p2, 0x7f1303cf

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    if-eqz p2, :cond_3

    const p2, 0x7f1303d7

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    const p2, 0x7f1303d6

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_1
    const-string p2, "if (taskListVM.isDrzLock\u2026)\n            }\n        }"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lpe/e;->m:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final c()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lpe/e;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final d()Z
    .locals 2

    iget-object v0, p0, Lpe/e;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-boolean v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->T:Z

    iget-object v1, p0, Lpe/g;->h:Lcom/android/systemui/shared/recents/model/Task;

    iget-object p0, p0, Lpe/g;->e:Landroid/content/Context;

    invoke-static {v1, p0, v0}, Lge/b;->c(Lcom/android/systemui/shared/recents/model/Task;Landroid/content/Context;Z)Z

    move-result p0

    return p0
.end method

.method public final f()Z
    .locals 4

    iget-boolean v0, p0, Lpe/e;->l:Z

    const/4 v1, 0x1

    if-nez v0, :cond_3

    iget-object p0, p0, Lpe/e;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-boolean v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->T:Z

    const/4 v2, 0x0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->F:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->U:Lue/v0;

    invoke-interface {v3, v0}, Lue/v0;->f(Ljava/util/ArrayList;)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->S:I

    if-le p0, v0, :cond_1

    :goto_0
    move p0, v1

    goto :goto_1

    :cond_1
    move p0, v2

    :goto_1
    if-eqz p0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :cond_3
    :goto_2
    return v1
.end method

.method public final g()V
    .locals 3

    const-string v0, "click keep open menu"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lpe/e;->l:Z

    iget-object v1, p0, Lpe/e;->j:Lee/b;

    iget-object p0, p0, Lpe/e;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->c(Lee/b;Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v1, :cond_1

    new-instance v0, Lhc/c;

    const/16 v2, 0x19

    invoke-direct {v0, v2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->U:Lue/v0;

    iget-object v1, v1, Lee/b;->a:Ljava/util/List;

    invoke-interface {p0, v1, v0}, Lue/v0;->d(Ljava/util/List;Lhc/c;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lpe/e;->k:Ljava/lang/String;

    return-object p0
.end method
