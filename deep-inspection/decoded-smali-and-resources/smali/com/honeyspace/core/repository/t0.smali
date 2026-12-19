.class public final Lcom/honeyspace/core/repository/t0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/IconSource;


# instance fields
.field public final a:Lv8/i0;

.field public final b:Lkotlinx/coroutines/flow/SharedFlow;

.field public final c:Lkotlinx/coroutines/flow/SharedFlow;


# direct methods
.method public constructor <init>(Lv8/i0;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "iconCache"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    iget-object v0, p1, Lv8/i0;->s:Lkotlinx/coroutines/flow/SharedFlow;

    iput-object v0, p0, Lcom/honeyspace/core/repository/t0;->b:Lkotlinx/coroutines/flow/SharedFlow;

    iget-object p1, p1, Lv8/i0;->u:Lkotlinx/coroutines/flow/SharedFlow;

    iput-object p1, p0, Lcom/honeyspace/core/repository/t0;->c:Lkotlinx/coroutines/flow/SharedFlow;

    return-void
.end method


# virtual methods
.method public final addLiveIconClearCallBack(Lum/a;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    iput-object p1, p0, Lv8/i0;->y:Lum/a;

    return-void
.end method

.method public final clearIconCacheAndDB(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    invoke-virtual {p0, p1, p2}, Lv8/i0;->p(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final clearPackageIcons()V
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    iget-object v0, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    sget-object v1, Lj8/j0;->l:Lj8/j0;

    new-instance v2, Lu4/o0;

    const/16 v3, 0xf

    invoke-direct {v2, v3, v1}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {p0, v2}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final dump(Ljava/io/PrintWriter;)V
    .locals 3

    const-string v0, "writer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    monitor-enter v0

    :try_start_0
    iget-object p0, p0, Lv8/i0;->o:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    const-string v0, "Icon Cache"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "    "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, p1, v0, p2}, Lcom/honeyspace/core/repository/t0;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    .line 3
    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    invoke-virtual {p0, p1, p2, v0, p3}, Lv8/i0;->s(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    invoke-virtual {p0, p1, p2, p3, p4}, Lv8/i0;->s(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final getDefaultIcon()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    iget-object p0, p0, Lv8/i0;->w:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getIconCacheReset()Lkotlinx/coroutines/flow/SharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->b:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final getIconCacheResetForTaskbar()Lkotlinx/coroutines/flow/SharedFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->c:Lkotlinx/coroutines/flow/SharedFlow;

    return-object p0
.end method

.method public final getPackageKey(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ComponentKey;
    .locals 2

    const-string p0, "packageName"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "userHandle"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "."

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    return-object p0
.end method

.method public final getRecentlyInstalledItem(JILkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    iget-object p0, p0, Lv8/i0;->h:Lcom/honeyspace/data/db/IconDB;

    invoke-virtual {p0}, Lcom/honeyspace/data/db/IconDB;->s()Lw8/o;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "SELECT * FROM Icon WHERE last_Updated > ? ORDER BY last_Updated DESC LIMIT ?"

    const/4 v1, 0x2

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    const/4 v2, 0x1

    invoke-virtual {v0, v2, p1, p2}, Lf3/l0;->x(IJ)V

    int-to-long p1, p3

    invoke-virtual {v0, v1, p1, p2}, Lf3/l0;->x(IJ)V

    new-instance p1, Landroid/os/CancellationSignal;

    invoke-direct {p1}, Landroid/os/CancellationSignal;-><init>()V

    new-instance p2, Lw8/l;

    invoke-direct {p2, p0, v0, v2}, Lw8/l;-><init>(Lw8/o;Lf3/l0;I)V

    iget-object p0, p0, Lw8/o;->a:Lf3/d0;

    invoke-static {p0, p1, p2, p4}, Lgi/k;->v(Lf3/d0;Landroid/os/CancellationSignal;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final needToClearIconCache(Z)Z
    .locals 9

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    invoke-virtual {p0}, Lv8/i0;->u()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "minimal_battery_changed_history"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {p0}, Lv8/i0;->r()Z

    move-result v3

    invoke-virtual {p0}, Lv8/i0;->u()Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-virtual {p0}, Lv8/i0;->r()Z

    move-result v5

    const-string v6, "dark_mode_icon_enabled"

    invoke-interface {v4, v6, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    const/4 v5, 0x1

    if-ne v3, v4, :cond_0

    move v3, v5

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    invoke-virtual {p0}, Lv8/i0;->u()Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v7, "color_theme_changed_history"

    invoke-interface {v4, v7, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v0, :cond_2

    if-eqz v3, :cond_2

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v5, v2

    :cond_2
    :goto_1
    invoke-virtual {p0}, Lv8/i0;->u()Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    if-eqz p1, :cond_3

    invoke-interface {v8, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_3
    invoke-virtual {p0}, Lv8/i0;->r()Z

    move-result v1

    invoke-interface {v8, v6, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v8, v7, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "needToClearIconCache[isCreated: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, "]: "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " | "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v5
.end method

.method public final reload(Ljava/lang/String;)V
    .locals 6

    const-string v0, "reason"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lv8/i0;->i:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lv8/z;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lv8/z;-><init>(Lv8/i0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final runValidation()V
    .locals 9

    iget-object p0, p0, Lcom/honeyspace/core/repository/t0;->a:Lv8/i0;

    iget-object v0, p0, Lv8/i0;->x:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iget-object v3, p0, Lv8/i0;->i:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lv8/i0;->j:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v6, Lv8/f0;

    invoke-direct {v6, p0, v1}, Lv8/f0;-><init>(Lv8/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lv8/i0;->x:Lkotlinx/coroutines/Job;

    return-void
.end method
