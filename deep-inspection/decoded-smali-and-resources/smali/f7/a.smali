.class public final Lf7/a;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:Lf7/a;


# instance fields
.field public final a:Ljava/util/concurrent/Executor;


# direct methods
.method public static constructor <clinit>()V
    .locals 11

    new-instance v0, Lf7/a;

    new-instance v9, Ljava/util/concurrent/ThreadPoolExecutor;

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-wide/16 v4, 0x0

    sget-object v6, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v7, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x32

    invoke-direct {v7, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v8, Landroidx/emoji2/text/a;

    const/4 v1, 0x1

    const-string v10, "SetupCompatServiceInvoker"

    invoke-direct {v8, v10, v1}, Landroidx/emoji2/text/a;-><init>(Ljava/lang/String;I)V

    move-object v1, v9

    invoke-direct/range {v1 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-direct {v0, v9}, Lf7/a;-><init>(Ljava/util/concurrent/ThreadPoolExecutor;)V

    sput-object v0, Lf7/a;->b:Lf7/a;

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf7/a;->a:Ljava/util/concurrent/Executor;

    return-void
.end method
