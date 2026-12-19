.class public final Ltn/q;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final h:Z

.field public final i:I

.field public final j:I

.field public final synthetic k:Ltn/u;


# direct methods
.method public constructor <init>(Ltn/u;ZII)V
    .locals 2

    iput-object p1, p0, Ltn/q;->k:Ltn/u;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    iget-object p1, p1, Ltn/u;->j:Ljava/lang/String;

    aput-object p1, v0, v1

    const/4 p1, 0x1

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p1

    const/4 p1, 0x2

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, p1

    const-string p1, "OkHttp %s ping %08x%08x"

    invoke-direct {p0, p1, v0}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    iput-boolean p2, p0, Ltn/q;->h:Z

    iput p3, p0, Ltn/q;->i:I

    iput p4, p0, Ltn/q;->j:I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 5

    iget-object v0, p0, Ltn/q;->k:Ltn/u;

    iget-boolean v1, p0, Ltn/q;->h:Z

    iget v2, p0, Ltn/q;->i:I

    iget p0, p0, Ltn/q;->j:I

    if-nez v1, :cond_0

    monitor-enter v0

    :try_start_0
    iget-boolean v3, v0, Ltn/u;->q:Z

    const/4 v4, 0x1

    iput-boolean v4, v0, Ltn/u;->q:Z

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Ltn/u;->U()V

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_1
    :try_start_2
    iget-object v3, v0, Ltn/u;->w:Ltn/a0;

    invoke-virtual {v3, v2, p0, v1}, Ltn/a0;->b0(IIZ)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catch_0
    invoke-virtual {v0}, Ltn/u;->U()V

    :goto_0
    return-void
.end method
