.class Lcom/honeyspace/common/stub/ExtukManager$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/stub/ExtukManager;->initServiceConnection(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/common/stub/ExtukManager;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/stub/ExtukManager;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    iput-object p2, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/common/stub/ExtukManager$1;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/stub/ExtukManager$1;->lambda$onServiceConnected$0()V

    return-void
.end method

.method private synthetic lambda$onServiceConnected$0()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-static {v0}, Lcom/honeyspace/common/stub/ExtukManager;->b(Lcom/honeyspace/common/stub/ExtukManager;)Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-static {p0}, Lcom/honeyspace/common/stub/ExtukManager;->b(Lcom/honeyspace/common/stub/ExtukManager;)Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/common/stub/ExtukManager$ExtukListener;->onResult()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 4

    const-string p1, ""

    const-string v0, "Edge.ExtukManager"

    const-string v1, "onServiceConnected extuk : "

    :try_start_0
    sget v2, Ljg/b;->e:I

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    const-string v2, "com.samsung.android.deviceidservice.IDeviceIdService"

    invoke-interface {p2, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v2

    if-eqz v2, :cond_1

    instance-of v3, v2, Ljg/c;

    if-eqz v3, :cond_1

    move-object p2, v2

    check-cast p2, Ljg/c;

    goto :goto_0

    :cond_1
    new-instance v2, Ljg/a;

    invoke-direct {v2, p2}, Ljg/a;-><init>(Landroid/os/IBinder;)V

    move-object p2, v2

    :goto_0
    if-eqz p2, :cond_2

    iget-object v2, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    check-cast p2, Ljg/a;

    invoke-virtual {p2}, Ljg/a;->Y()Ljava/lang/String;

    move-result-object p2

    invoke-static {v2, p2}, Lcom/honeyspace/common/stub/ExtukManager;->c(Lcom/honeyspace/common/stub/ExtukManager;Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-static {v1}, Lcom/honeyspace/common/stub/ExtukManager;->a(Lcom/honeyspace/common/stub/ExtukManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :cond_2
    const-string p2, "deviceIdService is null"

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p2, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-static {p2, p1}, Lcom/honeyspace/common/stub/ExtukManager;->c(Lcom/honeyspace/common/stub/ExtukManager;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onServiceConnected RemoteException : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p2, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-static {p2, p1}, Lcom/honeyspace/common/stub/ExtukManager;->c(Lcom/honeyspace/common/stub/ExtukManager;Ljava/lang/String;)V

    :goto_1
    iget-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    invoke-static {p1}, Lcom/honeyspace/common/stub/ExtukManager;->a(Lcom/honeyspace/common/stub/ExtukManager;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->this$0:Lcom/honeyspace/common/stub/ExtukManager;

    iget-object p2, p0, Lcom/honeyspace/common/stub/ExtukManager$1;->val$context:Landroid/content/Context;

    invoke-static {p1, p2}, Lcom/honeyspace/common/stub/ExtukManager;->d(Lcom/honeyspace/common/stub/ExtukManager;Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/honeyspace/common/stub/ExtukManager;->c(Lcom/honeyspace/common/stub/ExtukManager;Ljava/lang/String;)V

    :cond_3
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance p2, Lcom/honeyspace/common/stub/a;

    const/4 v0, 0x0

    invoke-direct {p2, v0, p0}, Lcom/honeyspace/common/stub/a;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    const-string p0, "Edge.ExtukManager"

    const-string p1, "onServiceDisconnected"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
