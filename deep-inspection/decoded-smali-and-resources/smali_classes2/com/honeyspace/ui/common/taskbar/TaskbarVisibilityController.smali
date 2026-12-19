.class public final Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$Companion;

.field private static final EDGE_SETTING_PACKAGE:Ljava/lang/String; = "com.samsung.app.honeyspace.edge"

.field private static final LAUNCHER_PACKAGE:Ljava/lang/String; = "com.sec.android.app.launcher"

.field private static final LAUNCHER_PROXY_ACTIVITY:Ljava/lang/String; = "com.sec.android.app.launcher.proxy.ProxyActivityStarter"

.field private static final LAUNCHER_SETTING_PACKAGE:Ljava/lang/String; = "com.android.homescreen.settings"

.field private static final LAUNCHER_TEST_ACTIVITY:Ljava/lang/String; = "com.sec.android.app.launcher.test.TestActivity"

.field private static final TASK_CHANGE_HIDE_DELAY:J = 0x64L

.field private static final TASK_CHANGE_SHOW_DELAY:J = 0xfaL


# instance fields
.field private final combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field private configuration:Landroid/content/res/Configuration;

.field private final deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

.field private final honeySpaceSingleDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private isGestureTransition:Z

.field private isMinusOnePage:Z

.field private needToHideFlag:Z

.field private final tag:Ljava/lang/String;

.field private taskStackListener:Lcom/android/systemui/shared/system/TaskStackChangeListener;

