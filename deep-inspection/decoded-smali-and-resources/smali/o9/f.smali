.class public final Lo9/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/lifecycle/LifecycleOwner;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroidx/lifecycle/LifecycleRegistry;

.field public final h:Ly1/a;

.field public final i:Ljava/util/LinkedHashMap;

.field public final j:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 2
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroidx/lifecycle/LifecycleRegistry;

    invoke-direct {v0, p0}, Landroidx/lifecycle/LifecycleRegistry;-><init>(Landroidx/lifecycle/LifecycleOwner;)V

    iput-object v0, p0, Lo9/f;->e:Landroidx/lifecycle/LifecycleRegistry;

    new-instance v0, Ly1/a;

    invoke-static {}, Ljava/util/concurrent/Executors;->newCachedThreadPool()Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ly1/a;-><init>(Landroidx/lifecycle/LifecycleOwner;Ljava/util/concurrent/ExecutorService;)V

    iput-object v0, p0, Lo9/f;->h:Ly1/a;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lo9/f;->i:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lo9/f;->j:Ljava/util/ArrayList;

    const-string p0, "command://com.android.settings.command/dark_mode"

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getCommandView: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    return-object v1

    :cond_1
    iget-object v0, p0, Lo9/f;->i:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    invoke-interface {v0, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    check-cast v2, Lkotlinx/coroutines/flow/MutableStateFlow;

    :try_start_0
    invoke-virtual {p0, p1, p2, v2}, Lo9/f;->b(Landroid/content/Context;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;)Lwh/b;

    move-result-object p1

    iget-object v0, p0, Lo9/f;->h:Ly1/a;

    invoke-virtual {v0, p2}, Ly1/a;->d(Ljava/lang/String;)V

    invoke-interface {v2, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "getCommandView : "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_1
    return-object v2
.end method

.method public final b(Landroid/content/Context;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;)Lwh/b;
    .locals 10

    iget-object v0, p0, Lo9/f;->h:Ly1/a;

    new-instance v1, Lo9/e;

    invoke-direct {v1, p3, p0}, Lo9/e;-><init>(Lkotlinx/coroutines/flow/MutableStateFlow;Lo9/f;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Configuration;->isNightModeActive()Z

    move-result p3

    iget-object v2, v0, Ly1/a;->f:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eq p3, v2, :cond_0

    const-string v2, "CommandLiveHost"

    const-string v3, "updateConfig: night mode"

    invoke-static {v2, v3}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v2, Ljava/util/Map;

    monitor-enter v2

    :try_start_0
    iget-object v3, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    new-instance v4, Lcom/honeyspace/gesture/presentation/g;

    const/4 v5, 0x2

    invoke-direct {v4, v5}, Lcom/honeyspace/gesture/presentation/g;-><init>(I)V

    invoke-interface {v3, v4}, Ljava/lang/Iterable;->forEach(Ljava/util/function/Consumer;)V

    monitor-exit v2

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_0
    :goto_0
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p3

    iput-object p3, v0, Ly1/a;->f:Ljava/lang/Object;

    iget-object p3, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast p3, Ljava/util/Map;

    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    const/4 v2, 0x7

    const/4 v3, 0x0

    if-eqz p3, :cond_5

    const-string p3, "getCommandViewCached: invalid command state "

    const-string v4, "getCommandViewCached: fail to createCommandView "

    iget-object v5, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvh/c;

    monitor-enter v5

    :try_start_1
    iput-object v1, v5, Lvh/c;->c:Lo9/e;

    iget-object v1, v5, Lvh/c;->a:Lwh/b;

    if-nez v1, :cond_1

    new-instance v1, Lwh/b;

    invoke-direct {v1, p1}, Lwh/b;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroidx/picker/widget/g;

    invoke-direct {p1, v2, v0, p2}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, p1}, Lwh/b;->setCommandViewListener(Lwh/a;)V

    iput-object v1, v5, Lvh/c;->a:Lwh/b;

    iget-object p1, v5, Lvh/c;->b:Landroidx/lifecycle/LiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lrh/a;

    invoke-virtual {v0, p1}, Ly1/a;->c(Lrh/a;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1, p1}, Lwh/b;->setCommand(Lrh/a;)V

    :cond_1
    iget-object p1, v5, Lvh/c;->a:Lwh/b;

    if-nez p1, :cond_2

    const-string p1, "CommandLiveHost"

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v5

    goto/16 :goto_3

    :cond_2
    iget-object v1, v5, Lvh/c;->b:Landroidx/lifecycle/LiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lrh/a;

    iget-object v2, v5, Lvh/c;->c:Lo9/e;

    invoke-virtual {v0, p1, v1, v2}, Ly1/a;->a(Lwh/b;Lrh/a;Lo9/e;)V

    iget-object p1, v5, Lvh/c;->a:Lwh/b;

    invoke-virtual {p1}, Lwh/b;->getCommand()Lrh/a;

    move-result-object p1

    if-eqz p1, :cond_4

    invoke-virtual {v0, p1}, Ly1/a;->c(Lrh/a;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object v3, v5, Lvh/c;->a:Lwh/b;

    goto/16 :goto_3

    :cond_4
    :goto_1
    :try_start_2
    const-string v0, "CommandLiveHost"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v5

    goto/16 :goto_3

    :catchall_1
    move-exception p0

    monitor-exit v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p0

    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v4, "getNewCommandView: owner="

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Ly1/a;->c:Ljava/lang/Object;

    check-cast v4, Landroidx/lifecycle/LifecycleOwner;

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " ctx="

    invoke-virtual {p3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v5, "CommandLiveHost"

    invoke-static {v5, p3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance p3, Lwh/b;

    invoke-direct {p3, p1}, Lwh/b;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroidx/picker/widget/g;

    invoke-direct {v5, v2, v0, p2}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p3, v5}, Lwh/b;->setCommandViewListener(Lwh/a;)V

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    iget-object v6, v0, Ly1/a;->d:Ljava/lang/Object;

    check-cast v6, Ljava/util/concurrent/Executor;

    new-instance v7, Landroid/net/Uri$Builder;

    invoke-direct {v7}, Landroid/net/Uri$Builder;-><init>()V

    const-string v8, "content"

    invoke-virtual {v7, v8}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {v5}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-virtual {v7}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/content/ContentResolver;->acquireContentProviderClient(Landroid/net/Uri;)Landroid/content/ContentProviderClient;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "fromUri: uri="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, " provider="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "CommandLiveData"

    invoke-static {v9, v8}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Landroid/content/ContentProviderClient;->close()V

    new-instance v7, Lvh/b;

    invoke-direct {v7, p1, v5, v6}, Lvh/b;-><init>(Landroid/content/Context;Landroid/net/Uri;Ljava/util/concurrent/Executor;)V

    goto :goto_2

    :cond_6
    move-object v7, v3

    :goto_2
    if-nez v7, :cond_7

    goto :goto_3

    :cond_7
    new-instance v5, Lvh/c;

    invoke-direct {v5, p3, v7, v1}, Lvh/c;-><init>(Lwh/b;Lvh/b;Lo9/e;)V

    iget-object p3, v0, Ly1/a;->e:Ljava/lang/Object;

    check-cast p3, Landroid/os/Handler;

    new-instance v1, Landroidx/emoji2/text/l;

    invoke-direct {v1, v0, v7, v2, p1}, Landroidx/emoji2/text/l;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p3, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object p1, v0, Ly1/a;->b:Ljava/lang/Object;

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1, p2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lvh/c;

    if-eqz p1, :cond_8

    iget-object p1, p1, Lvh/c;->b:Landroidx/lifecycle/LiveData;

    invoke-virtual {p1, v4}, Landroidx/lifecycle/LiveData;->removeObservers(Landroidx/lifecycle/LifecycleOwner;)V

    :cond_8
    :goto_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "obtainCommandView: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3
.end method

.method public final getLifecycle()Landroidx/lifecycle/Lifecycle;
    .locals 0

    iget-object p0, p0, Lo9/f;->e:Landroidx/lifecycle/LifecycleRegistry;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "CommandViewProvider"

    return-object p0
.end method
