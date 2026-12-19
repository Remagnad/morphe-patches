.class public final Lpe/b;
.super Lpe/g;
.source "SourceFile"


# instance fields
.field public final i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public final j:Z

.field public final k:Ljava/lang/String;

.field public final l:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/shared/recents/model/Task;Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;Z)V
    .locals 1

    const-string v0, "taskListViewModel"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lpe/g;-><init>(Landroid/content/Context;Lcom/android/systemui/shared/recents/model/Task;)V

    iput-object p3, p0, Lpe/b;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iput-boolean p4, p0, Lpe/b;->j:Z

    const-string p2, "OpenPopupMenu"

    iput-object p2, p0, Lpe/b;->k:Ljava/lang/String;

    if-eqz p4, :cond_0

    const p2, 0x7f1303d1

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const p2, 0x7f1303d4

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :goto_0
    const-string p2, "if (isFreeFormType) {\n  \u2026ption_popup_window)\n    }"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lpe/b;->l:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final c()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lpe/b;->l:Ljava/lang/String;

    return-object p0
.end method

.method public final d()Z
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lpe/g;->h:Lcom/android/systemui/shared/recents/model/Task;

    iget-object p0, p0, Lpe/g;->e:Landroid/content/Context;

    invoke-static {v1, p0, v0}, Lge/b;->d(Lcom/android/systemui/shared/recents/model/Task;Landroid/content/Context;Lum/a;)Z

    move-result p0

    return p0
.end method

.method public final e()Z
    .locals 3

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getMWDisableRequesters()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v2, "requester"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "SSRM"

    invoke-static {v0, v2, v1}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method public final g()V
    .locals 4

    const-string v0, "click open in popup menu"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lpe/b;->j:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->makeFullScreenOptions()Landroid/app/ActivityOptions;

    move-result-object v1

    const-string v2, "{\n            ActivityOp\u2026ScreenOptions()\n        }"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/android/systemui/shared/launcher/ActivityOptionsCompat;->makeFreeformOptions()Landroid/app/ActivityOptions;

    move-result-object v1

    const-string v2, "{\n            ActivityOp\u2026eeformOptions()\n        }"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    invoke-virtual {v1, v2}, Landroid/app/ActivityOptions;->setSplashScreenStyle(I)Landroid/app/ActivityOptions;

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v2

    invoke-virtual {p0}, Lpe/g;->b()Lcom/android/systemui/shared/recents/model/Task;

    move-result-object v3

    iget-object v3, v3, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v3, v3, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v2, v3, v1}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->startActivityFromRecents(ILandroid/app/ActivityOptions;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lpe/b;->i:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->g()V

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lpe/g;->a()Landroid/content/Context;

    move-result-object p0

    const-string v0, "Open in full screen view"

    invoke-static {p0, v0}, Ltm/a;->o0(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lpe/g;->a()Landroid/content/Context;

    move-result-object p0

    const-string v0, "Open in popup view"

    invoke-static {p0, v0}, Ltm/a;->o0(Landroid/content/Context;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lpe/b;->k:Ljava/lang/String;

    return-object p0
.end method