.field private visibilityChangeJob:Lkotlinx/coroutines/Job;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->Companion:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$Companion;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeySpaceScope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceSingleDispatcher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemController"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "combinedDexInfo"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySpaceSingleDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p6, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p7, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    const-string p2, "TaskbarVisibilityController"

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->tag:Ljava/lang/String;

    sget-object p2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getRecentShowing()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getLauncherShowing()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p3

    invoke-static {p3}, Lgi/k;->j(Ljava/lang/Object;)V

    new-instance p4, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;

    const/4 p6, 0x0

    invoke-direct {p4, p0, p6}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Lkotlin/coroutines/Continuation;)V

    invoke-static {p2, p3, p4}, Lkotlinx/coroutines/flow/FlowKt;->flowCombine(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/flow/Flow;Lum/f;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p2

    if-eqz p2, :cond_1

    invoke-static {p2, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    :cond_1
    new-instance p1, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)V

    invoke-interface {p5, p1}, Lcom/honeyspace/sdk/HoneySystemController;->setGestureTransitionCallback(Lum/e;)V

    :goto_0
    return-void
.end method

.method public static final synthetic access$getDeviceStatusSource$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    return-object p0
.end method

.method public static final synthetic access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method public static final synthetic access$getLauncherShowing(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getLauncherShowing()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getNeedToHideFlag$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->needToHideFlag:Z

    return p0
.end method

.method public static final synthetic access$getVisibilityChangeJob$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->visibilityChangeJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public static final synthetic access$initMinusOnePage(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->initMinusOnePage()V

    return-void
.end method

.method public static final synthetic access$isDock(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isDock()Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isGestureTransition$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isGestureTransition:Z

    return p0
.end method

.method public static final synthetic access$isLauncherPackage(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Landroid/content/ComponentName;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isLauncherPackage(Landroid/content/ComponentName;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$isMinusOnePage$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isMinusOnePage:Z

    return p0
.end method

.method public static final synthetic access$isRecent(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isRecent()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$isResume(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isResume()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setGestureTransition$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isGestureTransition:Z

    return-void
.end method

.method private final getLauncherShowing()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "LauncherShowing"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0
.end method

.method private final getRecentShowing()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "RecentShowing"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    return-object p0
.end method

.method private final getTaskStackListener()Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)V

    return-object v0
.end method

.method private final initMinusOnePage()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v1, "GetWorkspaceLayoutParameter"

    invoke-static {v0, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    if-eqz v0, :cond_0

    const-string v2, "IsDiscoverPageTotallyShown"

    invoke-virtual {v0, v2}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    iput-boolean v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isMinusOnePage:Z

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "initMinusOnePage: isMinusOnePage = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final isDock()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->combinedDexInfo:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final isLauncherPackage(Landroid/content/ComponentName;)Z
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const-string v0, "com.sec.android.app.launcher"

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "com.sec.android.app.launcher.test.TestActivity"

    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "com.sec.android.app.launcher.proxy.ProxyActivityStarter"

    invoke-static {p0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "cn.className"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "com.android.homescreen.settings"

    invoke-static {p0, v2, v0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "com.samsung.app.honeyspace.edge"

    invoke-static {p0, p1, v0}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private final isRecent()Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getRecentShowing()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final isResume()Ljava/lang/Boolean;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getLauncherShowing()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static synthetic updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    const/4 p1, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    const-wide/16 p2, 0x0

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility(ZJ)V

    return-void
.end method


# virtual methods
.method public final configurationChanged(Landroid/content/res/Configuration;)V
    .locals 6

    const-string v0, "config"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configuration:Landroid/content/res/Configuration;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configuration:Landroid/content/res/Configuration;

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configuration:Landroid/content/res/Configuration;

    iget p1, p1, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    if-eqz v0, :cond_1

    iget v0, v0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configuration:Landroid/content/res/Configuration;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "configurationChanged configuration:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public final destroy()V
    .locals 2

    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->taskStackListener:Lcom/android/systemui/shared/system/TaskStackChangeListener;

    invoke-virtual {v0, v1}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->unregisterTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->taskStackListener:Lcom/android/systemui/shared/system/TaskStackChangeListener;

    return-void
.end method

.method public final getConfiguration()Landroid/content/res/Configuration;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configuration:Landroid/content/res/Configuration;

    return-object p0
.end method

.method public final getNeedToHide()Z
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->needToHideFlag:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configuration:Landroid/content/res/Configuration;

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    iget p0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    const/4 v2, 0x5

    if-ne p0, v2, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v0

    :cond_2
    :goto_1
    return v1
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v0, "TaskbarState"

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    return-object p0
.end method

.method public final init()V
    .locals 1

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskState()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->taskStackListener:Lcom/android/systemui/shared/system/TaskStackChangeListener;

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->getTaskStackListener()Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$getTaskStackListener$1;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->taskStackListener:Lcom/android/systemui/shared/system/TaskStackChangeListener;

    invoke-static {}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->getInstance()Lcom/android/systemui/shared/system/TaskStackChangeListeners;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->taskStackListener:Lcom/android/systemui/shared/system/TaskStackChangeListener;

    invoke-virtual {v0, p0}, Lcom/android/systemui/shared/system/TaskStackChangeListeners;->registerTaskStackListener(Lcom/android/systemui/shared/system/TaskStackChangeListener;)V

    :cond_1
    return-void
.end method

.method public final setConfiguration(Landroid/content/res/Configuration;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->configuration:Landroid/content/res/Configuration;

    return-void
.end method

.method public final updateMinusOnePageVisibility(Z)V
    .locals 7

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isMinusOnePage:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "updateMinusOnePageVisibility isMinusOnePage:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->isMinusOnePage:Z

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    return-void
.end method

.method public final updateTaskbarEvent(J)V
    .locals 7

    const-wide/32 v0, 0x48ac5

    and-long/2addr v0, p1

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->needToHideFlag:Z

    if-eq v1, v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateTaskbarEvent needToHide:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " stateFlags:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->needToHideFlag:Z

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public final updateVisibility(ZJ)V
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->visibilityChangeJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iget-object v3, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySpaceScope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v4, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->honeySpaceSingleDispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v5, 0x0

    new-instance v0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;

    const/4 v11, 0x0

    move-object v6, v0

    move-object v7, p0

    move-wide v8, p2

    move v10, p1

    invoke-direct/range {v6 .. v11}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$updateVisibility$1;-><init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;JZLkotlin/coroutines/Continuation;)V

    const/4 v7, 0x2

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->visibilityChangeJob:Lkotlinx/coroutines/Job;

    return-void
.end method
