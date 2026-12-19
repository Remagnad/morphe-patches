.class public final Ltn/l;
.super Lon/a;
.source "SourceFile"


# instance fields
.field public final synthetic h:I

.field public final synthetic i:Ljava/util/List;

.field public final synthetic j:Ltn/u;


# direct methods
.method public varargs constructor <init>(Ltn/u;[Ljava/lang/Object;ILjava/util/ArrayList;Z)V
    .locals 0

    iput-object p1, p0, Ltn/l;->j:Ltn/u;

    iput p3, p0, Ltn/l;->h:I

    iput-object p4, p0, Ltn/l;->i:Ljava/util/List;

    const-string p1, "OkHttp %s Push Headers[%s]"

    invoke-direct {p0, p1, p2}, Lon/a;-><init>(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    iget-object v0, p0, Ltn/l;->j:Ltn/u;

    iget-object v0, v0, Ltn/u;->p:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    iget-object v0, p0, Ltn/l;->j:Ltn/u;

    iget-object v0, v0, Ltn/u;->w:Ltn/a0;

    iget v1, p0, Ltn/l;->h:I

    sget-object v2, Ltn/b;->m:Ltn/b;

    invoke-virtual {v0, v1, v2}, Ltn/a0;->c0(ILtn/b;)V

    iget-object v0, p0, Ltn/l;->j:Ltn/u;

    monitor-enter v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v1, p0, Ltn/l;->j:Ltn/u;

    iget-object v1, v1, Ltn/u;->y:Ljava/util/LinkedHashSet;

    iget p0, p0, Ltn/l;->h:I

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
