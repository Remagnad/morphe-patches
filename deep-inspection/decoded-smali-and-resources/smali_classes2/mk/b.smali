.class public final Lmk/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lmk/a;


# instance fields
.field public final a:Lf3/d0;

.field public final b:Lw8/e;

.field public final c:Lfe/e;


# direct methods
.method public constructor <init>(Lf3/d0;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmk/b;->a:Lf3/d0;

    new-instance v0, Lw8/e;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p1, v1}, Lw8/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v0, p0, Lmk/b;->b:Lw8/e;

    new-instance v0, Lfe/e;

    const/4 v1, 0x2

    invoke-direct {v0, p0, p1, v1}, Lfe/e;-><init>(Ljava/lang/Object;Lf3/d0;I)V

    iput-object v0, p0, Lmk/b;->c:Lfe/e;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .locals 14

    const/4 v0, 0x0

    const-string v1, "SELECT * FROM apps ORDER BY count DESC, lastUpdate DESC"

    invoke-static {v0, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    iget-object p0, p0, Lmk/b;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->b()V

    invoke-static {p0, v0}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    const-string v1, "packageName"

    invoke-static {p0, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    const-string v2, "userId"

    invoke-static {p0, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    const-string v3, "count"

    invoke-static {p0, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "lastUpdate"

    invoke-static {p0, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "id"

    invoke-static {p0, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v7, 0x0

    :goto_1
    move-object v13, v7

    goto :goto_2

    :cond_0
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :goto_2
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v9

    invoke-interface {p0, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    invoke-interface {p0, v4}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v11

    new-instance v7, Lmk/c;

    move-object v8, v7

    invoke-direct/range {v8 .. v13}, Lmk/c;-><init>(IIJLjava/lang/String;)V

    invoke-interface {p0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v8

    iput-wide v8, v7, Lmk/c;->e:J

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v0}, Lf3/l0;->Z()V

    return-object v6

    :catchall_0
    move-exception v1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v0}, Lf3/l0;->Z()V

    throw v1
.end method

.method public final b(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lmk/b;->a:Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_0
    invoke-static {p0, p2, p1}, Lzn/a;->E(Lmk/a;Ljava/lang/String;I)V

    invoke-virtual {v0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Lf3/d0;->l()V

    throw p0
.end method
