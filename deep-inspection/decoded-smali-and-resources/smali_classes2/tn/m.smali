.class public final Ltn/m;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:I

.field public final synthetic i:Lxn/f;

.field public final synthetic j:I

.field public final synthetic k:Ltn/u;


# direct methods
.method public varargs constructor <init>(Ltn/u;[Ljava/lang/Object;ILxn/f;IZ)V
    .locals 0

    iput-object p1, p0, Ltn/m;->k:Ltn/u;

    iput p3, p0, Ltn/m;->h:I

    iput-object p4, p0, Ltn/m;->i:Lxn/f;

    iput p5, p0, Ltn/m;->j:I

    const-string p1, "OkHttp %s Push Data[%s]"

    invoke-direct {p0, p1, p2}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Ltn/m;->k:Ltn/u;

    iget-object v0, v0, Ltn/u;->p:Lqh/a;

    iget-object v1, p0, Ltn/m;->i:Lxn/f;

    iget v2, p0, Ltn/m;->j:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Lxn/f;->J(J)V

    iget-object v0, p0, Ltn/m;->k:Ltn/u;

    iget-object v0, v0, Ltn/u;->w:Ltn/a0;

    iget v1, p0, Ltn/m;->h:I

    sget-object v2, Ltn/b;->m:Ltn/b;

    invoke-virtual {v0, v1, v2}, Ltn/a0;->c0(ILtn/b;)V

    iget-object v0, p0, Ltn/m;->k:Ltn/u;

    monitor-enter v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Ltn/m;->k:Ltn/u;

    iget-object v1, v1, Ltn/u;->y:Ljava/util/LinkedHashSet;

    iget p0, p0, Ltn/m;->h:I

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    :goto_0
    return-void
.end method
