.class public final Lf9/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 7

    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "service"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, -0x1

    :try_start_0
    sget-object p1, Lf9/c;->e:Lf9/c;

    invoke-static {p2}, Lcom/android/vending/appdiscoveryservice/IAppDiscoveryService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/vending/appdiscoveryservice/IAppDiscoveryService;

    move-result-object v0

    sput-object v0, Lf9/c;->h:Lcom/android/vending/appdiscoveryservice/IAppDiscoveryService;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    sget-wide p1, Lf9/c;->j:J

    long-to-int v2, p1

    const/16 v3, 0x14

    const/4 v4, 0x0

    sget-object v5, Lf9/c;->k:Ljava/lang/String;

    sget-object v6, Lf9/c;->m:Lf9/a;

    invoke-interface/range {v0 .. v6}, Lcom/android/vending/appdiscoveryservice/IAppDiscoveryService;->findApps(IIIZLjava/lang/String;Lcom/android/vending/appdiscoveryservice/IAppDiscoveryReceiver;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    sget-object p2, Lf9/c;->e:Lf9/c;

    const-string v0, "unsupported feature - app discovery service"

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onServiceConnected SecurityException : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p1, Lf9/c;->i:Lg9/i0;

    if-eqz p1, :cond_0

    sget-object p2, Lf9/c;->e:Lf9/c;

    invoke-virtual {p1, p0}, Lg9/i0;->a(I)V

    goto :goto_0

    :catch_1
    move-exception p1

    sget-object p2, Lf9/c;->e:Lf9/c;

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onServiceConnected RemoteException : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p1, Lf9/c;->i:Lg9/i0;

    if-eqz p1, :cond_0

    sget-object p2, Lf9/c;->e:Lf9/c;

    invoke-virtual {p1, p0}, Lg9/i0;->a(I)V

    :cond_0
    :goto_0
    sget-object p0, Lf9/c;->e:Lf9/c;

    const-string p1, "service connected - app discovery service"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const-string p0, "name"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lf9/c;->e:Lf9/c;

    const-string p1, "service disconnected - app discovery service"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->debug(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
