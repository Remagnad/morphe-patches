.class public Lcom/honeyspace/common/stub/ExtukManager;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "Edge.ExtukManager"


# instance fields
.field private mExtuk:Ljava/lang/String;

.field private mExtukListener:Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;

.field private mServiceConnection:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtuk:Ljava/lang/String;

    return-void
.end method

.method public static bridge synthetic a(Lcom/honeyspace/common/stub/ExtukManager;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtuk:Ljava/lang/String;

    return-object p0
.end method

.method public static bridge synthetic b(Lcom/honeyspace/common/stub/ExtukManager;)Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtukListener:Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;

    return-object p0
.end method

.method public static bridge synthetic c(Lcom/honeyspace/common/stub/ExtukManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtuk:Ljava/lang/String;

    return-void
.end method

.method public static bridge synthetic d(Lcom/honeyspace/common/stub/ExtukManager;Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/stub/ExtukManager;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getAndroidId(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "android_id"

    invoke-static {p0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private initServiceConnection(Landroid/content/Context;)V
    .locals 1

    new-instance v0, Lcom/honeyspace/common/stub/ExtukManager$1;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/common/stub/ExtukManager$1;-><init>(Lcom/honeyspace/common/stub/ExtukManager;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mServiceConnection:Landroid/content/ServiceConnection;

    return-void
.end method


# virtual methods
.method public bindService(Landroid/content/Context;)V
    .locals 3

    const-string v0, "Edge.ExtukManager"

    const-string v1, "bindService"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Lcom/honeyspace/common/stub/StubUtils;->isChina(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "com.samsung.android.deviceidservice"

    invoke-static {p1, v0}, Lcom/honeyspace/common/stub/StubUtils;->isInstalled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "com.samsung.android.deviceidservice.DeviceIdService"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mServiceConnection:Landroid/content/ServiceConnection;

    if-nez v0, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/stub/ExtukManager;->initServiceConnection(Landroid/content/Context;)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mServiceConnection:Landroid/content/ServiceConnection;

    const/4 v0, 0x1

    invoke-virtual {p1, v1, p0, v0}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    goto :goto_0

    :cond_1
    invoke-direct {p0, p1}, Lcom/honeyspace/common/stub/ExtukManager;->getAndroidId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtuk:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtukListener:Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;

    if-eqz p0, :cond_2

    invoke-interface {p0}, Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;->onResult()V

    :cond_2
    :goto_0
    return-void
.end method

.method public getExtuk()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtuk:Ljava/lang/String;

    return-object p0
.end method

.method public setListener(Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtukListener:Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;

    return-void
.end method

.method public unbindService(Landroid/content/Context;)V
    .locals 2

    const-string v0, "Edge.ExtukManager"

    :try_start_0
    const-string v1, "release ExtukManager"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, p0, Lcom/honeyspace/common/stub/ExtukManager;->mServiceConnection:Landroid/content/ServiceConnection;

    if-nez v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager;->mServiceConnection:Landroid/content/ServiceConnection;

    iput-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager;->mExtukListener:Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "release exception : "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method
