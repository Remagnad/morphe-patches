.class public final Lmm/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lmm/d;
.implements Ljava/io/Serializable;


# instance fields
.field public e:Lum/a;

.field public volatile h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lum/a;)V
    .locals 1

    const-string v0, "initializer"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmm/j;->e:Lum/a;

    sget-object p1, Lqh/a;->k:Lqh/a;

    iput-object p1, p0, Lmm/j;->h:Ljava/lang/Object;

    iput-object p0, p0, Lmm/j;->i:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final getValue()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Lmm/j;->h:Ljava/lang/Object;

    sget-object v1, Lqh/a;->k:Lqh/a;

    if-eq v0, v1, :cond_0

    return-object v0

    :cond_0
    iget-object v0, p0, Lmm/j;->i:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v2, p0, Lmm/j;->h:Ljava/lang/Object;

    if-eq v2, v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lmm/j;->e:Lum/a;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lmm/j;->h:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, p0, Lmm/j;->e:Lum/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object v2

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lmm/j;->h:Ljava/lang/Object;

    sget-object v1, Lqh/a;->k:Lqh/a;

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    const-string p0, "Lazy value not initialized yet."

    :goto_1
    return-object p0
.end method
