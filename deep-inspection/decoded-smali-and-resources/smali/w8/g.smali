.class public final Lw8/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lw8/g;->a:I

    iput-object p2, p0, Lw8/g;->c:Ljava/lang/Object;

    iput-object p3, p0, Lw8/g;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/AbstractList;
    .locals 6

    iget v0, p0, Lw8/g;->a:I

    iget-object v1, p0, Lw8/g;->b:Ljava/lang/Object;

    iget-object p0, p0, Lw8/g;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_3

    :pswitch_0
    check-cast p0, Lfe/g;

    iget-object p0, p0, Lfe/g;->h:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    check-cast v1, Lf3/l0;

    invoke-static {p0, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    const-string v0, "lock_id"

    invoke-static {p0, v0}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    const-string v1, "affinity_name"

    invoke-static {p0, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p0, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    move-object v3, v4

    goto :goto_1

    :cond_0
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_2

    :cond_1
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v4

    :goto_2
    new-instance v5, Lee/c;

    invoke-direct {v5, v3, v4}, Lee/c;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    return-object v2

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    throw v0

    :goto_3
    move-object v0, p0

    check-cast v0, Lui/h;

    iget-object v2, v0, Lui/h;->a:Lf3/d0;

    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->c()V

    :try_start_1
    move-object v2, p0

    check-cast v2, Lui/h;

    iget-object v2, v2, Lui/h;->b:Lw8/e;

    check-cast v1, Ljava/util/List;

    invoke-virtual {v2, v1}, Lf3/m;->l(Ljava/util/List;)Lom/b;

    move-result-object v1

    check-cast p0, Lui/h;

    iget-object p0, p0, Lui/h;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v0}, Lf3/d0;->l()V

    return-object v1

    :catchall_1
    move-exception p0

    invoke-virtual {v0}, Lf3/d0;->l()V

    throw p0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final b()Lmm/n;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lw8/g;->a:I

    iget-object v2, p0, Lw8/g;->b:Ljava/lang/Object;

    iget-object p0, p0, Lw8/g;->c:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    move-object v1, p0

    check-cast v1, Lw8/h;

    iget-object v3, v1, Lw8/h;->h:Ljava/lang/Object;

    check-cast v3, Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->c()V

    :try_start_0
    move-object v3, p0

    check-cast v3, Lw8/h;

    iget-object v3, v3, Lw8/h;->i:Ljava/lang/Object;

    check-cast v3, Lf3/m;

    check-cast v2, Lcom/honeyspace/sdk/database/entity/DenyIconData;

    invoke-virtual {v3, v2}, Lf3/m;->k(Ljava/lang/Object;)V

    check-cast p0, Lw8/h;

    iget-object p0, p0, Lw8/h;->h:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, v1, Lw8/h;->h:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    return-object v0

    :catchall_0
    move-exception p0

    iget-object v0, v1, Lw8/h;->h:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->l()V

    throw p0

    :goto_0
    move-object v1, p0

    check-cast v1, Lw8/o;

    iget-object v3, v1, Lw8/o;->a:Lf3/d0;

    iget-object v1, v1, Lw8/o;->a:Lf3/d0;

    invoke-virtual {v3}, Lf3/d0;->c()V

    :try_start_1
    move-object v3, p0

    check-cast v3, Lw8/o;

    iget-object v3, v3, Lw8/o;->b:Lw8/e;

    check-cast v2, Lcom/honeyspace/sdk/database/entity/IconData;

    invoke-virtual {v3, v2}, Lf3/m;->k(Ljava/lang/Object;)V

    check-cast p0, Lw8/o;

    iget-object p0, p0, Lw8/o;->a:Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    invoke-virtual {v1}, Lf3/d0;->l()V

    return-object v0

    :catchall_1
    move-exception p0

    invoke-virtual {v1}, Lf3/d0;->l()V

    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic call()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lw8/g;->a:I

    sget-object v1, Lmm/n;->a:Lmm/n;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lw8/g;->a()Ljava/util/AbstractList;

    move-result-object p0

    return-object p0

    :pswitch_1
    invoke-virtual {p0}, Lw8/g;->b()Lmm/n;

    return-object v1

    :pswitch_2
    invoke-virtual {p0}, Lw8/g;->b()Lmm/n;

    return-object v1

    :goto_0
    invoke-virtual {p0}, Lw8/g;->a()Ljava/util/AbstractList;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final finalize()V
    .locals 1

    iget v0, p0, Lw8/g;->a:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :pswitch_0
    iget-object p0, p0, Lw8/g;->b:Ljava/lang/Object;

    check-cast p0, Lf3/l0;

    invoke-virtual {p0}, Lf3/l0;->Z()V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
