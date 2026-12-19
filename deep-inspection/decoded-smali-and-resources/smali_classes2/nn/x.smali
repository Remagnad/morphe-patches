.class public final Lnn/x;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public final e:Lnn/t;

.field public final h:Lrn/h;

.field public final i:Lnn/v;

.field public j:Lqh/a;

.field public final k:Lnn/y;

.field public final l:Z

.field public m:Z


# direct methods
.method public constructor <init>(Lnn/t;Lnn/y;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnn/x;->e:Lnn/t;

    iput-object p2, p0, Lnn/x;->k:Lnn/y;

    iput-boolean p3, p0, Lnn/x;->l:Z

    new-instance p2, Lrn/h;

    invoke-direct {p2, p1}, Lrn/h;-><init>(Lnn/t;)V

    iput-object p2, p0, Lnn/x;->h:Lrn/h;

    new-instance p2, Lnn/v;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p0}, Lnn/v;-><init>(ILjava/lang/Object;)V

    iput-object p2, p0, Lnn/x;->i:Lnn/v;

    iget p0, p1, Lnn/t;->A:I

    int-to-long p0, p0

    sget-object p3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {p2, p0, p1, p3}, Lxn/x;->g(JLjava/util/concurrent/TimeUnit;)Lxn/x;

    return-void
.end method

.method public static e(Lnn/t;Lnn/y;Z)Lnn/x;
    .locals 1

    new-instance v0, Lnn/x;

    invoke-direct {v0, p0, p1, p2}, Lnn/x;-><init>(Lnn/t;Lnn/y;Z)V

    iget-object p0, p0, Lnn/t;->l:Lr6/c;

    iget-object p0, p0, Lr6/c;->h:Ljava/lang/Object;

    check-cast p0, Lqh/a;

    iput-object p0, v0, Lnn/x;->j:Lqh/a;

    return-object v0
.end method


# virtual methods
.method public final a()V
    .locals 2

    iget-object p0, p0, Lnn/x;->h:Lrn/h;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lrn/h;->d:Z

    iget-object p0, p0, Lrn/h;->b:Lqn/e;

    if-eqz p0, :cond_1

    iget-object v1, p0, Lqn/e;->d:Lnn/h;

    monitor-enter v1

    :try_start_0
    iput-boolean v0, p0, Lqn/e;->m:Z

    iget-object v0, p0, Lqn/e;->n:Lrn/d;

    iget-object p0, p0, Lqn/e;->j:Lqn/b;

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lrn/d;->cancel()V

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    iget-object p0, p0, Lqn/b;->d:Ljava/net/Socket;

    invoke-static {p0}, Lon/c;->e(Ljava/net/Socket;)V

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final b(Lnn/e;)V
    .locals 2

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lnn/x;->m:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnn/x;->m:Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    sget-object v0, Lun/h;->a:Lun/h;

    invoke-virtual {v0}, Lun/h;->j()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lnn/x;->h:Lrn/h;

    iput-object v0, v1, Lrn/h;->c:Ljava/lang/Object;

    iget-object v0, p0, Lnn/x;->j:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lnn/x;->e:Lnn/t;

    iget-object v0, v0, Lnn/t;->e:Lnn/l;

    new-instance v1, Lnn/w;

    invoke-direct {v1, p0, p1}, Lnn/w;-><init>(Lnn/x;Lnn/e;)V

    monitor-enter v0

    :try_start_1
    iget-object p0, v0, Lnn/l;->b:Ljava/util/ArrayDeque;

    invoke-virtual {p0, v1}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0}, Lnn/l;->c()V

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_0
    :try_start_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Already Executed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p1
.end method

