.class public final Landroidx/emoji2/text/m;
.super Luh/a;
.source "SourceFile"


# instance fields
.field public final synthetic t:Luh/a;

.field public final synthetic u:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method public constructor <init>(Luh/a;Ljava/util/concurrent/ThreadPoolExecutor;)V
    .locals 0

    iput-object p1, p0, Landroidx/emoji2/text/m;->t:Luh/a;

    iput-object p2, p0, Landroidx/emoji2/text/m;->u:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-direct {p0}, Luh/a;-><init>()V

    return-void
.end method


# virtual methods
.method public final S(Ljava/lang/Throwable;)V
    .locals 1

    iget-object v0, p0, Landroidx/emoji2/text/m;->u:Ljava/util/concurrent/ThreadPoolExecutor;

    :try_start_0
    iget-object p0, p0, Landroidx/emoji2/text/m;->t:Luh/a;

    invoke-virtual {p0, p1}, Luh/a;->S(Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    throw p0
.end method

.method public final T(Lw8/h0;)V
    .locals 1

    iget-object v0, p0, Landroidx/emoji2/text/m;->u:Ljava/util/concurrent/ThreadPoolExecutor;

    :try_start_0
    iget-object p0, p0, Landroidx/emoji2/text/m;->t:Luh/a;

    invoke-virtual {p0, p1}, Luh/a;->T(Lw8/h0;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    throw p0
.end method
