.class public final Lw8/d;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;

.field public final j:Ljava/lang/Object;

.field public final k:Ljava/lang/Object;

.field public final l:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 16
    iput-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    .line 17
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 18
    iput-object v0, p0, Lw8/d;->b:Ljava/lang/Object;

    .line 19
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 20
    iput-object v0, p0, Lw8/d;->c:Ljava/lang/Object;

    .line 21
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 22
    iput-object v0, p0, Lw8/d;->d:Ljava/lang/Object;

    .line 23
    new-instance v0, Lw6/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->e:Ljava/lang/Object;

    .line 24
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->f:Ljava/lang/Object;

    .line 25
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->g:Ljava/lang/Object;

    .line 26
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->h:Ljava/lang/Object;

    .line 27
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->i:Ljava/lang/Object;

    .line 28
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->j:Ljava/lang/Object;

    .line 29
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->k:Ljava/lang/Object;

    .line 30
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lf3/d0;)V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Lw8/y;

    invoke-direct {v0}, Lw8/y;-><init>()V

    iput-object v0, p0, Lw8/d;->e:Ljava/lang/Object;

    .line 3
    new-instance v0, Loc/a;

    invoke-direct {v0}, Loc/a;-><init>()V

    iput-object v0, p0, Lw8/d;->f:Ljava/lang/Object;

    .line 4
    iput-object p1, p0, Lw8/d;->a:Ljava/lang/Object;

    .line 5
    new-instance v0, Lw8/a;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p1, v1}, Lw8/a;-><init>(Lw8/d;Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->b:Ljava/lang/Object;

    .line 6
    new-instance v0, Lw8/a;

    const/4 v2, 0x1

    invoke-direct {v0, p0, p1, v2}, Lw8/a;-><init>(Lw8/d;Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->c:Ljava/lang/Object;

    .line 7
    new-instance v0, Lw8/a;

    const/4 v3, 0x2

    invoke-direct {v0, p0, p1, v3}, Lw8/a;-><init>(Lw8/d;Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->d:Ljava/lang/Object;

    .line 8
    new-instance v0, Lw8/b;

    invoke-direct {v0, p0, p1, v1}, Lw8/b;-><init>(Lw8/d;Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->g:Ljava/lang/Object;

    .line 9
    new-instance v0, Lw8/b;

    invoke-direct {v0, p0, p1, v2}, Lw8/b;-><init>(Lw8/d;Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->h:Ljava/lang/Object;

    .line 10
    new-instance v0, Lw8/c;

    invoke-direct {v0, p1, v1}, Lw8/c;-><init>(Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->i:Ljava/lang/Object;

    .line 11
    new-instance v0, Lw8/c;

    invoke-direct {v0, p1, v2}, Lw8/c;-><init>(Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->j:Ljava/lang/Object;

    .line 12
    new-instance v0, Lw8/c;

    invoke-direct {v0, p1, v3}, Lw8/c;-><init>(Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->k:Ljava/lang/Object;

    .line 13
    new-instance v0, Lw8/c;

    const/4 v1, 0x3

    invoke-direct {v0, p1, v1}, Lw8/c;-><init>(Lf3/d0;I)V

    iput-object v0, p0, Lw8/d;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lw6/k;)V
    .locals 2

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 33
    iput-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    .line 34
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 35
    iput-object v0, p0, Lw8/d;->b:Ljava/lang/Object;

    .line 36
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 37
    iput-object v0, p0, Lw8/d;->c:Ljava/lang/Object;

    .line 38
    new-instance v0, Lw6/j;

    invoke-direct {v0}, Lw6/j;-><init>()V

    .line 39
    iput-object v0, p0, Lw8/d;->d:Ljava/lang/Object;

    .line 40
    new-instance v0, Lw6/a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->e:Ljava/lang/Object;

    .line 41
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->f:Ljava/lang/Object;

    .line 42
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->g:Ljava/lang/Object;

    .line 43
    new-instance v0, Lw6/a;

    invoke-direct {v0, v1}, Lw6/a;-><init>(F)V

    iput-object v0, p0, Lw8/d;->h:Ljava/lang/Object;

    .line 44
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->i:Ljava/lang/Object;

    .line 45
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->j:Ljava/lang/Object;

    .line 46
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->k:Ljava/lang/Object;

    .line 47
    invoke-static {}, Lk9/a;->t()Lw6/e;

    move-result-object v0

    iput-object v0, p0, Lw8/d;->l:Ljava/lang/Object;

    .line 48
    iget-object v0, p1, Lw6/k;->a:Lg/b;

    iput-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    .line 49
    iget-object v0, p1, Lw6/k;->b:Lg/b;

    iput-object v0, p0, Lw8/d;->b:Ljava/lang/Object;

    .line 50
    iget-object v0, p1, Lw6/k;->c:Lg/b;

    iput-object v0, p0, Lw8/d;->c:Ljava/lang/Object;

    .line 51
    iget-object v0, p1, Lw6/k;->d:Lg/b;

    iput-object v0, p0, Lw8/d;->d:Ljava/lang/Object;

    .line 52
    iget-object v0, p1, Lw6/k;->e:Lw6/c;

    iput-object v0, p0, Lw8/d;->e:Ljava/lang/Object;

    .line 53
    iget-object v0, p1, Lw6/k;->f:Lw6/c;

    iput-object v0, p0, Lw8/d;->f:Ljava/lang/Object;

    .line 54
    iget-object v0, p1, Lw6/k;->g:Lw6/c;

    iput-object v0, p0, Lw8/d;->g:Ljava/lang/Object;

    .line 55
    iget-object v0, p1, Lw6/k;->h:Lw6/c;

    iput-object v0, p0, Lw8/d;->h:Ljava/lang/Object;

    .line 56
    iget-object v0, p1, Lw6/k;->i:Lw6/e;

    iput-object v0, p0, Lw8/d;->i:Ljava/lang/Object;

    .line 57
    iget-object v0, p1, Lw6/k;->j:Lw6/e;

    iput-object v0, p0, Lw8/d;->j:Ljava/lang/Object;

    .line 58
    iget-object v0, p1, Lw6/k;->k:Lw6/e;

    iput-object v0, p0, Lw8/d;->k:Ljava/lang/Object;

    .line 59
    iget-object p1, p1, Lw6/k;->l:Lw6/e;

    iput-object p1, p0, Lw8/d;->l:Ljava/lang/Object;

    return-void
.end method

.method public static b(Lg/b;)V
    .locals 1

    instance-of v0, p0, Lw6/j;

    if-eqz v0, :cond_0

    check-cast p0, Lw6/j;

    return-void

    :cond_0
    instance-of v0, p0, Lw6/d;

    if-eqz v0, :cond_1

    check-cast p0, Lw6/d;

    :cond_1
    return-void
.end method


# virtual methods
.method public final a()Lw6/k;
    .locals 1

    new-instance v0, Lw6/k;

    invoke-direct {v0, p0}, Lw6/k;-><init>(Lw8/d;)V

    return-object v0
.end method

.method public final c()Ljava/util/ArrayList;
    .locals 37

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const-string v2, "SELECT * FROM item_group"

    invoke-static {v1, v2}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "container_id"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "item_group_position"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "grid_x"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "grid_y"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "rank"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "display_type"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "background"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "arrangement"

    invoke-static {v2, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "alpha"

    invoke-static {v2, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "scale"

    invoke-static {v2, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "angle"

    invoke-static {v2, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v1

    :try_start_1
    const-string v1, "reference_package_name"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v17, v1

    const-string v1, "extend_style"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v18, v1

    new-instance v1, Ljava/util/ArrayList;

    move/from16 v19, v15

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v15

    invoke-direct {v1, v15}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v2, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    const/16 v20, 0x0

    if-eqz v15, :cond_0

    move-object/from16 v22, v20

    goto :goto_1

    :cond_0
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v22, v15

    :goto_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    if-eqz v15, :cond_1

    move/from16 v36, v3

    move-object/from16 v15, v20

    goto :goto_2

    :cond_1
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v36, v3

    :goto_2
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v24

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v27

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iget-object v15, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v15, Lw8/y;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->f(I)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v28

    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object/from16 v3, v20

    goto :goto_3

    :cond_2
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    :goto_3
    iget-object v15, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v15, Loc/a;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v29

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v30

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getFloat(I)F

    move-result v31

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getFloat(I)F

    move-result v32

    move/from16 v3, v19

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v33

    move/from16 v15, v17

    invoke-interface {v2, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_3

    move/from16 v0, v18

    move-object/from16 v34, v20

    goto :goto_4

    :cond_3
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    move-object/from16 v34, v17

    move/from16 v0, v18

    :goto_4
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v35

    move/from16 v18, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object/from16 v20, v0

    invoke-direct/range {v20 .. v35}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v0, p0

    move/from16 v19, v3

    move/from16 v17, v15

    move/from16 v3, v36

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v1

    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    :goto_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final d()Ljava/util/ArrayList;
    .locals 61

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const-string v2, "SELECT * FROM item"

    invoke-static {v1, v2}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "title"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "intent"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "component"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "app_widget_id"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "icon"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "icon_package"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "icon_resource"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "options"

    invoke-static {v2, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "color"

    invoke-static {v2, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "profile_id"

    invoke-static {v2, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "restored"

    invoke-static {v2, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v1

    :try_start_1
    const-string v1, "hidden"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v17, v1

    const-string v1, "spanX"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v18, v1

    const-string v1, "spanY"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v19, v1

    const-string v1, "rank"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v20, v1

    const-string v1, "item_position"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v21, v1

    const-string v1, "position_x"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v22, v1

    const-string v1, "position_y"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v23, v1

    const-string v1, "container_type"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v24, v1

    const-string v1, "container_id"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v25, v1

    const-string v1, "alpha"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v26, v1

    const-string v1, "scale"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v27, v1

    const-string v1, "angle"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v28, v1

    const-string v1, "reference_package_name"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v29, v1

    const-string v1, "extend_style"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v30, v1

    new-instance v1, Ljava/util/ArrayList;

    move/from16 v31, v15

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v15

    invoke-direct {v1, v15}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_9

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v33

    invoke-interface {v2, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    const/16 v32, 0x0

    if-eqz v15, :cond_0

    move/from16 v60, v3

    move-object/from16 v15, v32

    goto :goto_1

    :cond_0
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v60, v3

    :goto_1
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lw8/y;->h(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v34

    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object/from16 v35, v32

    goto :goto_2

    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v35, v3

    :goto_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object/from16 v36, v32

    goto :goto_3

    :cond_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v36, v3

    :goto_3
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object/from16 v37, v32

    goto :goto_4

    :cond_3
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v37, v3

    :goto_4
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v38

    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v3, v32

    goto :goto_5

    :cond_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    :goto_5
    iget-object v15, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v15, Loc/a;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v39

    invoke-interface {v2, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_5

    move-object/from16 v40, v32

    goto :goto_6

    :cond_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v40, v3

    :goto_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_6

    move-object/from16 v41, v32

    goto :goto_7

    :cond_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v41, v3

    :goto_7
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v42

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v43

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v44

    move/from16 v3, v31

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v45

    move/from16 v15, v17

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    move/from16 v31, v3

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v17 .. v17}, Lw8/y;->g(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v46

    move/from16 v3, v18

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v47

    move/from16 v18, v3

    move/from16 v3, v19

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v48

    move/from16 v19, v3

    move/from16 v3, v20

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v49

    move/from16 v20, v3

    move/from16 v3, v21

    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_7

    move/from16 v21, v3

    move-object/from16 v17, v32

    goto :goto_8

    :cond_7
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    move/from16 v21, v3

    :goto_8
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v17 .. v17}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v50

    move/from16 v3, v22

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v51

    move/from16 v22, v3

    move/from16 v3, v23

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v52

    move/from16 v23, v3

    move/from16 v3, v24

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    move/from16 v24, v3

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v17 .. v17}, Lw8/y;->e(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v53

    move/from16 v3, v25

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v54

    move/from16 v0, v26

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v55

    move/from16 v26, v0

    move/from16 v0, v27

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v56

    move/from16 v27, v0

    move/from16 v0, v28

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v57

    move/from16 v28, v0

    move/from16 v0, v29

    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_8

    move/from16 v29, v0

    move/from16 v0, v30

    move-object/from16 v58, v32

    goto :goto_9

    :cond_8
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    move/from16 v29, v0

    move-object/from16 v58, v17

    move/from16 v0, v30

    :goto_9
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v59

    move/from16 v30, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v32, v0

    invoke-direct/range {v32 .. v59}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v0, p0

    move/from16 v25, v3

    move/from16 v17, v15

    move/from16 v3, v60

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_a

    :cond_9
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v1

    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    :goto_a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final e()Ljava/util/ArrayList;
    .locals 22

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const-string v2, "SELECT * FROM multi_display_position"

    invoke-static {v1, v2}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "item_id"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "display_type"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "container_type"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "container_id"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "position_x"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "position_y"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "rank"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v12

    invoke-direct {v11, v12}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v12

    if-eqz v12, :cond_0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v15

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    iget-object v13, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v13, Lw8/y;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, Lw8/y;->f(I)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v16

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v12

    iget-object v13, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v13, Lw8/y;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12}, Lw8/y;->e(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v17

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v18

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    new-instance v12, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;

    move-object v13, v12

    invoke-direct/range {v13 .. v21}, Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;-><init>(IILcom/honeyspace/sdk/database/field/DisplayType;Lcom/honeyspace/sdk/database/field/ContainerType;IIII)V

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    return-object v11

    :catchall_0
    move-exception v0

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final f(Ljava/lang/String;Lcom/honeyspace/sdk/database/field/DisplayType;)I
    .locals 3

    const-string v0, "SELECT * FROM item_group WHERE type = ? AND display_type = ?"

    const/4 v1, 0x2

    invoke-static {v1, v0}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v0

    const/4 v2, 0x1

    if-nez p1, :cond_0

    invoke-virtual {v0, v2}, Lf3/l0;->L(I)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v2, p1}, Lf3/l0;->i(ILjava/lang/String;)V

    :goto_0
    iget-object p1, p0, Lw8/d;->e:Ljava/lang/Object;

    check-cast p1, Lw8/y;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "value"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result p1

    int-to-long p1, p1

    invoke-virtual {v0, v1, p1, p2}, Lf3/l0;->x(IJ)V

    iget-object p1, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->b()V

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-static {p0, v0}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object p0

    :try_start_0
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    invoke-interface {p0, p2}, Landroid/database/Cursor;->getInt(I)I

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v0}, Lf3/l0;->Z()V

    return p2

    :catchall_0
    move-exception p1

    invoke-interface {p0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v0}, Lf3/l0;->Z()V

    throw p1
.end method

.method public final g(I)Ljava/util/ArrayList;
    .locals 60

    move-object/from16 v0, p0

    const-string v1, "SELECT * FROM item WHERE container_type = 1 and container_id = ? ORDER BY rank"

    const/4 v2, 0x1

    invoke-static {v2, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    move/from16 v3, p1

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lf3/l0;->x(IJ)V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "title"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "intent"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "component"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "app_widget_id"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "icon"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "icon_package"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "icon_resource"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "options"

    invoke-static {v2, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "color"

    invoke-static {v2, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "profile_id"

    invoke-static {v2, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "restored"

    invoke-static {v2, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v1

    :try_start_1
    const-string v1, "hidden"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 p1, v1

    const-string v1, "spanX"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v17, v1

    const-string v1, "spanY"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v18, v1

    const-string v1, "rank"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v19, v1

    const-string v1, "item_position"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v20, v1

    const-string v1, "position_x"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v21, v1

    const-string v1, "position_y"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v22, v1

    const-string v1, "container_type"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v23, v1

    const-string v1, "container_id"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v24, v1

    const-string v1, "alpha"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v25, v1

    const-string v1, "scale"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v26, v1

    const-string v1, "angle"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v27, v1

    const-string v1, "reference_package_name"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v28, v1

    const-string v1, "extend_style"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v29, v1

    new-instance v1, Ljava/util/ArrayList;

    move/from16 v30, v15

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v15

    invoke-direct {v1, v15}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_9

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v32

    invoke-interface {v2, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    const/16 v31, 0x0

    if-eqz v15, :cond_0

    move/from16 v59, v3

    move-object/from16 v15, v31

    goto :goto_1

    :cond_0
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v59, v3

    :goto_1
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lw8/y;->h(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v33

    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object/from16 v34, v31

    goto :goto_2

    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v34, v3

    :goto_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object/from16 v35, v31

    goto :goto_3

    :cond_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v35, v3

    :goto_3
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object/from16 v36, v31

    goto :goto_4

    :cond_3
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v36, v3

    :goto_4
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v37

    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v3, v31

    goto :goto_5

    :cond_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    :goto_5
    iget-object v15, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v15, Loc/a;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v38

    invoke-interface {v2, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_5

    move-object/from16 v39, v31

    goto :goto_6

    :cond_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v39, v3

    :goto_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_6

    move-object/from16 v40, v31

    goto :goto_7

    :cond_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v40, v3

    :goto_7
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v41

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v42

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v43

    move/from16 v3, v30

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v44

    move/from16 v15, p1

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v30

    move/from16 p1, v3

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v30 .. v30}, Lw8/y;->g(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v45

    move/from16 v3, v17

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v46

    move/from16 v17, v3

    move/from16 v3, v18

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v47

    move/from16 v18, v3

    move/from16 v3, v19

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v48

    move/from16 v19, v3

    move/from16 v3, v20

    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v20

    if-eqz v20, :cond_7

    move/from16 v30, v3

    move-object/from16 v20, v31

    goto :goto_8

    :cond_7
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    move/from16 v30, v3

    :goto_8
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v20 .. v20}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v49

    move/from16 v3, v21

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v50

    move/from16 v21, v3

    move/from16 v3, v22

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v51

    move/from16 v22, v3

    move/from16 v3, v23

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    move/from16 v23, v3

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v20 .. v20}, Lw8/y;->e(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v52

    move/from16 v3, v24

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v53

    move/from16 v0, v25

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v54

    move/from16 v25, v0

    move/from16 v0, v26

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v55

    move/from16 v26, v0

    move/from16 v0, v27

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v56

    move/from16 v27, v0

    move/from16 v0, v28

    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v20

    if-eqz v20, :cond_8

    move/from16 v28, v0

    move/from16 v0, v29

    move-object/from16 v57, v31

    goto :goto_9

    :cond_8
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v20

    move/from16 v28, v0

    move-object/from16 v57, v20

    move/from16 v0, v29

    :goto_9
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v58

    move/from16 v29, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v31, v0

    invoke-direct/range {v31 .. v58}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v0, p0

    move/from16 v24, v3

    move/from16 v20, v30

    move/from16 v3, v59

    move/from16 v30, p1

    move/from16 p1, v15

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_a

    :cond_9
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v1

    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    :goto_a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final h(I)Lcom/honeyspace/sdk/database/entity/ItemData;
    .locals 59

    move-object/from16 v0, p0

    const-string v1, "SELECT * FROM item WHERE id = ?"

    const/4 v2, 0x1

    invoke-static {v2, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    move/from16 v3, p1

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lf3/l0;->x(IJ)V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "title"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "intent"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "component"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "app_widget_id"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "icon"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "icon_package"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "icon_resource"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "options"

    invoke-static {v2, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "color"

    invoke-static {v2, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "profile_id"

    invoke-static {v2, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "restored"

    invoke-static {v2, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v1

    :try_start_1
    const-string v1, "hidden"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 p1, v1

    const-string v1, "spanX"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v17, v1

    const-string v1, "spanY"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v18, v1

    const-string v1, "rank"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v19, v1

    const-string v1, "item_position"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v20, v1

    const-string v1, "position_x"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v21, v1

    const-string v1, "position_y"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v22, v1

    const-string v1, "container_type"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v23, v1

    const-string v1, "container_id"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v24, v1

    const-string v1, "alpha"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v25, v1

    const-string v1, "scale"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v26, v1

    const-string v1, "angle"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v27, v1

    const-string v1, "reference_package_name"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v28, v1

    const-string v1, "extend_style"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v29

    const/16 v30, 0x0

    if-eqz v29, :cond_9

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v32

    invoke-interface {v2, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object/from16 v3, v30

    goto :goto_0

    :cond_0
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_0
    iget-object v4, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v4, Lw8/y;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->h(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v33

    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object/from16 v34, v30

    goto :goto_1

    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v34, v3

    :goto_1
    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object/from16 v35, v30

    goto :goto_2

    :cond_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v35, v3

    :goto_2
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object/from16 v36, v30

    goto :goto_3

    :cond_3
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v36, v3

    :goto_3
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v37

    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v3, v30

    goto :goto_4

    :cond_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    :goto_4
    iget-object v4, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v4, Loc/a;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v38

    invoke-interface {v2, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_5

    move-object/from16 v39, v30

    goto :goto_5

    :cond_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v39, v3

    :goto_5
    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_6

    move-object/from16 v40, v30

    goto :goto_6

    :cond_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v40, v3

    :goto_6
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v41

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v42

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v43

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v44

    move/from16 v3, p1

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iget-object v4, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v4, Lw8/y;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->g(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v45

    move/from16 v3, v17

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v46

    move/from16 v3, v18

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v47

    move/from16 v3, v19

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v48

    move/from16 v3, v20

    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_7

    move-object/from16 v3, v30

    goto :goto_7

    :cond_7
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_7
    iget-object v4, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v4, Lw8/y;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v49

    move/from16 v3, v21

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v50

    move/from16 v3, v22

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v51

    move/from16 v3, v23

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iget-object v0, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v0, Lw8/y;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->e(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v52

    move/from16 v0, v24

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v53

    move/from16 v0, v25

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v54

    move/from16 v0, v26

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v55

    move/from16 v0, v27

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v56

    move/from16 v0, v28

    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_8

    :goto_8
    move-object/from16 v57, v30

    goto :goto_9

    :cond_8
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v30

    goto :goto_8

    :goto_9
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v58

    new-instance v30, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v31, v30

    invoke-direct/range {v31 .. v58}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_a

    :catchall_0
    move-exception v0

    goto :goto_b

    :cond_9
    :goto_a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v30

    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    :goto_b
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final i(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;
    .locals 35

    move-object/from16 v0, p0

    const-string v1, "SELECT * FROM item_group WHERE id = ?"

    const/4 v2, 0x1

    invoke-static {v2, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    move/from16 v3, p1

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lf3/l0;->x(IJ)V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "container_id"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "item_group_position"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "grid_x"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "grid_y"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "rank"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "display_type"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "background"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "arrangement"

    invoke-static {v2, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "alpha"

    invoke-static {v2, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "scale"

    invoke-static {v2, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "angle"

    invoke-static {v2, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v1

    :try_start_1
    const-string v1, "reference_package_name"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 p1, v1

    const-string v1, "extend_style"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v17

    const/16 v18, 0x0

    if-eqz v17, :cond_4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v20

    invoke-interface {v2, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_0

    move-object/from16 v21, v18

    goto :goto_0

    :cond_0
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v21, v3

    :goto_0
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v22

    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object/from16 v3, v18

    goto :goto_1

    :cond_1
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    iget-object v4, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v4, Lw8/y;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v23

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iget-object v4, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v4, Lw8/y;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->f(I)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v27

    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object/from16 v3, v18

    goto :goto_2

    :cond_2
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    :goto_2
    iget-object v0, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v0, Loc/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v28

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v29

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getFloat(I)F

    move-result v30

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getFloat(I)F

    move-result v31

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getFloat(I)F

    move-result v32

    move/from16 v0, p1

    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_3

    :goto_3
    move-object/from16 v33, v18

    goto :goto_4

    :cond_3
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v18

    goto :goto_3

    :goto_4
    invoke-interface {v2, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v34

    new-instance v18, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object/from16 v19, v18

    invoke-direct/range {v19 .. v34}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception v0

    goto :goto_6

    :cond_4
    :goto_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v18

    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    :goto_6
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final j(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/ArrayList;
    .locals 35

    move-object/from16 v0, p0

    const-string v1, "SELECT * FROM item_group WHERE container_id = ? AND display_type = ?"

    const/4 v2, 0x2

    invoke-static {v2, v1}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    const/4 v3, 0x1

    move/from16 v4, p1

    int-to-long v4, v4

    invoke-virtual {v1, v3, v4, v5}, Lf3/l0;->x(IJ)V

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "value"

    move-object/from16 v4, p2

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Lcom/honeyspace/sdk/database/field/DisplayType;->getValue()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v1, v2, v3, v4}, Lf3/l0;->x(IJ)V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "container_id"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "item_group_position"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "grid_x"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "grid_y"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "rank"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "display_type"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "background"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "arrangement"

    invoke-static {v2, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "alpha"

    invoke-static {v2, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "scale"

    invoke-static {v2, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "angle"

    invoke-static {v2, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v1

    :try_start_1
    const-string v1, "reference_package_name"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 p1, v1

    const-string v1, "extend_style"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 p2, v1

    new-instance v1, Ljava/util/ArrayList;

    move/from16 v17, v15

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v15

    invoke-direct {v1, v15}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_4

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v19

    invoke-interface {v2, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    const/16 v18, 0x0

    if-eqz v15, :cond_0

    move-object/from16 v20, v18

    goto :goto_1

    :cond_0
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v20, v15

    :goto_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v21

    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    if-eqz v15, :cond_1

    move/from16 v34, v3

    move-object/from16 v15, v18

    goto :goto_2

    :cond_1
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v34, v3

    :goto_2
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v22

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v23

    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v24

    invoke-interface {v2, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v25

    invoke-interface {v2, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    iget-object v15, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v15, Lw8/y;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Lw8/y;->f(I)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v26

    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object/from16 v3, v18

    goto :goto_3

    :cond_2
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    :goto_3
    iget-object v15, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v15, Loc/a;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v27

    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v28

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getFloat(I)F

    move-result v29

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getFloat(I)F

    move-result v30

    move/from16 v3, v17

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getFloat(I)F

    move-result v31

    move/from16 v15, p1

    invoke-interface {v2, v15}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_3

    move/from16 v0, p2

    move-object/from16 v32, v18

    goto :goto_4

    :cond_3
    invoke-interface {v2, v15}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    move/from16 v0, p2

    move-object/from16 v32, v17

    :goto_4
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v33

    move/from16 p2, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-object/from16 v18, v0

    invoke-direct/range {v18 .. v33}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;-><init>(ILjava/lang/String;ILcom/honeyspace/sdk/HoneyPositionData;IIILcom/honeyspace/sdk/database/field/DisplayType;Landroid/graphics/Bitmap;IFFFLjava/lang/String;I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v0, p0

    move/from16 v17, v3

    move/from16 p1, v15

    move/from16 v3, v34

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_5

    :cond_4
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v1

    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    :goto_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final k()Ljava/util/ArrayList;
    .locals 61

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const-string v2, "SELECT * FROM item WHERE restored = 64"

    invoke-static {v1, v2}, Lf3/l0;->Y(ILjava/lang/String;)Lf3/l0;

    move-result-object v1

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-virtual {v2}, Lf3/d0;->b()V

    iget-object v2, v0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v2, Lf3/d0;

    invoke-static {v2, v1}, Lzn/a;->T(Lf3/d0;Lf3/l0;)Landroid/database/Cursor;

    move-result-object v2

    :try_start_0
    const-string v3, "id"

    invoke-static {v2, v3}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "type"

    invoke-static {v2, v4}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    const-string v5, "title"

    invoke-static {v2, v5}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    const-string v6, "intent"

    invoke-static {v2, v6}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    const-string v7, "component"

    invoke-static {v2, v7}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v7

    const-string v8, "app_widget_id"

    invoke-static {v2, v8}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v8

    const-string v9, "icon"

    invoke-static {v2, v9}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    const-string v10, "icon_package"

    invoke-static {v2, v10}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    const-string v11, "icon_resource"

    invoke-static {v2, v11}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v11

    const-string v12, "options"

    invoke-static {v2, v12}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v12

    const-string v13, "color"

    invoke-static {v2, v13}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v13

    const-string v14, "profile_id"

    invoke-static {v2, v14}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v14

    const-string v15, "restored"

    invoke-static {v2, v15}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v16, v1

    :try_start_1
    const-string v1, "hidden"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v17, v1

    const-string v1, "spanX"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v18, v1

    const-string v1, "spanY"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v19, v1

    const-string v1, "rank"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v20, v1

    const-string v1, "item_position"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v21, v1

    const-string v1, "position_x"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v22, v1

    const-string v1, "position_y"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v23, v1

    const-string v1, "container_type"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v24, v1

    const-string v1, "container_id"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v25, v1

    const-string v1, "alpha"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v26, v1

    const-string v1, "scale"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v27, v1

    const-string v1, "angle"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v28, v1

    const-string v1, "reference_package_name"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v29, v1

    const-string v1, "extend_style"

    invoke-static {v2, v1}, Lxn/s;->u(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    move/from16 v30, v1

    new-instance v1, Ljava/util/ArrayList;

    move/from16 v31, v15

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v15

    invoke-direct {v1, v15}, Ljava/util/ArrayList;-><init>(I)V

    :goto_0
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_9

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v33

    invoke-interface {v2, v4}, Landroid/database/Cursor;->isNull(I)Z

    move-result v15

    const/16 v32, 0x0

    if-eqz v15, :cond_0

    move/from16 v60, v3

    move-object/from16 v15, v32

    goto :goto_1

    :cond_0
    invoke-interface {v2, v4}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v60, v3

    :goto_1
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lw8/y;->h(Ljava/lang/String;)Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v34

    invoke-interface {v2, v5}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_1

    move-object/from16 v35, v32

    goto :goto_2

    :cond_1
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v35, v3

    :goto_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object/from16 v36, v32

    goto :goto_3

    :cond_2
    invoke-interface {v2, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v36, v3

    :goto_3
    invoke-interface {v2, v7}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_3

    move-object/from16 v37, v32

    goto :goto_4

    :cond_3
    invoke-interface {v2, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v37, v3

    :goto_4
    invoke-interface {v2, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v38

    invoke-interface {v2, v9}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v3, v32

    goto :goto_5

    :cond_4
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v3

    :goto_5
    iget-object v15, v0, Lw8/d;->f:Ljava/lang/Object;

    check-cast v15, Loc/a;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v3}, Loc/a;->A([B)Landroid/graphics/Bitmap;

    move-result-object v39

    invoke-interface {v2, v10}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_5

    move-object/from16 v40, v32

    goto :goto_6

    :cond_5
    invoke-interface {v2, v10}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v40, v3

    :goto_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->isNull(I)Z

    move-result v3

    if-eqz v3, :cond_6

    move-object/from16 v41, v32

    goto :goto_7

    :cond_6
    invoke-interface {v2, v11}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v41, v3

    :goto_7
    invoke-interface {v2, v12}, Landroid/database/Cursor;->getInt(I)I

    move-result v42

    invoke-interface {v2, v13}, Landroid/database/Cursor;->getInt(I)I

    move-result v43

    invoke-interface {v2, v14}, Landroid/database/Cursor;->getInt(I)I

    move-result v44

    move/from16 v3, v31

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v45

    move/from16 v15, v17

    invoke-interface {v2, v15}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    move/from16 v31, v3

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v17 .. v17}, Lw8/y;->g(I)Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v46

    move/from16 v3, v18

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v47

    move/from16 v18, v3

    move/from16 v3, v19

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v48

    move/from16 v19, v3

    move/from16 v3, v20

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v49

    move/from16 v20, v3

    move/from16 v3, v21

    invoke-interface {v2, v3}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_7

    move/from16 v21, v3

    move-object/from16 v17, v32

    goto :goto_8

    :cond_7
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    move/from16 v21, v3

    :goto_8
    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v17 .. v17}, Lw8/y;->d(Ljava/lang/String;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v50

    move/from16 v3, v22

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v51

    move/from16 v22, v3

    move/from16 v3, v23

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v52

    move/from16 v23, v3

    move/from16 v3, v24

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v17

    move/from16 v24, v3

    iget-object v3, v0, Lw8/d;->e:Ljava/lang/Object;

    check-cast v3, Lw8/y;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static/range {v17 .. v17}, Lw8/y;->e(I)Lcom/honeyspace/sdk/database/field/ContainerType;

    move-result-object v53

    move/from16 v3, v25

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v54

    move/from16 v0, v26

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v55

    move/from16 v26, v0

    move/from16 v0, v27

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v56

    move/from16 v27, v0

    move/from16 v0, v28

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getFloat(I)F

    move-result v57

    move/from16 v28, v0

    move/from16 v0, v29

    invoke-interface {v2, v0}, Landroid/database/Cursor;->isNull(I)Z

    move-result v17

    if-eqz v17, :cond_8

    move/from16 v29, v0

    move/from16 v0, v30

    move-object/from16 v58, v32

    goto :goto_9

    :cond_8
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v17

    move/from16 v29, v0

    move-object/from16 v58, v17

    move/from16 v0, v30

    :goto_9
    invoke-interface {v2, v0}, Landroid/database/Cursor;->getInt(I)I

    move-result v59

    move/from16 v30, v0

    new-instance v0, Lcom/honeyspace/sdk/database/entity/ItemData;

    move-object/from16 v32, v0

    invoke-direct/range {v32 .. v59}, Lcom/honeyspace/sdk/database/entity/ItemData;-><init>(ILcom/honeyspace/sdk/database/field/ItemType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILandroid/graphics/Bitmap;Ljava/lang/String;Ljava/lang/String;IIIILcom/honeyspace/sdk/database/field/HiddenType;IIILcom/honeyspace/sdk/HoneyPositionData;IILcom/honeyspace/sdk/database/field/ContainerType;IFFFLjava/lang/String;I)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object/from16 v0, p0

    move/from16 v25, v3

    move/from16 v17, v15

    move/from16 v3, v60

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    goto :goto_a

    :cond_9
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    return-object v1

    :catchall_1
    move-exception v0

    move-object/from16 v16, v1

    :goto_a
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    invoke-virtual/range {v16 .. v16}, Lf3/l0;->Z()V

    throw v0
.end method

.method public final l(Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 1

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_0
    iget-object v0, p0, Lw8/d;->c:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, p1}, Lf3/m;->k(Ljava/lang/Object;)V

    iget-object p1, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    throw p1
.end method

.method public final m(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
    .locals 1

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_0
    iget-object v0, p0, Lw8/d;->b:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, p1}, Lf3/m;->k(Ljava/lang/Object;)V

    iget-object p1, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    throw p1
.end method

.method public final n(Lcom/honeyspace/sdk/database/entity/MultiDisplayPosition;)V
    .locals 1

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_0
    iget-object v0, p0, Lw8/d;->d:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, p1}, Lf3/m;->k(Ljava/lang/Object;)V

    iget-object p1, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    throw p1
.end method

.method public final o(Lcom/honeyspace/sdk/database/entity/ItemData;)V
    .locals 1

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_0
    iget-object v0, p0, Lw8/d;->g:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, p1}, Lf3/m;->j(Ljava/lang/Object;)I

    iget-object p1, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    throw p1
.end method

.method public final p(Lcom/honeyspace/sdk/database/entity/ItemGroupData;)V
    .locals 1

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->b()V

    iget-object v0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast v0, Lf3/d0;

    invoke-virtual {v0}, Lf3/d0;->c()V

    :try_start_0
    iget-object v0, p0, Lw8/d;->h:Ljava/lang/Object;

    check-cast v0, Lf3/m;

    invoke-virtual {v0, p1}, Lf3/m;->j(Ljava/lang/Object;)I

    iget-object p1, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p1, Lf3/d0;

    invoke-virtual {p1}, Lf3/d0;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    return-void

    :catchall_0
    move-exception p1

    iget-object p0, p0, Lw8/d;->a:Ljava/lang/Object;

    check-cast p0, Lf3/d0;

    invoke-virtual {p0}, Lf3/d0;->l()V

    throw p1
.end method