.method public final c()Lnn/a0;
    .locals 3

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lnn/x;->m:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lnn/x;->m:Z

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    sget-object v0, Lun/h;->a:Lun/h;

    invoke-virtual {v0}, Lun/h;->j()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lnn/x;->h:Lrn/h;

    iput-object v0, v1, Lrn/h;->c:Ljava/lang/Object;

    iget-object v0, p0, Lnn/x;->i:Lnn/v;

    invoke-virtual {v0}, Lxn/d;->i()V

    iget-object v0, p0, Lnn/x;->j:Lqh/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_1
    iget-object v0, p0, Lnn/x;->e:Lnn/t;

    iget-object v0, v0, Lnn/t;->e:Lnn/l;

    monitor-enter v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    iget-object v1, v0, Lnn/l;->d:Ljava/util/ArrayDeque;

    invoke-virtual {v1, p0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    monitor-exit v0

    invoke-virtual {p0}, Lnn/x;->d()Lnn/a0;

    move-result-object v0
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    iget-object v1, p0, Lnn/x;->e:Lnn/t;

    iget-object v1, v1, Lnn/t;->e:Lnn/l;

    iget-object v2, v1, Lnn/l;->d:Ljava/util/ArrayDeque;

    invoke-virtual {v1, v2, p0}, Lnn/l;->a(Ljava/util/ArrayDeque;Ljava/lang/Object;)V

    return-object v0

    :catchall_0
    move-exception v1

    :try_start_4
    monitor-exit v0

    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception v0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_5
    invoke-virtual {p0, v0}, Lnn/x;->g(Ljava/io/IOException;)Ljava/io/IOException;

    move-result-object v0

    iget-object v1, p0, Lnn/x;->j:Lqh/a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :goto_0
    iget-object v1, p0, Lnn/x;->e:Lnn/t;

    iget-object v1, v1, Lnn/t;->e:Lnn/l;

    iget-object v2, v1, Lnn/l;->d:Ljava/util/ArrayDeque;

    invoke-virtual {v1, v2, p0}, Lnn/l;->a(Ljava/util/ArrayDeque;Ljava/lang/Object;)V

    throw v0

    :cond_0
    :try_start_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Already Executed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_2
    move-exception v0

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v0
.end method

.method public final clone()Ljava/lang/Object;
    .locals 2

    iget-boolean v0, p0, Lnn/x;->l:Z

    iget-object v1, p0, Lnn/x;->e:Lnn/t;

    iget-object p0, p0, Lnn/x;->k:Lnn/y;

    invoke-static {v1, p0, v0}, Lnn/x;->e(Lnn/t;Lnn/y;Z)Lnn/x;

    move-result-object p0

    return-object p0
.end method

.method public final d()Lnn/a0;
    .locals 19

    move-object/from16 v12, p0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, v12, Lnn/x;->e:Lnn/t;

    iget-object v0, v0, Lnn/t;->j:Ljava/util/List;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v0, v12, Lnn/x;->h:Lrn/h;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lrn/a;

    iget-object v2, v12, Lnn/x;->e:Lnn/t;

    iget-object v2, v2, Lnn/t;->n:Lqh/a;

    invoke-direct {v0, v2}, Lrn/a;-><init>(Lqh/a;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lpn/a;

    iget-object v2, v12, Lnn/x;->e:Lnn/t;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2}, Lpn/a;-><init>(ILnn/t;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lpn/a;

    iget-object v2, v12, Lnn/x;->e:Lnn/t;

    const/4 v3, 0x1

    invoke-direct {v0, v3, v2}, Lpn/a;-><init>(ILnn/t;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-boolean v0, v12, Lnn/x;->l:Z

    if-nez v0, :cond_0

    iget-object v0, v12, Lnn/x;->e:Lnn/t;

    iget-object v0, v0, Lnn/t;->k:Ljava/util/List;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_0
    new-instance v0, Lrn/c;

    iget-boolean v2, v12, Lnn/x;->l:Z

    invoke-direct {v0, v2}, Lrn/c;-><init>(Z)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v13, Lrn/g;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/4 v11, 0x0

    const/4 v5, 0x0

    iget-object v10, v12, Lnn/x;->k:Lnn/y;

    iget-object v8, v12, Lnn/x;->j:Lqh/a;

    iget-object v0, v12, Lnn/x;->e:Lnn/t;

    iget v9, v0, Lnn/t;->B:I

    iget v7, v0, Lnn/t;->C:I

    iget v6, v0, Lnn/t;->D:I

    move-object v0, v13

    move-object v2, v14

    move-object v3, v15

    move-object v4, v11

    move/from16 v16, v6

    move-object v6, v10

    move/from16 v17, v7

    move-object/from16 v7, p0

    move-object/from16 v18, v10

    move/from16 v10, v17

    move-object v12, v11

    move/from16 v11, v16

    invoke-direct/range {v0 .. v11}, Lrn/g;-><init>(Ljava/util/List;Lqn/e;Lrn/d;Lqn/b;ILnn/y;Lnn/x;Lqh/a;III)V

    move-object/from16 v0, v18

    invoke-virtual {v13, v0, v14, v15, v12}, Lrn/g;->a(Lnn/y;Lqn/e;Lrn/d;Lqn/b;)Lnn/a0;

    move-result-object v0

    move-object/from16 v1, p0

    iget-object v1, v1, Lnn/x;->h:Lrn/h;

    iget-boolean v1, v1, Lrn/h;->d:Z

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    invoke-static {v0}, Lon/c;->d(Ljava/io/Closeable;)V

    new-instance v0, Ljava/io/IOException;

    const-string v1, "Canceled"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final f()Ljava/lang/String;
    .locals 11

    iget-object p0, p0, Lnn/x;->k:Lnn/y;

    iget-object p0, p0, Lnn/y;->a:Lnn/p;

    const-string v0, "/..."

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    new-instance v1, Landroidx/appcompat/widget/v4;

    invoke-direct {v1}, Landroidx/appcompat/widget/v4;-><init>()V

    invoke-virtual {v1, p0, v0}, Landroidx/appcompat/widget/v4;->e(Lnn/p;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    :goto_0
    const-string v2, ""

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v4, 0x0

    const/4 p0, 0x0

    const/4 v8, 0x0

    const/4 v7, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v2 .. v7}, Lnn/p;->b(Ljava/lang/String;Ljava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Landroidx/appcompat/widget/v4;->d:Ljava/lang/Object;

    const-string v5, ""

    const-string v6, " \"\':;<=>@[]^`{}|/\\?#"

    const/4 v9, 0x0

    const/4 v10, 0x1

    move v7, p0

    invoke-static/range {v5 .. v10}, Lnn/p;->b(Ljava/lang/String;Ljava/lang/String;ZZZZ)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v1, Landroidx/appcompat/widget/v4;->e:Ljava/lang/Object;

    invoke-virtual {v1}, Landroidx/appcompat/widget/v4;->a()Lnn/p;

    move-result-object p0

    iget-object p0, p0, Lnn/p;->i:Ljava/lang/String;

    return-object p0
.end method

.method public final g(Ljava/io/IOException;)Ljava/io/IOException;
    .locals 1

    iget-object p0, p0, Lnn/x;->i:Lnn/v;

    invoke-virtual {p0}, Lxn/d;->l()Z

    move-result p0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    new-instance p0, Ljava/io/InterruptedIOException;

    const-string v0, "timeout"

    invoke-direct {p0, v0}, Ljava/io/InterruptedIOException;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    :cond_1
    return-object p0
.end method

.method public final h()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lnn/x;->h:Lrn/h;

    iget-boolean v1, v1, Lrn/h;->d:Z

    if-eqz v1, :cond_0

    const-string v1, "canceled "

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lnn/x;->l:Z

    if-eqz v1, :cond_1

    const-string v1, "web socket"

    goto :goto_1

    :cond_1
    const-string v1, "call"

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lnn/x;->f()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
