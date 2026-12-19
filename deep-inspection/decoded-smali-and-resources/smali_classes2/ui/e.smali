.class public final Lui/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lf3/l0;

.field public final synthetic c:Lui/h;


# direct methods
.method public synthetic constructor <init>(Lui/h;Lf3/l0;I)V
    .locals 0

    iput p3, p0, Lui/e;->a:I

    iput-object p1, p0, Lui/e;->c:Lui/h;

    iput-object p2, p0, Lui/e;->b:Lf3/l0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .locals 26

    move-object/from16 v0, p0

    iget v1, v0, Lui/e;->a:I

    const-string v2, "intent"

    const-string v3, "options"

    const-string v4, "color_index"

    const-string v5, "label"

    const-string v6, "user_id"

    const-string v7, "component_name"

    const-string v8, "position"

    const-string v9, "type"

    const-string v10, "container_id"

    const-string v11, "id"

    const/4 v12, 0x0

    iget-object v13, v0, Lui/e;->b:Lf3/l0;

    iget-object v0, v0, Lui/e;->c:Lui/h;

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_18

    :pswitch_1
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_0
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v13

    invoke-direct {v11, v13}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-eqz v13, :cond_3

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_0

    move-object/from16 v19, v12

    goto :goto_1

    :cond_0
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v19, v13

    :goto_1
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_1

    move-object/from16 v21, v12

    goto :goto_2

    :cond_1
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v21, v13

    :goto_2
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_2

    move-object/from16 v24, v12

    goto :goto_3

    :cond_2
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v24, v13

    :goto_3
    new-instance v13, Lui/i;

    move-object v14, v13

    invoke-direct/range {v14 .. v24}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v11

    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0

    :pswitch_2
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_1
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(I)V

    :goto_4
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_4

    move-object/from16 v20, v12

    goto :goto_5

    :cond_4
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v20, v14

    :goto_5
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_5

    move-object/from16 v22, v12

    goto :goto_6

    :cond_5
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v22, v14

    :goto_6
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_6

    move-object/from16 v25, v12

    goto :goto_7

    :cond_6
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v25, v14

    :goto_7
    new-instance v14, Lui/i;

    move-object v15, v14

    invoke-direct/range {v15 .. v25}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :cond_7
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v11

    :catchall_1
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    :pswitch_3
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_2
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(I)V

    :goto_8
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_b

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_8

    move-object/from16 v20, v12

    goto :goto_9

    :cond_8
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v20, v14

    :goto_9
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_9

    move-object/from16 v22, v12

    goto :goto_a

    :cond_9
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v22, v14

    :goto_a
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_a

    move-object/from16 v25, v12

    goto :goto_b

    :cond_a
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v25, v14

    :goto_b
    new-instance v14, Lui/i;

    move-object v15, v14

    invoke-direct/range {v15 .. v25}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_8

    :cond_b
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v11

    :catchall_2
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    :pswitch_4
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_3
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(I)V

    :goto_c
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_c

    move-object/from16 v20, v12

    goto :goto_d

    :cond_c
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v20, v14

    :goto_d
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_d

    move-object/from16 v22, v12

    goto :goto_e

    :cond_d
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v22, v14

    :goto_e
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_e

    move-object/from16 v25, v12

    goto :goto_f

    :cond_e
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v25, v14

    :goto_f
    new-instance v14, Lui/i;

    move-object v15, v14

    invoke-direct/range {v15 .. v25}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_c

    :cond_f
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v11

    :catchall_3
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    :pswitch_5
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_4
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(I)V

    :goto_10
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_13

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_10

    move-object/from16 v20, v12

    goto :goto_11

    :cond_10
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v20, v14

    :goto_11
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_11

    move-object/from16 v22, v12

    goto :goto_12

    :cond_11
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v22, v14

    :goto_12
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_12

    move-object/from16 v25, v12

    goto :goto_13

    :cond_12
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v25, v14

    :goto_13
    new-instance v14, Lui/i;

    move-object v15, v14

    invoke-direct/range {v15 .. v25}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_10

    :cond_13
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v11

    :catchall_4
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    :pswitch_6
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_5
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v13

    invoke-direct {v11, v13}, Ljava/util/ArrayList;-><init>(I)V

    :goto_14
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-eqz v13, :cond_17

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_14

    move-object/from16 v19, v12

    goto :goto_15

    :cond_14
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v19, v13

    :goto_15
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_15

    move-object/from16 v21, v12

    goto :goto_16

    :cond_15
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v21, v13

    :goto_16
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v13

    if-eqz v13, :cond_16

    move-object/from16 v24, v12

    goto :goto_17

    :cond_16
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v24, v13

    :goto_17
    new-instance v13, Lui/i;

    move-object v14, v13

    invoke-direct/range {v14 .. v24}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_14

    :cond_17
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v11

    :catchall_5
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0

    :goto_18
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_6
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v14

    invoke-direct {v11, v14}, Ljava/util/ArrayList;-><init>(I)V

    :goto_19
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v14

    if-eqz v14, :cond_1b

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_18

    move-object/from16 v20, v12

    goto :goto_1a

    :cond_18
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v20, v14

    :goto_1a
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_19

    move-object/from16 v22, v12

    goto :goto_1b

    :cond_19
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v22, v14

    :goto_1b
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v14

    if-eqz v14, :cond_1a

    move-object/from16 v25, v12

    goto :goto_1c

    :cond_1a
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v25, v14

    :goto_1c
    new-instance v14, Lui/i;

    move-object v15, v14

    invoke-direct/range {v15 .. v25}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V

    invoke-virtual {v11, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_19

    :cond_1b
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v11

    :catchall_6
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public final b()Lui/i;
    .locals 25

    move-object/from16 v0, p0

    iget v1, v0, Lui/e;->a:I

    const-string v2, "intent"

    const-string v3, "options"

    const-string v4, "color_index"

    const-string v5, "label"

    const-string v6, "user_id"

    const-string v7, "component_name"

    const-string v8, "position"

    const-string v9, "type"

    const-string v10, "container_id"

    const-string v11, "id"

    const/4 v12, 0x0

    iget-object v13, v0, Lui/e;->b:Lf3/l0;

    iget-object v0, v0, Lui/e;->c:Lui/h;

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_10

    :sswitch_0
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_0
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v11

    if-eqz v11, :cond_3

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_0

    move-object/from16 v19, v12

    goto :goto_0

    :cond_0
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    :goto_0
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_1

    move-object/from16 v21, v12

    goto :goto_1

    :cond_1
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    :goto_1
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_2

    :goto_2
    move-object/from16 v24, v12

    goto :goto_3

    :cond_2
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_2

    :goto_3
    new-instance v12, Lui/i;

    move-object v14, v12

    invoke-direct/range {v14 .. v24}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v12

    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    :sswitch_1
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_1
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_4

    move-object/from16 v19, v12

    goto :goto_4

    :cond_4
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    :goto_4
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_5

    move-object/from16 v21, v12

    goto :goto_5

    :cond_5
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    :goto_5
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_6

    :goto_6
    move-object/from16 v24, v12

    goto :goto_7

    :cond_6
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_6

    :goto_7
    new-instance v12, Lui/i;

    move-object v14, v12

    invoke-direct/range {v14 .. v24}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_7
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v12

    :catchall_1
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    :sswitch_2
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_2
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_8

    move-object/from16 v19, v12

    goto :goto_8

    :cond_8
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    :goto_8
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_9

    move-object/from16 v21, v12

    goto :goto_9

    :cond_9
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    :goto_9
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_a

    :goto_a
    move-object/from16 v24, v12

    goto :goto_b

    :cond_a
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_a

    :goto_b
    new-instance v12, Lui/i;

    move-object v14, v12

    invoke-direct/range {v14 .. v24}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_b
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v12

    :catchall_2
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    :sswitch_3
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_3
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_c

    move-object/from16 v18, v12

    goto :goto_c

    :cond_c
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v18, v0

    :goto_c
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_d

    move-object/from16 v20, v12

    goto :goto_d

    :cond_d
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v20, v0

    :goto_d
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_e

    :goto_e
    move-object/from16 v23, v12

    goto :goto_f

    :cond_e
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_e

    :goto_f
    new-instance v12, Lui/i;

    move-object v13, v12

    invoke-direct/range {v13 .. v23}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :cond_f
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-object v12

    :catchall_3
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0

    :goto_10
    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    invoke-static {v0, v13}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v1

    :try_start_4
    invoke-static {v1, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    invoke-static {v1, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v1, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    invoke-static {v1, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    invoke-static {v1, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    invoke-static {v1, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v1, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    invoke-static {v1, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    invoke-static {v1, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    invoke-static {v1, v2}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v11

    if-eqz v11, :cond_13

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v1, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v16

    invoke-interface {v1, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    invoke-interface {v1, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v1, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_10

    move-object/from16 v19, v12

    goto :goto_11

    :cond_10
    invoke-interface {v1, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v19, v0

    :goto_11
    invoke-interface {v1, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v1, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_11

    move-object/from16 v21, v12

    goto :goto_12

    :cond_11
    invoke-interface {v1, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v21, v0

    :goto_12
    invoke-interface {v1, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v1, v2}, Landroid/database/Cursor;->isNull(I)Z

    move-result v0

    if-eqz v0, :cond_12

    :goto_13
    move-object/from16 v24, v12

    goto :goto_14

    :cond_12
    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    goto :goto_13

    :goto_14
    new-instance v12, Lui/i;

    move-object v14, v12

    invoke-direct/range {v14 .. v24}, Lui/i;-><init>(IIIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    :cond_13
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    return-object v12

    :catchall_4
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lf3/l0;->Z()V

    throw v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_3
        0x8 -> :sswitch_2
        0xa -> :sswitch_1
        0xb -> :sswitch_0
    .end sparse-switch
.end method

.method public final call()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lui/e;->a:I

    packed-switch v0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    invoke-virtual {p0}, Lui/e;->b()Lui/i;

    move-result-object p0

    return-object p0

    :pswitch_1
    invoke-virtual {p0}, Lui/e;->b()Lui/i;

    move-result-object p0

    return-object p0

    :pswitch_2
    invoke-virtual {p0}, Lui/e;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_3
    invoke-virtual {p0}, Lui/e;->b()Lui/i;

    move-result-object p0

    return-object p0

    :pswitch_4
    iget-object v0, p0, Lui/e;->c:Lui/h;

    iget-object v0, v0, Lui/h;->a:Lf3/d0;

    iget-object p0, p0, Lui/e;->b:Lf3/l0;

    invoke-static {v0, p0}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v0

    :try_start_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/database/Cursor;->isNull(I)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    :goto_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {p0}, Lf3/l0;->Z()V

    return-object v1

    :catchall_0
    move-exception v1

    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {p0}, Lf3/l0;->Z()V

    throw v1

    :pswitch_5
    invoke-virtual {p0}, Lui/e;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_6
    invoke-virtual {p0}, Lui/e;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_7
    invoke-virtual {p0}, Lui/e;->b()Lui/i;

    move-result-object p0

    return-object p0

    :pswitch_8
    invoke-virtual {p0}, Lui/e;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_9
    invoke-virtual {p0}, Lui/e;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_a
    invoke-virtual {p0}, Lui/e;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :pswitch_b
    invoke-virtual {p0}, Lui/e;->a()Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :goto_2
    invoke-virtual {p0}, Lui/e;->b()Lui/i;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final finalize()V
    .locals 2

    iget v0, p0, Lui/e;->a:I

    iget-object v1, p0, Lui/e;->b:Lf3/l0;

    sparse-switch v0, :sswitch_data_0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :sswitch_0
    invoke-virtual {v1}, Lf3/l0;->Z()V

    return-void

    :sswitch_1
    invoke-virtual {v1}, Lf3/l0;->Z()V

    return-void

    :sswitch_2
    invoke-virtual {v1}, Lf3/l0;->Z()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x4 -> :sswitch_1
        0x6 -> :sswitch_0
    .end sparse-switch
.end method
