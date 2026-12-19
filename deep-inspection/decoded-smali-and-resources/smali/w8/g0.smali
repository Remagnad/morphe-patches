.class public final Lw8/g0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lf3/l0;

.field public final synthetic c:Lw8/h0;


# direct methods
.method public synthetic constructor <init>(Lw8/h0;Lf3/l0;I)V
    .locals 0

    iput p3, p0, Lw8/g0;->a:I

    iput-object p1, p0, Lw8/g0;->c:Lw8/h0;

    iput-object p2, p0, Lw8/g0;->b:Lf3/l0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 12

    iget v0, p0, Lw8/g0;->a:I

    const-string v1, "package_name"

    const-string v2, "unique_key"

    const-string v3, "title"

    const-string v4, "db_name"

    const/4 v5, 0x0

    iget-object v6, p0, Lw8/g0;->b:Lf3/l0;

    iget-object p0, p0, Lw8/g0;->c:Lw8/h0;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    iget-object p0, p0, Lw8/h0;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-static {p0, v6}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-static {p0, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {p0, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {p0}, Landroid/database/Cursor;->getCount()I

    move-result v7

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {p0, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v7, v5

    goto :goto_1

    :cond_0
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v7

    :goto_1
    invoke-interface {p0, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v8

    if-eqz v8, :cond_1

    move-object v8, v5

    goto :goto_2

    :cond_1
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v8

    :goto_2
    invoke-interface {p0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v9

    if-eqz v9, :cond_2

    move-object v9, v5

    goto :goto_3

    :cond_2
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v9

    :goto_3
    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v10

    if-eqz v10, :cond_3

    move-object v10, v5

    goto :goto_4

    :cond_3
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v10

    :goto_4
    new-instance v11, Lcom/honeyspace/sdk/database/entity/SpaceData;

    invoke-direct {v11, v7, v8, v9, v10}, Lcom/honeyspace/sdk/database/entity/SpaceData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_4
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v6}, Lf3/l0;->Z()V

    return-object v4

    :catchall_0
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v6}, Lf3/l0;->Z()V

    throw v0

    :goto_5
    iget-object p0, p0, Lw8/h0;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-static {p0, v6}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_1
    invoke-static {p0, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {p0, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {p0, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-static {p0, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {p0, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_5

    move-object v0, v5

    goto :goto_6

    :cond_5
    invoke-interface {p0, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    :goto_6
    invoke-interface {p0, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_6

    move-object v3, v5

    goto :goto_7

    :cond_6
    invoke-interface {p0, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_7
    invoke-interface {p0, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_7

    move-object v2, v5

    goto :goto_8

    :cond_7
    invoke-interface {p0, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    :goto_8
    invoke-interface {p0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_9

    :cond_8
    invoke-interface {p0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    :goto_9
    new-instance v1, Lcom/honeyspace/sdk/database/entity/SpaceData;

    invoke-direct {v1, v0, v3, v2, v5}, Lcom/honeyspace/sdk/database/entity/SpaceData;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-object v5, v1

    :cond_9
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v6}, Lf3/l0;->Z()V

    return-object v5

    :catchall_1
    move-exception v0

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v6}, Lf3/l0;->Z()V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
