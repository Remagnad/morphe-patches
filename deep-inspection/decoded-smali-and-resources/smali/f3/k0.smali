.class public final Lf3/k0;
.super Lf3/i0;
.source "SourceFile"


# instance fields
.field public b:Lf3/k;

.field public final c:Lf3/i0;

.field public final d:Ljava/lang/String;

.field public final e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lf3/k;Lw8/i;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget v0, p2, Lf3/i0;->a:I

    invoke-direct {p0, v0}, Lf3/i0;-><init>(I)V

    iput-object p1, p0, Lf3/k0;->b:Lf3/k;

    iput-object p2, p0, Lf3/k0;->c:Lf3/i0;

    iput-object p3, p0, Lf3/k0;->d:Ljava/lang/String;

    iput-object p4, p0, Lf3/k0;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final c(Ll3/c;)V
    .locals 0

    return-void
.end method

.method public final d(Ll3/c;)V
    .locals 4

    const-string v0, "SELECT count(*) FROM sqlite_master WHERE name != \'android_metadata\'"

    invoke-virtual {p1, v0}, Ll3/c;->N(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lf3/k0;->c:Lf3/i0;

    invoke-virtual {v0, p1}, Lf3/i0;->a(Ll3/c;)V

    if-nez v1, :cond_2

    invoke-virtual {v0, p1}, Lf3/i0;->h(Ll3/c;)Lf3/j0;

    move-result-object v1

    iget-boolean v3, v1, Lf3/j0;->c:Z

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Pre-packaged database has an invalid schema: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v1, Lf3/j0;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    invoke-virtual {p0, p1}, Lf3/k0;->i(Ll3/c;)V

    check-cast v0, Lw8/i;

    iget p0, v0, Lw8/i;->b:I

    iget-object v0, v0, Lw8/i;->c:Lf3/d0;

    packed-switch p0, :pswitch_data_0

    goto/16 :goto_9

    :pswitch_0
    check-cast v0, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_2
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :pswitch_1
    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_3
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :pswitch_2
    check-cast v0, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_4
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :pswitch_3
    check-cast v0, Lcom/honeyspace/data/db/SpaceListDB_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_5
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :pswitch_4
    check-cast v0, Lcom/honeyspace/data/db/SpaceDB_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_6
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :pswitch_5
    check-cast v0, Lcom/honeyspace/data/db/PostPositionDB_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_7
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :pswitch_6
    check-cast v0, Lcom/honeyspace/data/db/IconDB_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_8
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :goto_9
    check-cast v0, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase_Impl;

    iget-object p0, v0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    :goto_a
    if-ge v2, p0, :cond_3

    iget-object v1, v0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1, p1}, Lf3/c0;->a(Ll3/c;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_3
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {v0, p0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final e(Ll3/c;II)V
    .locals 0

    invoke-virtual {p0, p1, p2, p3}, Lf3/k0;->g(Ll3/c;II)V

    return-void
.end method

.method public final f(Ll3/c;)V
    .locals 5

    const-string v0, "SELECT 1 FROM sqlite_master WHERE type = \'table\' AND name=\'room_master_table\'"

    invoke-virtual {p1, v0}, Ll3/c;->N(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    if-eqz v1, :cond_3

    new-instance v0, Lk3/a;

    const-string v1, "SELECT identity_hash FROM room_master_table WHERE id = 42 LIMIT 1"

    invoke-direct {v0, v1}, Lk3/a;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->v(Lk3/h;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    invoke-static {v0, v3}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    iget-object v0, p0, Lf3/k0;->d:Ljava/lang/String;

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    iget-object v4, p0, Lf3/k0;->e:Ljava/lang/String;

    invoke-static {v4, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Room cannot verify the data integrity. Looks like you\'ve changed schema but forgot to update the version number. You can simply fix this by increasing the version number. Expected identity hash: "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", found: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    invoke-static {v0, p0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    :cond_3
    iget-object v0, p0, Lf3/k0;->c:Lf3/i0;

    invoke-virtual {v0, p1}, Lf3/i0;->h(Ll3/c;)Lf3/j0;

    move-result-object v0

    iget-boolean v1, v0, Lf3/j0;->c:Z

    if-eqz v1, :cond_6

    invoke-virtual {p0, p1}, Lf3/k0;->i(Ll3/c;)V

    :cond_4
    :goto_2
    iget-object v0, p0, Lf3/k0;->c:Lf3/i0;

    check-cast v0, Lw8/i;

    iget v1, v0, Lw8/i;->b:I

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_a

    :pswitch_0
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_3
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :pswitch_1
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_4
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :pswitch_2
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_5
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :pswitch_3
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/SpaceListDB_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/SpaceListDB_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/honeyspace/data/db/SpaceListDB_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_6
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/SpaceListDB_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :pswitch_4
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    const-string v1, "PRAGMA foreign_keys = ON"

    invoke-virtual {p1, v1}, Ll3/c;->h(Ljava/lang/String;)V

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/honeyspace/data/db/SpaceDB_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_7
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/SpaceDB_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :pswitch_5
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/PostPositionDB_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/PostPositionDB_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/honeyspace/data/db/PostPositionDB_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_8
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/PostPositionDB_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :pswitch_6
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/IconDB_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/IconDB_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/honeyspace/data/db/IconDB_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_9
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/honeyspace/data/db/IconDB_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :goto_a
    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase_Impl;

    iput-object p1, v1, Lf3/d0;->a:Lk3/b;

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase_Impl;

    invoke-virtual {v1, p1}, Lf3/d0;->m(Lk3/b;)V

    iget-object p1, v0, Lw8/i;->c:Lf3/d0;

    check-cast p1, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase_Impl;

    iget-object p1, p1, Lf3/d0;->g:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    :goto_b
    if-ge v2, p1, :cond_5

    iget-object v1, v0, Lw8/i;->c:Lf3/d0;

    check-cast v1, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase_Impl;

    iget-object v1, v1, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf3/c0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_5
    iput-object v3, p0, Lf3/k0;->b:Lf3/k;

    return-void

    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Pre-packaged database has an invalid schema: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Lf3/j0;->b:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_2
    move-exception p0

    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    move-exception p1

    invoke-static {v0, p0}, Lk9/c;->l(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw p1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final g(Ll3/c;II)V
    .locals 12

    iget-object v0, p0, Lf3/k0;->b:Lf3/k;

    iget-object v1, p0, Lf3/k0;->c:Lf3/i0;

    const/4 v2, 0x0

    if-eqz v0, :cond_e

    iget-object v0, v0, Lf3/k;->d:Lf/u0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v3, 0x1

    if-ne p2, p3, :cond_0

    sget-object v0, Lnm/o;->e:Lnm/o;

    goto/16 :goto_8

    :cond_0
    if-le p3, p2, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    move v6, p2

    :cond_2
    if-eqz v4, :cond_3

    if-ge v6, p3, :cond_4

    goto :goto_1

    :cond_3
    if-le v6, p3, :cond_4

    :goto_1
    move v7, v3

    goto :goto_2

    :cond_4
    move v7, v2

    :goto_2
    if-eqz v7, :cond_b

    iget-object v7, v0, Lf/u0;->h:Ljava/lang/Object;

    check-cast v7, Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/TreeMap;

    if-nez v7, :cond_5

    goto :goto_7

    :cond_5
    if-eqz v4, :cond_6

    invoke-virtual {v7}, Ljava/util/TreeMap;->descendingKeySet()Ljava/util/NavigableSet;

    move-result-object v8

    goto :goto_3

    :cond_6
    invoke-virtual {v7}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object v8

    :goto_3
    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    const-string v10, "targetVersion"

    if-eqz v4, :cond_8

    add-int/lit8 v11, v6, 0x1

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-gt v11, v10, :cond_9

    if-gt v10, p3, :cond_9

    goto :goto_4

    :cond_8
    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v10

    if-gt p3, v10, :cond_9

    if-ge v10, v6, :cond_9

    :goto_4
    move v10, v3

    goto :goto_5

    :cond_9
    move v10, v2

    :goto_5
    if-eqz v10, :cond_7

    invoke-virtual {v7, v9}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move v7, v3

    goto :goto_6

    :cond_a
    move v7, v2

    :goto_6
    if-nez v7, :cond_2

    :goto_7
    const/4 v0, 0x0

    goto :goto_8

    :cond_b
    move-object v0, v5

    :goto_8
    if-eqz v0, :cond_e

    move-object v4, v1

    check-cast v4, Lw8/i;

    iget v4, v4, Lw8/i;->b:I

    packed-switch v4, :pswitch_data_0

    goto :goto_9

    :pswitch_0
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    goto :goto_a

    :pswitch_1
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    goto :goto_a

    :pswitch_2
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    goto :goto_a

    :pswitch_3
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    goto :goto_a

    :pswitch_4
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    goto :goto_a

    :pswitch_5
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    goto :goto_a

    :pswitch_6
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    goto :goto_a

    :goto_9
    invoke-static {p1}, Lzn/a;->m(Ll3/c;)V

    :goto_a
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvi/a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    const-string v4, "ALTER TABLE item RENAME COLUMN custom_color TO options"

    invoke-virtual {p1, v4}, Ll3/c;->h(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_b

    :catch_0
    move-exception v4

    const-string v5, "AppsEdge.DataModule"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    :cond_c
    invoke-virtual {v1, p1}, Lf3/i0;->h(Ll3/c;)Lf3/j0;

    move-result-object v0

    iget-boolean v4, v0, Lf3/j0;->c:Z

    if-eqz v4, :cond_d

    invoke-virtual {p0, p1}, Lf3/k0;->i(Ll3/c;)V

    goto :goto_c

    :cond_d
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Migration didn\'t properly handle: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, v0, Lf3/j0;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_e
    move v3, v2

    :goto_c
    if-nez v3, :cond_11

    iget-object p0, p0, Lf3/k0;->b:Lf3/k;

    if-eqz p0, :cond_10

    invoke-virtual {p0, p2, p3}, Lf3/k;->a(II)Z

    move-result p0

    if-nez p0, :cond_10

    move-object p0, v1

    check-cast p0, Lw8/i;

    iget p2, p0, Lw8/i;->b:I

    const-string p3, "DROP TABLE IF EXISTS `item`"

    const-string v0, "DROP TABLE IF EXISTS `apps`"

    iget-object p0, p0, Lw8/i;->c:Lf3/d0;

    packed-switch p2, :pswitch_data_1

    goto/16 :goto_14

    :pswitch_7
    invoke-virtual {p1, p3}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/data/db/AppsEdgeDatabase_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_d
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :pswitch_8
    const-string p2, "DROP TABLE IF EXISTS `tasklock`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_e
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :pswitch_9
    const-string p2, "DROP TABLE IF EXISTS `suggestion`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `request_time`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/search/datamodel/repository/SuggestionDatabase_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_f
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_f

    :pswitch_a
    const-string p2, "DROP TABLE IF EXISTS `space`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/data/db/SpaceListDB_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_10
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :pswitch_b
    invoke-virtual {p1, p3}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `item_group`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `item_style`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `item_group_style`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `multi_display_position`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/data/db/SpaceDB_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_11
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    :pswitch_c
    const-string p2, "DROP TABLE IF EXISTS `home`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `frontHome`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/data/db/PostPositionDB_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_12
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    :pswitch_d
    const-string p2, "DROP TABLE IF EXISTS `icon`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p2, "DROP TABLE IF EXISTS `denylist`"

    invoke-virtual {p1, p2}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/data/db/IconDB_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_13
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :goto_14
    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    check-cast p0, Lcom/samsung/app/honeyspace/edge/fromrecent/database/MostUsedAppsDatabase_Impl;

    iget-object p2, p0, Lf3/d0;->g:Ljava/util/List;

    if-eqz p2, :cond_f

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    :goto_15
    if-ge v2, p2, :cond_f

    iget-object p3, p0, Lf3/d0;->g:Ljava/util/List;

    invoke-interface {p3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lf3/c0;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_f
    invoke-virtual {v1, p1}, Lf3/i0;->a(Ll3/c;)V

    goto :goto_16

    :cond_10
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "A migration from "

    const-string v0, " to "

    const-string v1, " was required but not found. Please provide the necessary Migration path via RoomDatabase.Builder.addMigration(Migration ...) or allow for destructive migrations via one of the RoomDatabase.Builder.fallbackToDestructiveMigration* methods."

    invoke-static {p1, p2, v0, p3, v1}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_11
    :goto_16
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
    .end packed-switch
.end method

.method public final i(Ll3/c;)V
    .locals 2

    const-string v0, "CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)"

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    iget-object p0, p0, Lf3/k0;->d:Ljava/lang/String;

    const-string v0, "hash"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\')"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void
.end method
