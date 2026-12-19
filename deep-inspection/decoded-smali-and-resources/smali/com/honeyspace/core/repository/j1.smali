.class public final Lcom/honeyspace/core/repository/j1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lcom/honeyspace/core/repository/q1;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lcom/honeyspace/core/repository/j1;

    iget-object p0, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/core/repository/j1;-><init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/core/repository/j1;->h:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/content/Intent;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/j1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/j1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/j1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/j1;->e:I

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    if-eq v1, v4, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object v1, p0, Lcom/honeyspace/core/repository/j1;->h:Ljava/lang/Object;

    check-cast v1, Landroid/content/Intent;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_2
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/core/repository/j1;->h:Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Landroid/content/Intent;

    iget-object p1, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Received : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v6, "android.intent.action.USER_REMOVED"

    invoke-static {p1, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "android.intent.extra.USER"

    const-class v6, Landroid/os/UserHandle;

    invoke-virtual {v1, p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    if-eqz p1, :cond_3

    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    sget-object v7, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    sget-object v8, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v8, p1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getIdentifier(Landroid/os/UserHandle;)I

    move-result p1

    invoke-virtual {v7, p1}, Lcom/honeyspace/common/utils/SemWrapper;->isDualAppId(I)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p0, "return user remove action - not dual app"

    invoke-static {v6, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_3
    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v6, "android.app.action.DEVICE_POLICY_MANAGER_STATE_CHANGED"

    invoke-static {p1, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    iget-object p1, p1, Lcom/honeyspace/core/repository/q1;->p:Landroid/content/pm/LauncherApps;

    invoke-virtual {p1}, Landroid/content/pm/LauncherApps;->getProfiles()Ljava/util/List;

    move-result-object p1

    const-string v0, "launcherApps.profiles"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserHandle;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "device policy state changed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v1, "user"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/honeyspace/core/repository/q1;->c(Lcom/honeyspace/core/repository/q1;Landroid/os/UserHandle;)V

    invoke-virtual {p0, v5, v0}, Lcom/honeyspace/core/repository/q1;->e(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto :goto_0

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_5
    const-string p1, "android.intent.extra.USER"

    const-class v6, Landroid/os/UserHandle;

    invoke-virtual {v1, p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/UserHandle;

    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "receive "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez p1, :cond_6

    iget-object p0, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    const-string p1, "user is null"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_6
    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    const-string v7, "android.intent.action.MANAGED_PROFILE_ADDED"

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    iget-object v6, v6, Lcom/honeyspace/core/repository/q1;->p:Landroid/content/pm/LauncherApps;

    invoke-virtual {v6, v5, p1}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v6

    const-string v7, "launcherApps.getActivityList(null, user)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/pm/LauncherActivityInfo;

    const-string v9, "info"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v7, v8, p1}, Lcom/honeyspace/core/repository/q1;->a(Lcom/honeyspace/core/repository/q1;Landroid/content/pm/LauncherActivityInfo;Landroid/os/UserHandle;)V

    goto :goto_1

    :cond_7
    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-virtual {v6, v5, p1}, Lcom/honeyspace/core/repository/q1;->e(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto :goto_2

    :cond_8
    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    iget-object v7, v6, Lcom/honeyspace/core/repository/q1;->r:Ljava/util/ArrayList;

    monitor-enter v7

    :try_start_0
    iget-object v6, v6, Lcom/honeyspace/core/repository/q1;->r:Ljava/util/ArrayList;

    new-instance v8, Lcom/honeyspace/core/repository/o1;

    invoke-direct {v8, p1, v2}, Lcom/honeyspace/core/repository/o1;-><init>(Landroid/os/UserHandle;I)V

    new-instance v9, Lu4/o0;

    const/16 v10, 0x8

    invoke-direct {v9, v10, v8}, Lu4/o0;-><init>(ILum/c;)V

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v7

    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-static {v6, p1}, Lcom/honeyspace/core/repository/q1;->c(Lcom/honeyspace/core/repository/q1;Landroid/os/UserHandle;)V

    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    iget-object v6, v6, Lcom/honeyspace/core/repository/q1;->j:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    invoke-interface {v6, p1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->removeShortcutInfo(Landroid/os/UserHandle;)V

    iget-object v6, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    iget-object v6, v6, Lcom/honeyspace/core/repository/q1;->i:Lv8/i0;

    iput-object v1, p0, Lcom/honeyspace/core/repository/j1;->h:Ljava/lang/Object;

    iput v4, p0, Lcom/honeyspace/core/repository/j1;->e:I

    invoke-virtual {v6, p1, p0}, Lv8/i0;->y(Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_9

    return-object v0

    :cond_9
    :goto_2
    iget-object p1, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    invoke-virtual {p1}, Lcom/honeyspace/core/repository/q1;->f()V

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v1, "android.intent.action.MANAGED_PROFILE_REMOVED"

    invoke-static {p1, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    iget-object v6, p1, Lcom/honeyspace/core/repository/q1;->e:Lkotlinx/coroutines/CoroutineScope;

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lcom/honeyspace/core/repository/i1;

    invoke-direct {v9, p1, v5}, Lcom/honeyspace/core/repository/i1;-><init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_a
    iget-object p1, p0, Lcom/honeyspace/core/repository/j1;->i:Lcom/honeyspace/core/repository/q1;

    iget-object p1, p1, Lcom/honeyspace/core/repository/q1;->k:Lq8/g;

    iput-object v5, p0, Lcom/honeyspace/core/repository/j1;->h:Ljava/lang/Object;

    iput v3, p0, Lcom/honeyspace/core/repository/j1;->e:I

    invoke-static {p1, v2, p0, v4, v5}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->rebuildComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;ILkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_b

    return-object v0

    :cond_b
    :goto_3
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v7

    throw p0
.end method
