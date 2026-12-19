.class public final Lcom/samsung/android/gtscell/utils/GtsProcessController;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/samsung/android/gtscell/utils/GtsProcessController;

.field private static final TIMEOUT:J = 0x7530L

.field private static final forcingToImportant:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final permissionState:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final shouldCheckPermission:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static timer:Lcom/samsung/android/gtscell/utils/GtsTimer;

.field private static final token:Landroid/os/IBinder;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/samsung/android/gtscell/utils/GtsProcessController;

    invoke-direct {v0}, Lcom/samsung/android/gtscell/utils/GtsProcessController;-><init>()V

    sput-object v0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->INSTANCE:Lcom/samsung/android/gtscell/utils/GtsProcessController;

    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    sput-object v0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->token:Landroid/os/IBinder;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->forcingToImportant:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->shouldCheckPermission:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->permissionState:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getForcingToImportant$p(Lcom/samsung/android/gtscell/utils/GtsProcessController;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    sget-object p0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->forcingToImportant:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method public static final synthetic access$getToken$p(Lcom/samsung/android/gtscell/utils/GtsProcessController;)Landroid/os/IBinder;
    .locals 0

    sget-object p0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->token:Landroid/os/IBinder;

    return-object p0
.end method

.method private final getActivityManager(Landroid/content/Context;)Landroid/app/ActivityManager;
    .locals 0

    const-string p0, "activity"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_0

    check-cast p0, Landroid/app/ActivityManager;

    return-object p0

    :cond_0
    new-instance p0, Lmm/l;

    const-string p1, "null cannot be cast to non-null type android.app.ActivityManager"

    invoke-direct {p0, p1}, Lmm/l;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final setProcessImportant(Landroid/content/Context;Z)V
    .locals 5

    const-string v0, "setProcessImportant isForeground:"

    const-string v1, "context"

    invoke-static {p1, v1}, Lgi/k;->n(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v1, Lcom/samsung/android/gtscell/utils/Config;->INSTANCE:Lcom/samsung/android/gtscell/utils/Config;

    invoke-virtual {v1}, Lcom/samsung/android/gtscell/utils/Config;->isSamsungDevice()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/samsung/android/gtscell/utils/GtsProcessController;->shouldCheckPermission:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "android.permission.SET_PROCESS_LIMIT"

    invoke-virtual {p1, v1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    sget-object v3, Lcom/samsung/android/gtscell/utils/GtsProcessController;->permissionState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    :cond_1
    sget-object v1, Lcom/samsung/android/gtscell/utils/GtsProcessController;->permissionState:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    if-nez v1, :cond_8

    :try_start_0
    sget-object v1, Lcom/samsung/android/gtscell/utils/GtsProcessController;->forcingToImportant:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-nez p2, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    move v3, v2

    :goto_0
    invoke-virtual {v1, v3, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v3

    if-eqz v3, :cond_5

    sget-object v1, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {v1}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-interface {v1, v0, v3}, Lcom/samsung/android/gtscell/log/GLogger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context.applicationContext"

    invoke-static {v0, v1}, Lgi/k;->i(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/samsung/android/gtscell/utils/GtsProcessController;->getActivityManager(Landroid/content/Context;)Landroid/app/ActivityManager;

    move-result-object v0

    sget-object v1, Lcom/samsung/android/gtscell/utils/GtsProcessController;->token:Landroid/os/IBinder;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v3

    invoke-virtual {v0, v1, v3, p2}, Landroid/app/ActivityManager;->semSetProcessImportant(Landroid/os/IBinder;IZ)V

    if-eqz p2, :cond_3

    new-instance v1, Lcom/samsung/android/gtscell/utils/GtsTimer;

    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lcom/samsung/android/gtscell/utils/GtsProcessController$setProcessImportant$$inlined$runCatching$lambda$1;

    invoke-direct {v4, v0, p0, p2, p1}, Lcom/samsung/android/gtscell/utils/GtsProcessController$setProcessImportant$$inlined$runCatching$lambda$1;-><init>(Landroid/app/ActivityManager;Lcom/samsung/android/gtscell/utils/GtsProcessController;ZLandroid/content/Context;)V

    const-wide/16 p0, 0x7530

    invoke-direct {v1, v3, p0, p1, v4}, Lcom/samsung/android/gtscell/utils/GtsTimer;-><init>(Landroid/os/Handler;JLjava/lang/Runnable;)V

    invoke-virtual {v1}, Lcom/samsung/android/gtscell/utils/GtsTimer;->start()V

    sput-object v1, Lcom/samsung/android/gtscell/utils/GtsProcessController;->timer:Lcom/samsung/android/gtscell/utils/GtsTimer;

    goto :goto_1

    :cond_3
    sget-object p0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->timer:Lcom/samsung/android/gtscell/utils/GtsTimer;

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/utils/GtsTimer;->stop()V

    :cond_4
    const/4 p0, 0x0

    sput-object p0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->timer:Lcom/samsung/android/gtscell/utils/GtsTimer;

    goto :goto_1

    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_6

    sget-object p0, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object p0

    const-string p1, "timer refresh"

    new-array p2, v2, [Ljava/lang/Object;

    invoke-interface {p0, p1, p2}, Lcom/samsung/android/gtscell/log/GLogger;->info(Ljava/lang/String;[Ljava/lang/Object;)V

    sget-object p0, Lcom/samsung/android/gtscell/utils/GtsProcessController;->timer:Lcom/samsung/android/gtscell/utils/GtsTimer;

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Lcom/samsung/android/gtscell/utils/GtsTimer;->refresh()V

    :cond_6
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    invoke-static {p0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p0

    :goto_2
    invoke-static {p0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-nez p0, :cond_7

    goto :goto_3

    :cond_7
    sget-object p1, Lcom/samsung/android/gtscell/log/GLogger;->Companion:Lcom/samsung/android/gtscell/log/GLogger$Companion;

    invoke-virtual {p1}, Lcom/samsung/android/gtscell/log/GLogger$Companion;->getGlobal()Lcom/samsung/android/gtscell/log/GLogger;

    move-result-object p1

    const-string p2, "setProcessImportant"

    new-array v0, v2, [Ljava/lang/Object;

    invoke-interface {p1, p0, p2, v0}, Lcom/samsung/android/gtscell/log/GLogger;->error(Ljava/lang/Throwable;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_8
    :goto_3
    return-void
.end method
