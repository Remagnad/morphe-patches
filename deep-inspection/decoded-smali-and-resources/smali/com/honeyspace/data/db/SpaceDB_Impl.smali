.class public final Lcom/honeyspace/data/db/SpaceDB_Impl;
.super Lcom/honeyspace/data/db/SpaceDB;
.source "SourceFile"


# instance fields
.field public volatile m:Lw8/c0;

.field public volatile n:Lw8/d;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/data/db/SpaceDB;-><init>()V

    return-void
.end method


# virtual methods
.method public final e()Lf3/u;
    .locals 8

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    new-instance v1, Lf3/u;

    const-string v3, "item_group"

    const-string v4, "item_style"

    const-string v5, "item"

    const-string v6, "item_group_style"

    const-string v7, "multi_display_position"

    filled-new-array {v5, v3, v4, v6, v7}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p0, v0, v2, v3}, Lf3/u;-><init>(Lf3/d0;Ljava/util/HashMap;Ljava/util/HashMap;[Ljava/lang/String;)V

    return-object v1
.end method

.method public final f(Lf3/k;)Lk3/f;
    .locals 3

    new-instance v0, Lf3/k0;

    new-instance v1, Lw8/i;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2, v2}, Lw8/i;-><init>(Lf3/d0;II)V

    const-string p0, "56a2d28aafec158d2701338f7d7b5934"

    const-string v2, "bc910dcb61f736809769b200f103bac8"

    invoke-direct {v0, p1, v1, p0, v2}, Lf3/k0;-><init>(Lf3/k;Lw8/i;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p1, Lf3/k;->a:Landroid/content/Context;

    invoke-static {p0}, Lk3/d;->a(Landroid/content/Context;)Lk3/c;

    move-result-object p0

    iget-object v1, p1, Lf3/k;->b:Ljava/lang/String;

    iput-object v1, p0, Lk3/c;->b:Ljava/lang/String;

    iput-object v0, p0, Lk3/c;->c:Lf3/i0;

    invoke-virtual {p0}, Lk3/c;->a()Lk3/d;

    move-result-object p0

    iget-object p1, p1, Lf3/k;->c:Lk3/e;

    check-cast p1, Lqh/a;

    invoke-virtual {p1, p0}, Lqh/a;->r(Lk3/d;)Lk3/f;

    move-result-object p0

    return-object p0
.end method

.method public final g(Ljava/util/LinkedHashMap;)Ljava/util/List;
    .locals 0

    const/4 p0, 0x0

    new-array p0, p0, [Lvi/a;

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final i()Ljava/util/Set;
    .locals 0

    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    return-object p0
.end method

.method public final j()Ljava/util/Map;
    .locals 2

    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const-class v1, Lw8/c0;

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    const-class v1, Lw8/d;

    invoke-virtual {p0, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public final r()Lw8/d;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->n:Lw8/d;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->n:Lw8/d;

    return-object p0

    :cond_0
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->n:Lw8/d;

    if-nez v0, :cond_1

    new-instance v0, Lw8/d;

    invoke-direct {v0, p0}, Lw8/d;-><init>(Lf3/d0;)V

    iput-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->n:Lw8/d;

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->n:Lw8/d;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final s()Lw8/c0;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->m:Lw8/c0;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->m:Lw8/c0;

    return-object p0

    :cond_0
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->m:Lw8/c0;

    if-nez v0, :cond_1

    new-instance v0, Lw8/c0;

    invoke-direct {v0, p0}, Lw8/c0;-><init>(Lf3/d0;)V

    iput-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->m:Lw8/c0;

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/data/db/SpaceDB_Impl;->m:Lw8/c0;

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
