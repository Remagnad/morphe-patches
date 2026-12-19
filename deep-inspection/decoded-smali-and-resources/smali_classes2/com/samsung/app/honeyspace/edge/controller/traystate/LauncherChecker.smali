.class public Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private mIsChecked:Z

.field private mIsLauncher:Z

.field private mResumedCn:Landroid/content/ComponentName;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsChecked:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsLauncher:Z

    return-void
.end method


# virtual methods
.method public isLauncher(Landroid/content/Context;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsChecked:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsChecked:Z

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mResumedCn:Landroid/content/ComponentName;

    invoke-static {p1, v0}, Lhi/a;->h0(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsLauncher:Z

    :cond_0
    iget-boolean p0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsLauncher:Z

    return p0
.end method

.method public reset()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsLauncher:Z

    iput-boolean v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mIsChecked:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mResumedCn:Landroid/content/ComponentName;

    return-void
.end method

.method public setResumedCn(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x2

    invoke-static {p1, v0}, Lhi/a;->K(Landroid/content/Context;I)Landroid/content/ComponentName;

    move-result-object p1

    iput-object p1, p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/LauncherChecker;->mResumedCn:Landroid/content/ComponentName;

    return-void
.end method
