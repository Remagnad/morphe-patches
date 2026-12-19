.class public final Lf7/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final d:Lj7/a;

.field public static e:Lf7/f;

.field public static final f:J


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/util/concurrent/ExecutorService;

.field public final c:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Lj7/a;

    const-string v1, "SetupCompatServiceInvoker"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lj7/a;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lf7/f;->d:Lj7/a;

    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xa

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lf7/f;->f:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf7/f;->a:Landroid/content/Context;

    sget-object p1, Lf7/a;->b:Lf7/a;

    iget-object p1, p1, Lf7/a;->a:Ljava/util/concurrent/Executor;

    check-cast p1, Ljava/util/concurrent/ExecutorService;

    iput-object p1, p0, Lf7/f;->b:Ljava/util/concurrent/ExecutorService;

    sget-wide v0, Lf7/f;->f:J

    iput-wide v0, p0, Lf7/f;->c:J

    return-void
.end method

.method public static declared-synchronized a(Landroid/content/Context;)Lf7/f;
    .locals 2

    const-class v0, Lf7/f;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lf7/f;->e:Lf7/f;

    if-nez v1, :cond_0

    new-instance v1, Lf7/f;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v1, p0}, Lf7/f;-><init>(Landroid/content/Context;)V

    sput-object v1, Lf7/f;->e:Lf7/f;

    :cond_0
    sget-object p0, Lf7/f;->e:Lf7/f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method


# virtual methods
.method public final b(ILandroid/os/Bundle;)V
    .locals 3

    const/4 v0, 0x1

    :try_start_0
    iget-object v1, p0, Lf7/f;->b:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lt2/a;

    invoke-direct {v2, p0, p1, p2, v0}, Lt2/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-array p2, v0, [Ljava/lang/Object;

    const/4 v0, 0x0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, p2, v0

    const-string p1, "Metric of type %d dropped since queue is full."

    invoke-static {p1, p2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Lf7/f;->d:Lj7/a;

    invoke-virtual {p2, p1, p0}, Lj7/a;->b(Ljava/lang/String;Ljava/lang/Exception;)V

    :goto_0
    return-void
.end method
