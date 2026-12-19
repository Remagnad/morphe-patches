.class public final Lcom/sec/android/app/launcher/Launcher;
.super Lgl/b0;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# instance fields
.field public backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySpaceManagerContainer:Lh8/y2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final j:Ljava/lang/String;

.field public k:Landroid/content/res/Configuration;

.field public moreTaskEventHandler:Lol/c;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public performanceManager:Lcom/honeyspace/common/performance/PerformanceManager;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public previewWindowEventHandler:Lql/c;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public secondaryLauncherService:Lx8/h;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public settingSALogging:Lq4/k0;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public taskSwitcherEventHandler:Lvl/b;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public workProfileStringCache:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lgl/b0;-><init>()V

    const-string v0, "Launcher"

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final d()Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/Launcher;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "deviceStatusSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 6

    const-string v0, "prefix"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "writer"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p4, :cond_2

    array-length v2, p4

    if-nez v2, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    xor-int/2addr v2, v0

    if-eqz v2, :cond_2

    aget-object v2, p4, v1

    const-string v3, "--google"

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object p2, Lcom/honeyspace/ui/common/dump/EngineeringMode;->INSTANCE:Lcom/honeyspace/ui/common/dump/EngineeringMode;

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/common/dump/EngineeringMode;->isAllowed(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object p2

    invoke-virtual {p2, p0, p1, p3, v0}, Lh8/y2;->d(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    :cond_1
    return-void

    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "super dump - "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz p4, :cond_4

    array-length p2, p4

    if-nez p2, :cond_3

    move p2, v0

    goto :goto_1

    :cond_3
    move p2, v1

    :goto_1
    xor-int/2addr p2, v0

    if-eqz p2, :cond_4

    aget-object p2, p4, v1

    const-string p4, "--history"

    invoke-static {p2, p4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object p2

    invoke-virtual {p2, p0, p1, p3, v1}, Lh8/y2;->d(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long v2, p1, v2

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "view model dump - "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p4, Lcom/honeyspace/common/log/FileLog;->INSTANCE:Lcom/honeyspace/common/log/FileLog;

    invoke-virtual {p4, p0, p3}, Lcom/honeyspace/common/log/FileLog;->flush(Landroid/content/Context;Ljava/io/PrintWriter;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long p1, v2, p1

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "file log dump - "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p3}, Lcom/honeyspace/ui/common/dump/SettingsDumpHelper;->dump(Ljava/io/PrintWriter;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long v2, p1, v2

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "setting dump - "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p0, p4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p4, Lcom/honeyspace/ui/common/dump/DBDumpHelper;

    invoke-direct {p4, p0}, Lcom/honeyspace/ui/common/dump/DBDumpHelper;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    const/4 v2, 0x0

    invoke-static {p4, p3, v1, v0, v2}, Lcom/honeyspace/ui/common/dump/DBDumpHelper;->dump$default(Lcom/honeyspace/ui/common/dump/DBDumpHelper;Ljava/io/PrintWriter;ZILjava/lang/Object;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long p1, v0, p1

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v2, "DB dump - "

    invoke-direct {p4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->f()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p1

    invoke-interface {p1, p3}, Lcom/honeyspace/sdk/source/IconSource;->dump(Ljava/io/PrintWriter;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, v0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "icon cache dump - "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    return-void
.end method

.method public final e()Lh8/y2;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/Launcher;->honeySpaceManagerContainer:Lh8/y2;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySpaceManagerContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f()Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/Launcher;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeySystemSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final g(Landroid/content/res/Configuration;)V
    .locals 2

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    iget p1, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v1, 0x5

    if-ne p1, v1, :cond_0

    sget-object p1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_MAIN()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p1

    :goto_0
    invoke-interface {v0, p1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->setCurrentDisplay(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object p1

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object p0

    invoke-interface {p1, p0}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->setCurrentApplicationDisplay(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/Launcher;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Z)V
    .locals 4

    iget-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/Display;->getDisplayId()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-interface {v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object v0

    const-class v1, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {v0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object v0

    const-string v1, "LauncherShowing"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateLauncherShowing "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " -> "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    invoke-interface {v0, p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_1
    return-void

    :cond_2
    const-string p0, "generatedComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    invoke-super {p0, p1, p2, p3}, Landroidx/activity/i;->onActivityResult(IILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/sdk/ActivityResultInfo;

    invoke-direct {v1, p1, p2, p3}, Lcom/honeyspace/sdk/ActivityResultInfo;-><init>(IILandroid/content/Intent;)V

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    iget-object p1, v0, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz p0, :cond_1

    invoke-interface {p0, v1}, Lcom/honeyspace/sdk/HoneySpace;->onActivityResult(Lcom/honeyspace/sdk/ActivityResultInfo;)V

    :cond_1
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 5

    invoke-super {p0}, Landroid/app/Activity;->onAttachedToWindow()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    const-string v1, "wallpaper"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.app.WallpaperManager"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/WallpaperManager;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "wallpaper_x_offset"

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v2, v3, v4}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v3, "wallpaper_y_offset"

    invoke-static {p0, v3, v4}, Landroid/provider/Settings$System;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    move-result p0

    invoke-virtual {v1, v0, v2, p0}, Landroid/app/WallpaperManager;->setWallpaperOffsets(Landroid/os/IBinder;FF)V

    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 12

    const-string v0, "newConfig"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->k:Landroid/content/res/Configuration;

    const-string v1, "oldConfig"

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {p1, v0}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onConfigurationChanged newConfig: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/sec/android/app/launcher/Launcher;->k:Landroid/content/res/Configuration;

    if-eqz v3, :cond_c

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onConfigurationChanged oldConfig: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p0, p1}, Lcom/sec/android/app/launcher/Launcher;->g(Landroid/content/res/Configuration;)V

    :cond_0
    iget-object v4, p0, Lcom/sec/android/app/launcher/Launcher;->k:Landroid/content/res/Configuration;

    if-eqz v4, :cond_b

    invoke-virtual {v4, p1}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v5

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    const/4 v4, 0x1

    const/4 v6, 0x0

    if-eq v3, v1, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    move v1, v6

    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Landroid/view/Display;->getDisplayId()I

    move-result v3

    goto :goto_1

    :cond_2
    move v3, v6

    :goto_1
    iget-object v7, v5, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "onConfigurationChanged "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5, p0}, Lh8/y2;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v8

    invoke-virtual {v8, p1}, Lcom/honeyspace/common/ui/window/WindowBounds;->hasDifferentBounds(Landroid/content/res/Configuration;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_2

    :cond_3
    move-object v8, v2

    :goto_2
    if-eqz v8, :cond_4

    invoke-virtual {v8, p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    sget-object v8, Lmm/n;->a:Lmm/n;

    goto :goto_3

    :cond_4
    move-object v8, v2

    :goto_3
    if-nez v8, :cond_5

    const-string v8, "skip update windowBounds with same bounds"

    invoke-static {v5, v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_5
    iget-object v8, v5, Lh8/y2;->A:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlinx/coroutines/Job;

    if-eqz v8, :cond_6

    invoke-interface {v8}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v8

    if-nez v8, :cond_6

    goto :goto_4

    :cond_6
    move v4, v6

    :goto_4
    if-eqz v4, :cond_7

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz v3, :cond_8

    invoke-interface {v3, p0, p1, v0, v1}, Lcom/honeyspace/sdk/HoneySpace;->configurationChanged(Landroid/content/Context;Landroid/content/res/Configuration;IZ)V

    goto :goto_5

    :cond_7
    iget-object v7, v5, Lh8/y2;->j:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "skip notifying config changes to space, configDiff: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", newConfig: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object v6, p0

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    :cond_8
    :goto_5
    iget-object v1, p0, Lcom/sec/android/app/launcher/Launcher;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz v1, :cond_a

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "resources"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v2, p0}, Lcom/honeyspace/sdk/BackgroundManager;->onConfigurationChanged(Landroid/content/res/Resources;Landroid/content/Context;)V

    invoke-super {p0, p1}, Landroidx/activity/i;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    and-int/lit16 p1, v0, 0x200

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->f()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p1

    const-string v0, "changing UI_NIGHT_MODE"

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/IconSource;->reload(Ljava/lang/String;)V

    :cond_9
    const-string p1, "onConfigurationChanged end"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_a
    const-string p0, "backgroundManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_b
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_c
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_d
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 8

    const-string v0, "!@Boot_EBS_D: Launcher.onCreate()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/activity/i;->onCreate(Landroid/os/Bundle;)V

    new-instance v0, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->k:Landroid/content/res/Configuration;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->k:Landroid/content/res/Configuration;

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Lcom/sec/android/app/launcher/Launcher;->g(Landroid/content/res/Configuration;)V

    goto :goto_0

    :cond_0
    const-string p0, "oldConfig"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/sec/android/app/launcher/Launcher;->workProfileStringCache:Lcom/honeyspace/ui/common/model/WorkProfileStringCache;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->loadString()V

    const v0, 0x7f0d008d

    invoke-virtual {p0, v0}, Landroidx/activity/i;->setContentView(I)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v0

    invoke-virtual {v0, p0}, Lh8/y2;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->update(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {v0, v2}, Ly0/m1;->a(Landroid/view/Window;Z)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->f()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v0

    new-instance v2, Lgl/e0;

    invoke-direct {v2, p0}, Lgl/e0;-><init>(Lcom/sec/android/app/launcher/Launcher;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/sdk/source/IconSource;->addLiveIconClearCallBack(Lum/a;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const-string v3, "window"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, p0, v2, p1}, Lh8/y2;->g(Landroid/content/Context;Landroid/view/Window;Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/Launcher;->backgroundManager:Lcom/honeyspace/sdk/BackgroundManager;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroidx/activity/i;->getLifecycle()Landroidx/lifecycle/Lifecycle;

    move-result-object v2

    const-string v3, "lifecycle"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, p0, v0, v2}, Lcom/honeyspace/sdk/BackgroundManager;->addViews(Landroid/content/Context;Landroid/view/ViewGroup;Landroidx/lifecycle/Lifecycle;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->f()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getPredictionDataSource()Lcom/honeyspace/sdk/source/PredictionDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PredictionDataSource;->initAllPredictionData()V

    sget-object p1, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/sec/android/app/launcher/Launcher;->broadcastDispatcher:Lcom/honeyspace/common/utils/BroadcastDispatcher;

    if-eqz p1, :cond_2

    const-string v0, "com.honeyspace.action.closeall"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance v0, Lgl/f0;

    invoke-direct {v0, p0, v1}, Lgl/f0;-><init>(Lcom/sec/android/app/launcher/Launcher;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    goto :goto_1

    :cond_2
    const-string p0, "broadcastDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_1
    sget-object p1, Lcom/honeyspace/common/utils/IconBaseInfo;->INSTANCE:Lcom/honeyspace/common/utils/IconBaseInfo;

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/utils/IconBaseInfo;->updateHoneySpaceIconTextRatio(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->densityDpi:I

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDensity()I

    move-result v0

    if-lez v0, :cond_4

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->getCurrentDensity()I

    move-result v0

    if-eq v0, p1, :cond_4

    const-string p1, "densityDpi Changed - updateWidgetMap"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v2

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v3

    const/4 v4, 0x0

    new-instance v5, Lgl/d0;

    invoke-direct {v5, p0, v1}, Lgl/d0;-><init>(Lcom/sec/android/app/launcher/Launcher;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_4
    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->d()Lcom/honeyspace/sdk/source/DeviceStatusSource;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->densityDpi:I

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource;->setCurrentDensity(I)V

    iget-object p0, p0, Lcom/sec/android/app/launcher/Launcher;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Lcom/honeyspace/common/log/SALogging;->registerStatusLoggingList()V

    return-void

    :cond_5
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_6
    const-string p0, "backgroundManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_7
    const-string p0, "workProfileStringCache"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onDestroy()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    const-string v0, "onDestroy"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v0

    invoke-virtual {v0, p0}, Lh8/y2;->c(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object p0

    iget-object p0, p0, Lh8/y2;->o:Lh8/j3;

    const/4 v0, 0x0

    iput-object v0, p0, Lh8/j3;->k:Landroid/view/Window;

    const/4 v0, -0x1

    iput v0, p0, Lh8/j3;->l:I

    return-void
.end method

.method public final onEnterAnimationComplete()V
    .locals 1

    invoke-super {p0}, Landroid/app/Activity;->onEnterAnimationComplete()V

    const-string v0, "onEnterAnimationComplete"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    iget-object v0, v0, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySpace;->enterAnimationComplete()V

    :cond_1
    return-void
.end method

.method public final onNewIntent(Landroid/content/Intent;)V
    .locals 1

    invoke-super {p0, p1}, Landroidx/activity/i;->onNewIntent(Landroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    iget-object v0, v0, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneySpace;->onNewIntent(Landroid/content/Intent;)V

    :cond_1
    return-void
.end method

.method public final onPause()V
    .locals 1

    const-string v0, "!@Boot_EBS_D: Launcher.onPause()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/sec/android/app/launcher/Launcher;->h(Z)V

    sget-object p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->cancelTimer()V

    return-void
.end method

.method public final onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-static {v0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v1

    invoke-virtual {v1, v0}, Lh8/y2;->getHoneySystemController(I)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v1

    invoke-interface {v1, p0, v0, p1}, Lcom/honeyspace/sdk/HoneySystemController;->onProvideKeyboardShortcuts(Landroid/content/Context;ILjava/util/List;)Ljava/util/List;

    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onProvideKeyboardShortcuts(Ljava/util/List;Landroid/view/Menu;I)V

    return-void
.end method

.method public final onResume()V
    .locals 7

    const-string v0, "!@Boot_EBS_D: Launcher.onResume()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/sec/android/app/launcher/Launcher;->h(Z)V

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v1

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    const/4 v3, 0x0

    new-instance v4, Lgl/g0;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v5}, Lgl/g0;-><init>(Lcom/sec/android/app/launcher/Launcher;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object v1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->createTimer()V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v2

    const-string v3, "window"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Lh8/y2;->o:Lh8/j3;

    invoke-virtual {v1, v2}, Lh8/j3;->a(Landroid/view/Window;)V

    sget-boolean v1, Lcom/android/launcher3/notification/NotificationListener;->k:Z

    sget-boolean v1, Lcom/android/launcher3/notification/NotificationListener;->k:Z

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "notification_badging"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v3

    :goto_0
    if-eqz v0, :cond_2

    const-string v0, "NotificationListener"

    const-string v1, "send rebind broadcast and request rebind"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.samsung.notification.REQUEST_REBIND_LISTENER"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "packageName"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "className"

    const-string v2, "com.android.launcher3.notification.NotificationListener"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v1, Lcom/honeyspace/sdk/UserHandleWrapper;->INSTANCE:Lcom/honeyspace/sdk/UserHandleWrapper;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/UserHandleWrapper;->getMyUserId()I

    move-result v1

    const-string v2, "android.intent.extra.user_handle"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Lcom/android/launcher3/notification/NotificationListener;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v0}, Landroid/service/notification/NotificationListenerService;->requestRebind(Landroid/content/ComponentName;)V

    :cond_2
    :goto_1
    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    const-string v0, "outState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroidx/activity/i;->onSaveInstanceState(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->e()Lh8/y2;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    iget-object v0, v0, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySpace;

    if-eqz p0, :cond_1

    invoke-interface {p0, p1}, Lcom/honeyspace/sdk/HoneySpace;->onSaveInstanceState(Landroid/os/Bundle;)V

    :cond_1
    return-void
.end method

.method public final onStart()V
    .locals 1

    const-string v0, "!@Boot_EBS_D: Launcher.onStart()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    return-void
.end method

.method public final onStop()V
    .locals 1

    const-string v0, "!@Boot_EBS_D: Launcher.onStop()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public final onTrimMemory(I)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onTrimMemory : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/sec/android/app/launcher/Launcher;->f()Lcom/honeyspace/sdk/HoneySystemSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/IconSource;->clearPackageIcons()V

    invoke-super {p0, p1}, Landroidx/activity/i;->onTrimMemory(I)V

    return-void
.end method

.method public final startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V
    .locals 2

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startActivityForResult request : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    const/16 v0, 0xa

    if-eq p2, v0, :cond_0

    new-instance v0, Lrl/b;

    invoke-direct {v0, p0, p2}, Lrl/b;-><init>(Landroid/app/Activity;I)V

    iput-object p1, v0, Lrl/b;->j:Landroid/content/Intent;

    iput-object p3, v0, Lrl/b;->p:Landroid/os/Bundle;

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "start-activity-params"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    const p2, 0x10208000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "Intent(context, ProxyAct\u2026AR_TASK\n                )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    :cond_0
    invoke-super {p0, p1, p2, p3}, Landroidx/activity/i;->startActivityForResult(Landroid/content/Intent;ILandroid/os/Bundle;)V

    :goto_0
    return-void
.end method

.method public final startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V
    .locals 2

    const-string v0, "intent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startIntentSenderForResult request : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    new-instance v0, Lrl/b;

    invoke-direct {v0, p0, p2}, Lrl/b;-><init>(Landroid/app/Activity;I)V

    iput-object p1, v0, Lrl/b;->k:Landroid/content/IntentSender;

    iput-object p3, v0, Lrl/b;->l:Landroid/content/Intent;

    iput p4, v0, Lrl/b;->m:I

    iput p5, v0, Lrl/b;->n:I

    iput p6, v0, Lrl/b;->o:I

    iput-object p7, v0, Lrl/b;->p:Landroid/os/Bundle;

    new-instance p1, Landroid/content/Intent;

    const-class p2, Lcom/sec/android/app/launcher/proxy/ProxyActivityStarter;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "start-activity-params"

    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    move-result-object p1

    const p2, 0x10208000

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "Intent(context, ProxyAct\u2026AR_TASK\n                )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-super/range {p0 .. p7}, Landroidx/activity/i;->startIntentSenderForResult(Landroid/content/IntentSender;ILandroid/content/Intent;IIILandroid/os/Bundle;)V

    sget-object p1, Lmm/n;->a:Lmm/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Error occurred : "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-void
.end method
