.class public final Ltk/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final j:Z


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lhk/z;

.field public c:Lcom/honeyspace/common/stub/SamsungAccountManager;

.field public d:Lcom/honeyspace/common/stub/ExtukManager;

.field public e:Ltk/b;

.field public f:I

.field public g:Ltk/a;

.field public h:Ltk/a;

.field public i:Ljava/net/HttpURLConnection;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Ltk/c;->j:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Ltk/c;->b:Lhk/z;

    iput-object v0, p0, Ltk/c;->e:Ltk/b;

    const/4 v0, -0x1

    iput v0, p0, Ltk/c;->f:I

    iput-object p1, p0, Ltk/c;->a:Landroid/content/Context;

    new-instance p1, Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-direct {p1}, Lcom/honeyspace/common/stub/SamsungAccountManager;-><init>()V

    iput-object p1, p0, Ltk/c;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    new-instance p1, Lcom/honeyspace/common/stub/ExtukManager;

    invoke-direct {p1}, Lcom/honeyspace/common/stub/ExtukManager;-><init>()V

    iput-object p1, p0, Ltk/c;->d:Lcom/honeyspace/common/stub/ExtukManager;

    return-void
.end method

.method public static d(Landroid/content/Context;)I
    .locals 3

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "getRestoredVersionCode"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "version"

    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static i(Landroid/content/Context;I)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.intent.action.BADGE_COUNT_UPDATE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "badge_count"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "badge_count_package_name"

    const-string v2, "com.samsung.app.honeyspace.edge.settings"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "badge_count_class_name"

    const-string v2, "com.samsung.app.honeyspace.edge.settings.checkUpdate"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setSettingBadgeCount badge: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "Edge.CheckForUpdates"

    invoke-static {v1, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    new-instance p1, Landroid/content/Intent;

    const-string v0, "com.samsung.settings.SETTINGS_BADGE_COUNT_UPDATE"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Ltk/c;->b:Lhk/z;

    if-eqz v0, :cond_1

    const-string v0, "Edge.CheckForUpdates"

    const-string v1, "mUpdateTask try to be canceled. OnPause "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Ltk/c;->b:Lhk/z;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    const/4 v0, 0x0

    iput-object v0, p0, Ltk/c;->b:Lhk/z;

    iget-object v0, p0, Ltk/c;->e:Ltk/b;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ltk/b;->onCancelCheck()V

    :cond_0
    iget-object p0, p0, Ltk/c;->i:Ljava/net/HttpURLConnection;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    return-void
.end method

.method public final b()Z
    .locals 3

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "getDataTransConfirmed"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "confirmed"

    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final c()Z
    .locals 3

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "getNetworkConnConfirmed"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "confirmed"

    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final e()Z
    .locals 1

    iget-object v0, p0, Ltk/c;->d:Lcom/honeyspace/common/stub/ExtukManager;

    if-eqz v0, :cond_1

    iget-object p0, p0, Ltk/c;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final f()Z
    .locals 6

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "getTime"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    const-wide/16 v0, -0x1

    if-eqz p0, :cond_0

    const-string v2, "time"

    invoke-virtual {p0, v2}, Landroid/os/BaseBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v2

    goto :goto_0

    :cond_0
    move-wide v2, v0

    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long p0, v2, v0

    if-eqz p0, :cond_2

    sub-long/2addr v4, v2

    const-wide/32 v0, 0x5265c00

    cmp-long p0, v4, v0

    if-lez p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 p0, 0x1

    :goto_2
    return p0
.end method

.method public final g()Z
    .locals 3

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "isUpdateAvailable"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2, v2}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "availability"

    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final h()Z
    .locals 4

    iget-object v0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-static {v0}, Ltm/a;->V(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string p0, "Edge.CheckForUpdates"

    const-string v0, "needToCheckAppUpdate : SamsungApps is not installed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_0
    invoke-static {v0}, Ltk/c;->d(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Ltm/a;->O(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-eq v1, v0, :cond_1

    invoke-virtual {p0, v2}, Ltk/c;->j(Z)V

    const/4 p0, 0x1

    return p0

    :cond_1
    invoke-virtual {p0}, Ltk/c;->f()Z

    move-result p0

    return p0
.end method

.method public final j(Z)V
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "availability"

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "setUpdateAvailability"

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v1, v2, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void
.end method

.method public final k(Z)V
    .locals 3

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "isShow"

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/samsung/app/honeyspace/edge/settings/CheckForUpdateProvider;->e:Landroid/net/Uri;

    const-string v1, "setUpdatePopupShowState"

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v1, v2, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    return-void
.end method

.method public final l(Ltk/b;)V
    .locals 2

    const-string v0, "Edge.CheckForUpdates"

    :try_start_0
    const-string v1, "startCheckUpdateAvailable"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Ltk/c;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Ltk/c;->e:Ltk/b;

    iget-object p1, p0, Ltk/c;->h:Ltk/a;

    if-nez p1, :cond_1

    new-instance p1, Ltk/a;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Ltk/a;-><init>(Ltk/c;I)V

    iput-object p1, p0, Ltk/c;->h:Ltk/a;

    :cond_1
    iget-object p1, p0, Ltk/c;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iget-object v1, p0, Ltk/c;->h:Ltk/a;

    invoke-virtual {p1, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->setListener(Lcom/honeyspace/common/stub/SamsungAccountManager$SamsungAccountListener;)V

    iget-object p1, p0, Ltk/c;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iget-object p0, p0, Ltk/c;->a:Landroid/content/Context;

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->bindService(Landroid/content/Context;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p0, "Service is already unbinded"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public final m()V
    .locals 2

    const-string v0, "Edge.CheckForUpdates"

    const-string v1, "unbindService"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Ltk/c;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iget-object v1, p0, Ltk/c;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->unbindService(Landroid/content/Context;)V

    :cond_0
    iget-object v0, p0, Ltk/c;->d:Lcom/honeyspace/common/stub/ExtukManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/stub/ExtukManager;->unbindService(Landroid/content/Context;)V

    :cond_1
    const/4 v0, 0x0

    iput-object v0, p0, Ltk/c;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    iput-object v0, p0, Ltk/c;->d:Lcom/honeyspace/common/stub/ExtukManager;

    iput-object v0, p0, Ltk/c;->g:Ltk/a;

    iput-object v0, p0, Ltk/c;->h:Ltk/a;

    iput-object v0, p0, Ltk/c;->e:Ltk/b;

    return-void
.end method
