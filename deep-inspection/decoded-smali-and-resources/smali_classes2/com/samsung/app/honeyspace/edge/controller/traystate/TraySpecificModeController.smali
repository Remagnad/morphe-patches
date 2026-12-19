.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;,
        Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;
    }
.end annotation


# static fields
.field private static final AUTH_LOCK_MODE:I = 0x800

.field private static final CAR_MODE:I = 0x4

.field private static final FINDING_LOST_PHONE_PULS_MODE:I = 0x200

.field private static final GAME_TOOLS_LOCK_MODE:I = 0x1000

.field public static final KIDS_MODE:I = 0x1

.field private static final LAUNCHER_LOCK_MODE:I = 0x100

.field private static final LOCK_TASK_MODE:I = 0x8

.field private static final MIRROR_LINK_MODE:I = 0x2

.field static final NORMAL_MODE:I = 0x0

.field private static final QUICK_ACCESS_MODE:I = 0x80

.field private static final TAG:Ljava/lang/String; = "Edge.TraySpecificModeController"

.field private static final USIM_DOWNLOAD_MODE:I = 0x20

.field private static final VIDEO_LOCK_MODE:I = 0x40


# instance fields
.field private mAuthLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;

.field private final mContext:Landroid/content/Context;

.field private mGameToolsLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;

.field private mHandlerStateReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;

.field private final mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;

.field private mMode:I

.field private mReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mHandlerStateReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;

    const/4 v0, 0x0

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->initialize()V

    return-void
.end method

.method public static bridge synthetic a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method public static bridge synthetic b(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;

    return-object p0
.end method

.method public static bridge synthetic c(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;)I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    return p0
.end method

.method public static bridge synthetic d(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->onModeChanged(I)V

    return-void
.end method

.method public static bridge synthetic e(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;IZ)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->setMode(IZ)Z

    move-result p0

    return p0
.end method

.method private finishObservingAuthLock()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mAuthLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;->finish()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mAuthLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;

    :cond_0
    return-void
.end method

.method private finishObservingGameToolsLock()V
    .locals 1

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mGameToolsLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->finish()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mGameToolsLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;

    :cond_0
    return-void
.end method

.method private initialize()V
    .locals 5

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->registerSpecificModeReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->registerHandlerStateReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->startObservingGameToolsLock()V

    sget-boolean v0, Lxj/b;->b:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->startObservingAuthLock()V

    :cond_0
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.HOME"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/high16 v2, 0x10000

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    iget-object v3, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v3, :cond_2

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const-string v4, "com.sec.android.app.kidshome"

    invoke-static {v4, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    const-string v3, "com.sec.android.app.kidshome.apps.ui.AppsActivity"

    invoke-static {v3, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v0, v2

    goto :goto_1

    :cond_2
    :goto_0
    move v0, v1

    :goto_1
    if-eqz v0, :cond_3

    invoke-direct {p0, v2, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->setMode(IZ)Z

    :cond_3
    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    const-string v3, "activity"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    invoke-virtual {v0}, Landroid/app/ActivityManager;->getLockTaskModeState()I

    move-result v0

    if-eqz v0, :cond_4

    move v1, v2

    :cond_4
    if-eqz v1, :cond_5

    const/16 v0, 0x8

    invoke-direct {p0, v0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->setMode(IZ)Z

    :cond_5
    return-void
.end method

.method private isEnableMode(I)Z
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    and-int/2addr p0, p1

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private onModeChanged(I)V
    .locals 0

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mListener:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;

    invoke-interface {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$OnSpecificModeListener;->onModeChanged(I)V

    return-void
.end method

.method private registerHandlerStateReceiver()V
    .locals 7

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mHandlerStateReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;

    if-nez v0, :cond_0

    new-instance v2, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;

    const/4 v0, 0x0

    invoke-direct {v2, p0, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    iput-object v2, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mHandlerStateReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v3

    const-string v4, "com.samsung.android.app.cocktailbarservice.permission.EDGE_HANDLER_STATE"

    const/4 v5, 0x0

    const/4 v6, 0x2

    invoke-virtual/range {v1 .. v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    :cond_0
    return-void
.end method

.method private registerSpecificModeReceiver()V
    .locals 4

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;I)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->getIntentFilter()Landroid/content/IntentFilter;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;

    invoke-static {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;->a(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;)V

    :cond_0
    return-void
.end method

.method private setMode(IZ)Z
    .locals 1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    if-eqz p2, :cond_0

    or-int/2addr p1, v0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    goto :goto_0

    :cond_0
    not-int p1, p1

    and-int/2addr p1, v0

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    :goto_0
    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    if-eq p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private startObservingAuthLock()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mAuthLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mAuthLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$AuthLockObserver;->observer()V

    :cond_0
    return-void
.end method

.method private startObservingGameToolsLock()V
    .locals 3

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mGameToolsLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;

    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {v0, p0, v1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;-><init>(Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mGameToolsLockObserver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;

    invoke-virtual {v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$GameToolsLockObserver;->observer()V

    :cond_0
    return-void
.end method

.method private unregisterHandlerStateReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mHandlerStateReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mHandlerStateReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$HandlerStateReceiver;

    :cond_0
    return-void
.end method

.method private unregisterSpecificModeReceiver()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mReceiver:Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController$SpecificModeReceiver;

    :cond_0
    return-void
.end method


# virtual methods
.method public getMode()I
    .locals 0

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    return p0
.end method

.method public onDestroy()V
    .locals 1

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->unregisterSpecificModeReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->unregisterHandlerStateReceiver()V

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->finishObservingGameToolsLock()V

    sget-boolean v0, Lxj/b;->b:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->finishObservingAuthLock()V

    :cond_0
    return-void
.end method

.method public screenTurnedOn(Z)V
    .locals 1

    if-nez p1, :cond_0

    const/16 p1, 0x100

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->isEnableMode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->setMode(IZ)Z

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->mMode:I

    invoke-direct {p0, p1}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TraySpecificModeController;->onModeChanged(I)V

    :cond_0
    return-void
.end method
