.class public final Ls8/k;
.super Lg5/c;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lkotlinx/coroutines/CoroutineScope;

.field public h:Lg5/d;

.field public final synthetic i:Lg5/d;

.field public final j:Ljava/lang/String;

.field public final k:Lkotlinx/coroutines/CoroutineDispatcher;

.field public final l:Ls8/h;

.field public final m:Ljava/util/ArrayList;

.field public final n:Ls8/j;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lg5/a;

    invoke-direct {v0}, Lg5/a;-><init>()V

    invoke-direct {p0}, Lg5/c;-><init>()V

    iput-object p1, p0, Ls8/k;->e:Lkotlinx/coroutines/CoroutineScope;

    iput-object v0, p0, Ls8/k;->h:Lg5/d;

    iput-object v0, p0, Ls8/k;->i:Lg5/d;

    const-string p1, "RecentTasks"

    iput-object p1, p0, Ls8/k;->j:Ljava/lang/String;

    const/4 p1, 0x1

    invoke-virtual {p2, p1}, Lkotlinx/coroutines/CoroutineDispatcher;->limitedParallelism(I)Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    iput-object p1, p0, Ls8/k;->k:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance p1, Ls8/h;

    invoke-direct {p1, p0}, Ls8/h;-><init>(Ls8/k;)V

    iput-object p1, p0, Ls8/k;->l:Ls8/h;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ls8/k;->m:Ljava/util/ArrayList;

    new-instance p1, Ls8/j;

    invoke-direct {p1, p0}, Ls8/j;-><init>(Ls8/k;)V

    iput-object p1, p0, Ls8/k;->n:Ls8/j;

    return-void
.end method


# virtual methods
.method public final F(Lg5/g;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls8/k;->m:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method

.method public final J(III)[Lcom/android/wm/shell/util/GroupedRecentTaskInfo;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getRecentTasks() called with: numTasks = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", userId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Ls8/k;->h:Lg5/d;

    invoke-interface {v1, p1, p2, p3}, Lg5/d;->J(III)[Lcom/android/wm/shell/util/GroupedRecentTaskInfo;

    move-result-object p1

    if-nez p1, :cond_0

    new-array p1, v0, [Lcom/android/wm/shell/util/GroupedRecentTaskInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-object p1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "getRecentTasks "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-array p0, v0, [Lcom/android/wm/shell/util/GroupedRecentTaskInfo;

    return-object p0
.end method

.method public final P(I)[Landroid/app/ActivityManager$RunningTaskInfo;
    .locals 0

    iget-object p0, p0, Ls8/k;->i:Lg5/d;

    invoke-interface {p0, p1}, Lg5/d;->P(I)[Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p0

    return-object p0
.end method

.method public final S(Landroid/app/PendingIntent;Landroid/content/Intent;Landroid/os/Bundle;Landroid/app/IApplicationThread;Landroid/view/IRecentsAnimationRunner;)V
    .locals 7

    const-string v0, "runner"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Ls8/k;->h:Lg5/d;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-interface/range {v1 .. v6}, Lg5/d;->S(Landroid/app/PendingIntent;Landroid/content/Intent;Landroid/os/Bundle;Landroid/app/IApplicationThread;Landroid/view/IRecentsAnimationRunner;)V

    return-void
.end method

.method public final asBinder()Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Ls8/k;->i:Lg5/d;

    invoke-interface {p0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    move-result-object p0

    return-object p0
.end method

.method public final d(Lg5/j;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "Not support"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Ls8/k;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final y(Lg5/g;)V
    .locals 1

    const-string v0, "listener"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Ls8/k;->m:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method
