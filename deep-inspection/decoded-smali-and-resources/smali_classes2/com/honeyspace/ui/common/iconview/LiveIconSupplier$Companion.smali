.class public final Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$updateIconsIfNeeded(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->updateIconsIfNeeded(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    move-result p0

    return p0
.end method

.method private final getDecoratedIcon(Landroid/graphics/drawable/Drawable;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    invoke-virtual {p0, p2, p3}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object p0

    if-eqz p0, :cond_1

    sget-object p2, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move-object p1, p0

    :cond_1
    :goto_0
    return-object p1
.end method

.method private final getIconFromLauncherApps(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;
    .locals 4

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "LiveIconSupplier"

    if-eqz v0, :cond_0

    const-string v0, "getIconFromLauncherApps should be called on none main thread"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "getIconFromLauncherApps - "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const-class v2, Landroid/content/pm/LauncherApps;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/LauncherApps;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/LauncherApps;->resolveActivity(Landroid/content/Intent;Landroid/os/UserHandle;)Landroid/content/pm/LauncherActivityInfo;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/IconBaseInfo;->getIconDensity()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/content/pm/LauncherActivityInfo;->semGetBadgedIconForIconTray(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-direct {p0, v1, p1, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->getDecoratedIcon(Landroid/graphics/drawable/Drawable;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-object v0
.end method

.method private final updateIconsIfNeeded(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z
    .locals 9

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object p0

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/IconBaseInfo;->getRequiredIconSize()I

    move-result v0

    new-instance v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    invoke-virtual {p4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-direct {v1, p2, v2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object p2

    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p2

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-direct {v2, p1, p4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->getIconFromLauncherApps(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object v6

    new-instance v7, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;

    invoke-static {v2, v0, v0, v3}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v2

    const-string v8, "currentDateTime"

    invoke-static {p2, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v7, v2, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;-><init>(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    invoke-interface {v6, v1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v2, v5

    goto :goto_0

    :cond_0
    move v2, v4

    :goto_0
    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object v6

    invoke-interface {v6, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v6, :cond_1

    monitor-exit p0

    return v4

    :cond_1
    :try_start_1
    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;->getUpdatedDateTime()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    sget-object v4, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-direct {v4, p1, p4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->getIconFromLauncherApps(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_2

    invoke-static {p1, v0, v0, v3}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;->setIcon(Landroid/graphics/Bitmap;)V

    const-string p1, "currentDateTime"

    invoke-static {p2, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;->setUpdatedDateTime(Ljava/lang/String;)V

    move v2, v5

    :cond_2
    invoke-static {p3, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    move v5, v2

    :goto_1
    monitor-exit p0

    return v5

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method


# virtual methods
.method public final attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V
    .locals 1

    const-string v0, "app"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->isAttachable()Lum/c;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object p0

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    check-cast p2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {v0, p2, p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/sdk/source/entity/AppItem;)V

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final cancelTimer()V
    .locals 2

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getTimer$cp()Lkotlinx/coroutines/Job;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getTimer$cp()Lkotlinx/coroutines/Job;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    const-string p0, "timer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method public final clearIconMap()V
    .locals 1

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object p0

    monitor-enter p0

    :try_start_0
    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final createKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;
    .locals 1

    const-string p0, "component"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.sec.android.app.clockpackage"

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CLOCK:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.samsung.android.calendar"

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->CALENDAR:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    :goto_0
    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;)V

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final createTimer()V
    .locals 7

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getTimer$cp()Lkotlinx/coroutines/Job;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getTimer$cp()Lkotlinx/coroutines/Job;

    move-result-object p0

    const-string v1, "timer"

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getTimer$cp()Lkotlinx/coroutines/Job;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$createTimer$2;

    invoke-direct {v4, v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$createTimer$2;-><init>(Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    invoke-static {p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$setTimer$cp(Lkotlinx/coroutines/Job;)V

    return-void
.end method

.method public final getIcon(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/Bitmap;
    .locals 6

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "component"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object p0

    monitor-enter p0

    :try_start_0
    sget-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->createKey(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->getType()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;->formatter()Ljava/time/format/DateTimeFormatter;

    move-result-object v3

    invoke-static {}, Ljava/time/LocalDateTime;->now()Ljava/time/LocalDateTime;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;->getUpdatedDateTime()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v2

    :goto_0
    invoke-static {v4, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2

    :cond_1
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->getType()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    move-result-object v4

    const-string v5, "currentDateTime"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p1, v4, v3, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->updateIconsIfNeeded(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Z

    :cond_2
    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getIcons$cp()Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Icon;->getIcon()Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    :cond_3
    monitor-exit p0

    return-object v2

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final isAttachable()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$isAttachable$cp()Lum/c;

    move-result-object p0

    return-object p0
.end method
