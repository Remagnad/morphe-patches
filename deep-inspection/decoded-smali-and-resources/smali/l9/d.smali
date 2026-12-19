.class public final Ll9/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final synthetic e:I

.field public final h:Ljava/lang/Object;

.field public final i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ll9/d;->e:I

    const-string v0, "context"

    .line 1
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string p1, "MaskedApps"

    .line 3
    iput-object p1, p0, Ll9/d;->h:Ljava/lang/Object;

    .line 4
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Ll9/d;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/ArrayList;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ll9/d;->e:I

    const-string v0, "prevWorkers"

    .line 5
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Ll9/d;->h:Ljava/lang/Object;

    .line 8
    iput-object p2, p0, Ll9/d;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lmf/b;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Ll9/d;->e:I

    const-string v0, "repository"

    .line 9
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll9/d;->h:Ljava/lang/Object;

    const-string p1, "WorkspacePositionCheckHelper"

    .line 11
    iput-object p1, p0, Ll9/d;->i:Ljava/lang/Object;

    return-void
.end method

.method public static a(IIIIII[[ZZ[I)Z
    .locals 4

    aget-object v0, p6, p0

    aget-boolean v0, v0, p1

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    if-eqz p7, :cond_5

    add-int/2addr p2, p0

    if-gt p2, p4, :cond_4

    add-int/2addr p3, p1

    if-le p3, p5, :cond_0

    goto :goto_3

    :cond_0
    move p7, p0

    move v0, v1

    :goto_0
    if-ge p7, p2, :cond_5

    if-ge p7, p4, :cond_5

    move v3, p1

    :goto_1
    if-ge v3, p3, :cond_3

    if-ge v3, p5, :cond_3

    if-eqz v0, :cond_1

    aget-object v0, p6, p7

    aget-boolean v0, v0, v3

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_2

    :cond_1
    move v0, v2

    :goto_2
    if-nez v0, :cond_2

    goto :goto_4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 p7, p7, 0x1

    goto :goto_0

    :cond_4
    :goto_3
    move v0, v2

    :cond_5
    :goto_4
    if-eqz v0, :cond_6

    aput p0, p8, v2

    aput p1, p8, v1

    return v1

    :cond_6
    return v2
.end method

.method public static b(Ljava/util/LinkedList;[[Z[IIIIIII[[Z)Z
    .locals 14

    move-object v0, p0

    move/from16 v10, p3

    move/from16 v11, p4

    const/4 v12, 0x0

    const/4 v13, 0x1

    move/from16 v3, p5

    move/from16 v4, p6

    if-gt v3, v13, :cond_1

    if-le v4, v13, :cond_0

    goto :goto_0

    :cond_0
    move v8, v12

    goto :goto_1

    :cond_1
    :goto_0
    move v8, v13

    :goto_1
    if-ltz v10, :cond_3

    move/from16 v5, p7

    if-ge v10, v5, :cond_3

    if-ltz v11, :cond_3

    move/from16 v6, p8

    if-ge v11, v6, :cond_3

    aget-object v1, p1, v10

    aget-boolean v1, v1, v11

    if-nez v1, :cond_3

    move/from16 v1, p3

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    move/from16 v6, p8

    move-object/from16 v7, p9

    move-object/from16 v9, p2

    invoke-static/range {v1 .. v9}, Ll9/d;->a(IIIIII[[ZZ[I)Z

    move-result v1

    if-eqz v1, :cond_2

    return v13

    :cond_2
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-static/range {p4 .. p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    aget-object v0, p1, v10

    aput-boolean v13, v0, v11

    :cond_3
    return v12
.end method

.method public static d(Ljava/util/ArrayList;[IIIII)Z
    .locals 15

    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    move/from16 v1, p2

    move/from16 v2, p3

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    instance-of v3, v2, Llf/h0;

    const/4 v4, 0x1

    if-eqz v3, :cond_0

    move v3, v4

    goto :goto_1

    :cond_0
    instance-of v3, v2, Llf/g0;

    :goto_1
    if-eqz v3, :cond_1

    new-instance v3, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v6

    invoke-virtual {v2}, Llf/i0;->getSpanX()I

    move-result v7

    invoke-virtual {v2}, Llf/i0;->getSpanY()I

    move-result v2

    invoke-direct {v3, v5, v6, v7, v2}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIII)V

    invoke-virtual {v0, v3, v4}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_0

    :cond_1
    new-instance v3, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v9

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0xc

    const/4 v14, 0x0

    move-object v8, v3

    invoke-direct/range {v8 .. v14}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v0, v3, v4}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_0

    :cond_2
    move-object/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    invoke-virtual {v0, v1, v2, v3}, Lcom/honeyspace/ui/common/GridOccupancy;->findVacantCell([III)Z

    move-result v0

    return v0
.end method

.method public static f(Landroidx/databinding/ObservableArrayList;III)Lcom/honeyspace/ui/common/GridOccupancy;
    .locals 11

    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-direct {v0, p2, p3}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    if-eqz p0, :cond_5

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    const/4 v1, 0x1

    if-eqz p3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    move-object v2, p3

    check-cast v2, Llf/i0;

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v2

    if-ne v2, p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    if-eqz v1, :cond_0

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Llf/i0;

    instance-of p2, p1, Llf/h0;

    if-eqz p2, :cond_3

    move p2, v1

    goto :goto_3

    :cond_3
    instance-of p2, p1, Llf/g0;

    :goto_3
    if-eqz p2, :cond_4

    new-instance p2, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result p3

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v2

    invoke-virtual {p1}, Llf/i0;->getSpanX()I

    move-result v3

    invoke-virtual {p1}, Llf/i0;->getSpanY()I

    move-result p1

    invoke-direct {p2, p3, v2, v3, p1}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIII)V

    invoke-virtual {v0, p2, v1}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_2

    :cond_4
    new-instance p2, Lcom/honeyspace/ui/common/CellAndSpan;

    invoke-virtual {p1}, Llf/i0;->d()I

    move-result v5

    invoke-virtual {p1}, Llf/i0;->e()I

    move-result v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0xc

    const/4 v10, 0x0

    move-object v4, p2

    invoke-direct/range {v4 .. v10}, Lcom/honeyspace/ui/common/CellAndSpan;-><init>(IIIIILkotlin/jvm/internal/f;)V

    invoke-virtual {v0, p2, v1}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(Lcom/honeyspace/ui/common/CellAndSpan;Z)V

    goto :goto_2

    :cond_5
    return-object v0
.end method


# virtual methods
.method public final declared-synchronized c([IIIIIII[[Z)Z
    .locals 19

    move/from16 v0, p2

    move/from16 v5, p3

    move/from16 v11, p6

    move/from16 v12, p7

    move-object/from16 v13, p8

    monitor-enter p0

    :try_start_0
    const-string v1, "occupied"

    invoke-static {v13, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-ltz v0, :cond_1

    if-ge v0, v11, :cond_1

    if-ltz v5, :cond_1

    if-lt v5, v12, :cond_0

    goto :goto_0

    :cond_0
    move v1, v14

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v15

    :goto_1
    if-eqz v1, :cond_2

    monitor-exit p0

    return v14

    :cond_2
    :try_start_1
    array-length v1, v13

    if-ne v1, v11, :cond_4

    aget-object v1, v13, v14

    array-length v1, v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v1, v12, :cond_3

    goto :goto_2

    :cond_3
    move v1, v14

    goto :goto_3

    :cond_4
    :goto_2
    move v1, v15

    :goto_3
    if-eqz v1, :cond_5

    monitor-exit p0

    return v14

    :cond_5
    :try_start_2
    new-array v10, v11, [[Z

    move v1, v14

    :goto_4
    if-ge v1, v11, :cond_7

    new-array v2, v12, [Z

    move v3, v14

    :goto_5
    if-ge v3, v12, :cond_6

    aput-boolean v14, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_6
    aput-object v2, v10, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_7
    new-instance v16, Ljava/util/LinkedList;

    invoke-direct/range {v16 .. v16}, Ljava/util/LinkedList;-><init>()V

    move-object/from16 v1, v16

    move-object v2, v10

    move-object/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v17, v10

    move-object/from16 v10, p8

    invoke-static/range {v1 .. v10}, Ll9/d;->b(Ljava/util/LinkedList;[[Z[IIIIIII[[Z)Z

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_8

    monitor-exit p0

    return v15

    :cond_8
    :try_start_3
    invoke-interface/range {v16 .. v16}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual/range {v16 .. v16}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual/range {v16 .. v16}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v3, v0, -0x1

    const-string v0, "frontY"

    invoke-static {v9, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v18, v9

    move-object/from16 v9, p8

    invoke-static/range {v0 .. v9}, Ll9/d;->b(Ljava/util/LinkedList;[[Z[IIIIIII[[Z)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_9

    monitor-exit p0

    return v15

    :cond_9
    :try_start_4
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v3, v0, 0x1

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v4

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-static/range {v0 .. v9}, Ll9/d;->b(Ljava/util/LinkedList;[[Z[IIIIIII[[Z)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-eqz v0, :cond_a

    monitor-exit p0

    return v15

    :cond_a
    :try_start_5
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v4, v0, -0x1

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-static/range {v0 .. v9}, Ll9/d;->b(Ljava/util/LinkedList;[[Z[IIIIIII[[Z)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v0, :cond_b

    monitor-exit p0

    return v15

    :cond_b
    :try_start_6
    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v4, v0, 0x1

    move-object/from16 v0, v16

    move-object/from16 v1, v17

    move-object/from16 v2, p1

    move/from16 v5, p4

    move/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    invoke-static/range {v0 .. v9}, Ll9/d;->b(Ljava/util/LinkedList;[[Z[IIIIIII[[Z)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v0, :cond_8

    monitor-exit p0

    return v15

    :cond_c
    monitor-exit p0

    return v14

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final e(Landroidx/databinding/ObservableArrayList;Landroid/util/SparseIntArray;Lcom/honeyspace/sdk/source/entity/BaseItem;IIIZ)[I
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p3

    move/from16 v2, p4

    const-string v3, "itemList"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "item"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Ll9/d;->h:Ljava/lang/Object;

    check-cast v3, Lmf/b;

    check-cast v3, Ljf/q;

    invoke-virtual {v3}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v5

    new-instance v6, Landroid/util/SparseArray;

    invoke-direct {v6}, Landroid/util/SparseArray;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/util/AbstractCollection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Llf/i0;

    invoke-virtual {v7}, Llf/i0;->c()I

    move-result v8

    invoke-virtual {v6, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/ArrayList;

    if-nez v9, :cond_0

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6, v8, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    :cond_0
    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    instance-of v4, v1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v4, :cond_2

    check-cast v1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v4

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v1

    goto :goto_1

    :cond_2
    instance-of v4, v1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v4, :cond_3

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PendingItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->isShortcut()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanX()I

    move-result v4

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PendingItem;->getSpanY()I

    move-result v1

    goto :goto_1

    :cond_3
    const/4 v1, 0x1

    const/4 v4, 0x1

    :goto_1
    const/4 v7, 0x2

    new-array v13, v7, [I

    const/4 v14, 0x3

    if-lez v4, :cond_c

    if-lez v1, :cond_c

    move/from16 v15, p5

    if-gt v4, v15, :cond_c

    move/from16 v12, p6

    if-le v1, v12, :cond_4

    goto/16 :goto_6

    :cond_4
    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v11

    const/16 v16, 0x0

    move/from16 v10, v16

    :goto_2
    if-ge v10, v11, :cond_7

    invoke-virtual {v5, v10}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v9

    invoke-virtual {v5, v10}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v8

    if-eq v9, v2, :cond_5

    invoke-virtual {v6, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    move/from16 v17, v8

    move-object v8, v13

    move/from16 v18, v9

    move/from16 v9, p5

    move/from16 v19, v10

    move/from16 v10, p6

    move/from16 v20, v11

    move v11, v4

    move v12, v1

    invoke-static/range {v7 .. v12}, Ll9/d;->d(Ljava/util/ArrayList;[IIIII)Z

    move-result v7

    if-eqz v7, :cond_6

    const/4 v7, 0x1

    move/from16 v19, v18

    move/from16 v18, v17

    move/from16 v17, v7

    goto :goto_3

    :cond_5
    move/from16 v19, v10

    move/from16 v20, v11

    :cond_6
    add-int/lit8 v10, v19, 0x1

    move/from16 v12, p6

    move/from16 v11, v20

    goto :goto_2

    :cond_7
    move/from16 v17, v16

    move/from16 v18, v17

    move/from16 v19, v18

    :goto_3
    const/4 v12, -0x1

    if-nez p7, :cond_8

    if-le v2, v12, :cond_8

    if-nez v17, :cond_8

    invoke-virtual {v5, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v11

    invoke-virtual {v6, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    move-object v8, v13

    move/from16 v9, p5

    move/from16 v10, p6

    move/from16 v20, v11

    move v11, v4

    move/from16 v21, v12

    move v12, v1

    invoke-static/range {v7 .. v12}, Ll9/d;->d(Ljava/util/ArrayList;[IIIII)Z

    move-result v7

    if-eqz v7, :cond_9

    const/16 v17, 0x1

    move/from16 v18, v20

    goto :goto_4

    :cond_8
    move/from16 v21, v12

    :cond_9
    move/from16 v2, v19

    :goto_4
    if-nez v17, :cond_b

    const-string v2, "Still no position found. Add a new screen to the end"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    const-string v7, "find position"

    invoke-virtual {v3, v2, v7}, Ljf/q;->w(ILjava/lang/String;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v3

    invoke-virtual {v5, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    move-object/from16 v5, p2

    invoke-virtual {v5, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    invoke-virtual {v6, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    move-object v7, v5

    check-cast v7, Ljava/util/ArrayList;

    move-object v8, v13

    move/from16 v9, p5

    move/from16 v10, p6

    move v11, v4

    move v12, v1

    invoke-static/range {v7 .. v12}, Ll9/d;->d(Ljava/util/ArrayList;[IIIII)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "Can\'t find space to add the item"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-array v0, v14, [I

    aput v3, v0, v16

    const/4 v1, 0x1

    aput v21, v0, v1

    const/4 v1, 0x2

    aput v21, v0, v1

    return-object v0

    :cond_a
    const/4 v1, 0x1

    goto :goto_5

    :cond_b
    const/4 v1, 0x1

    move/from16 v3, v18

    :goto_5
    aget v4, v13, v16

    aget v1, v13, v1

    const-string v5, "findSpaceForItem : screenRank = "

    const-string v6, ", position = "

    const-string v7, ", "

    invoke-static {v5, v2, v6, v3, v7}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-array v0, v14, [I

    aput v3, v0, v16

    aget v1, v13, v16

    const/4 v2, 0x1

    aput v1, v0, v2

    aget v1, v13, v2

    const/4 v2, 0x2

    aput v1, v0, v2

    return-object v0

    :cond_c
    :goto_6
    const-string v1, "Can\'t find space to add the widget"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-array v0, v14, [I

    fill-array-data v0, :array_0

    return-object v0

    :array_0
    .array-data 4
        0x0
        -0x1
        -0x1
    .end array-data
.end method

.method public final g(Lo9/u;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Ll9/c;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ll9/c;

    iget v4, v3, Ll9/c;->m:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ll9/c;->m:I

    goto :goto_0

    :cond_0
    new-instance v3, Ll9/c;

    invoke-direct {v3, v0, v2}, Ll9/c;-><init>(Ll9/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ll9/c;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Ll9/c;->m:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x2

    const/4 v8, 0x3

    const/4 v11, 0x1

    if-eqz v5, :cond_4

    if-eq v5, v11, :cond_3

    if-eq v5, v7, :cond_2

    if-ne v5, v8, :cond_1

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_16

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v3, Ll9/c;->i:Ljava/util/List;

    iget-object v1, v3, Ll9/c;->h:Ljava/util/List;

    iget-object v5, v3, Ll9/c;->e:Lo9/u;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v2, 0x0

    goto/16 :goto_13

    :cond_3
    iget-object v0, v3, Ll9/c;->j:Ljava/util/ArrayList;

    iget-object v1, v3, Ll9/c;->i:Ljava/util/List;

    iget-object v5, v3, Ll9/c;->h:Ljava/util/List;

    iget-object v11, v3, Ll9/c;->e:Lo9/u;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, v0

    move-object v0, v1

    move-object v1, v11

    goto/16 :goto_12

    :cond_4
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ll9/d;->h:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    const/4 v5, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    sget-object v16, Lj8/j0;->z:Lj8/j0;

    const/16 v20, 0x1f

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x1f

    move-object v12, v2

    invoke-static/range {v12 .. v17}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v12

    const-string v13, "mergedDiff: b="

    invoke-virtual {v13, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v12, v0, Ll9/d;->i:Ljava/lang/Object;

    move-object v15, v12

    check-cast v15, Ljava/util/List;

    sget-object v16, Lj8/j0;->A:Lj8/j0;

    move-object v12, v15

    move-object v13, v5

    move-object/from16 v14, v18

    move-object v5, v15

    move-object/from16 v15, v19

    move/from16 v17, v20

    invoke-static/range {v12 .. v17}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v12

    const-string v13, "mergedDiff: n="

    invoke-virtual {v13, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v0, v12}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Ll9/a;

    instance-of v15, v5, Ljava/util/Collection;

    if-eqz v15, :cond_5

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_5

    goto :goto_6

    :cond_5
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_a

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Ll9/a;

    iget-object v7, v8, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v7}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v7

    iget-object v9, v14, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v9}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    iget-boolean v7, v14, Ll9/a;->b:Z

    if-nez v7, :cond_6

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    goto :goto_4

    :cond_7
    :goto_3
    move v7, v11

    :goto_4
    iget-object v8, v8, Ll9/a;->a:Lg9/f0;

    iget-object v8, v8, Lg9/f0;->e:Ljava/lang/String;

    iget-object v9, v14, Ll9/a;->a:Lg9/f0;

    iget-object v9, v9, Lg9/f0;->e:Ljava/lang/String;

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    if-eqz v7, :cond_8

    move v7, v11

    goto :goto_5

    :cond_8
    const/4 v7, 0x0

    :goto_5
    if-eqz v7, :cond_9

    move v7, v11

    goto :goto_7

    :cond_9
    const/4 v7, 0x2

    const/4 v8, 0x3

    goto :goto_2

    :cond_a
    :goto_6
    const/4 v7, 0x0

    :goto_7
    if-eqz v7, :cond_b

    invoke-virtual {v0, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    const/4 v7, 0x2

    const/4 v8, 0x3

    goto :goto_1

    :cond_c
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_d
    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_11

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v12, v9

    check-cast v12, Ll9/a;

    instance-of v13, v2, Ljava/util/Collection;

    if-eqz v13, :cond_e

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_e

    goto :goto_9

    :cond_e
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_f
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_10

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ll9/a;

    iget-object v14, v14, Ll9/a;->a:Lg9/f0;

    iget-object v14, v14, Lg9/f0;->e:Ljava/lang/String;

    iget-object v15, v12, Ll9/a;->a:Lg9/f0;

    iget-object v15, v15, Lg9/f0;->e:Ljava/lang/String;

    invoke-static {v14, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_f

    move v12, v11

    goto :goto_a

    :cond_10
    :goto_9
    const/4 v12, 0x0

    :goto_a
    if-nez v12, :cond_d

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_11
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_12
    :goto_b
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_16

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Ll9/a;

    instance-of v14, v5, Ljava/util/Collection;

    if-eqz v14, :cond_13

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_13

    goto :goto_c

    :cond_13
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :cond_14
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_15

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ll9/a;

    iget-object v15, v15, Ll9/a;->a:Lg9/f0;

    iget-object v15, v15, Lg9/f0;->e:Ljava/lang/String;

    iget-object v10, v13, Ll9/a;->a:Lg9/f0;

    iget-object v10, v10, Lg9/f0;->e:Ljava/lang/String;

    invoke-static {v15, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_14

    move v10, v11

    goto :goto_d

    :cond_15
    :goto_c
    const/4 v10, 0x0

    :goto_d
    if-nez v10, :cond_12

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_16
    new-instance v9, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v5, v10}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v9, v12}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_1a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ll9/a;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_f
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_18

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Ll9/a;

    iget-object v15, v15, Ll9/a;->a:Lg9/f0;

    iget-object v15, v15, Lg9/f0;->e:Ljava/lang/String;

    iget-object v10, v12, Ll9/a;->a:Lg9/f0;

    iget-object v10, v10, Lg9/f0;->e:Ljava/lang/String;

    invoke-static {v15, v10}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_17

    goto :goto_10

    :cond_17
    const/16 v10, 0xa

    goto :goto_f

    :cond_18
    const/4 v14, 0x0

    :goto_10
    check-cast v14, Ll9/a;

    if-eqz v14, :cond_19

    iget-object v10, v12, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v10}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v10

    const-string v12, "query"

    invoke-static {v10, v12}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v12, v14, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v12, v10}, Lg9/f0;->h(Ljava/lang/String;)V

    move-object v12, v14

    :cond_19
    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 v10, 0xa

    goto :goto_e

    :cond_1a
    iput-object v1, v3, Ll9/c;->e:Lo9/u;

    iput-object v0, v3, Ll9/c;->h:Ljava/util/List;

    iput-object v7, v3, Ll9/c;->i:Ljava/util/List;

    iput-object v8, v3, Ll9/c;->j:Ljava/util/ArrayList;

    iput v11, v3, Ll9/c;->m:I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    sget-object v23, Lj8/j0;->C:Lj8/j0;

    const/16 v24, 0x1f

    move-object/from16 v19, v9

    invoke-static/range {v19 .. v24}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "onMerged: "

    invoke-virtual {v5, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v5, v1, Lo9/u;->a:Lo9/k0;

    invoke-static {v5, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-object v9, v5, Lo9/k0;->n:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    const/16 v10, 0xa

    invoke-static {v9, v10}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v10

    invoke-direct {v2, v10}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_11
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ll9/a;

    iget-object v10, v10, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v10}, Lg9/f0;->e()Ljava/util/List;

    move-result-object v10

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_1b
    invoke-static {v2}, Lcn/n;->v0(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v2

    new-instance v9, Lo9/s;

    const/4 v10, 0x0

    invoke-direct {v9, v5, v10}, Lo9/s;-><init>(Lo9/k0;I)V

    invoke-static {v2, v9}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    iput-object v2, v5, Lo9/k0;->o:Ljava/util/List;

    if-ne v6, v4, :cond_1c

    return-object v4

    :cond_1c
    move-object v5, v0

    move-object v0, v7

    :goto_12
    iput-object v1, v3, Ll9/c;->e:Lo9/u;

    iput-object v5, v3, Ll9/c;->h:Ljava/util/List;

    iput-object v0, v3, Ll9/c;->i:Ljava/util/List;

    const/4 v2, 0x0

    iput-object v2, v3, Ll9/c;->j:Ljava/util/ArrayList;

    const/4 v7, 0x2

    iput v7, v3, Ll9/c;->m:I

    invoke-virtual {v1, v8, v3}, Lo9/u;->a(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v4, :cond_1d

    return-object v4

    :cond_1d
    move-object/from16 v25, v5

    move-object v5, v1

    move-object/from16 v1, v25

    :goto_13
    invoke-static {v0, v1}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v2, v3, Ll9/c;->e:Lo9/u;

    iput-object v2, v3, Ll9/c;->h:Ljava/util/List;

    iput-object v2, v3, Ll9/c;->i:Ljava/util/List;

    const/4 v1, 0x3

    iput v1, v3, Ll9/c;->m:I

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v8, ","

    const/4 v9, 0x0

    const/4 v10, 0x0

    sget-object v11, Lj8/j0;->D:Lj8/j0;

    const/16 v12, 0x1e

    move-object v7, v0

    invoke-static/range {v7 .. v12}, Lnm/m;->M0(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lum/c;I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "onChanged: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v5, Lo9/u;->a:Lo9/k0;

    invoke-static {v2, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_14
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ll9/a;

    const/4 v7, 0x0

    iput-boolean v7, v5, Ll9/a;->b:Z

    goto :goto_14

    :cond_1e
    invoke-interface {v3}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v1

    if-eqz v1, :cond_1f

    iget-object v1, v2, Lo9/k0;->p:Lg9/v;

    invoke-static {v2, v0, v1, v3}, Lo9/k0;->a(Lo9/k0;Ljava/util/List;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_1f

    goto :goto_15

    :cond_1f
    move-object v0, v6

    :goto_15
    if-ne v0, v4, :cond_20

    return-object v4

    :cond_20
    :goto_16
    return-object v6
.end method

.method public final getTag()Ljava/lang/String;
    .locals 1

    iget v0, p0, Ll9/d;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object p0, p0, Ll9/d;->h:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    :pswitch_1
    const-string p0, "WorkerDiffUtils"

    return-object p0

    :goto_0
    iget-object p0, p0, Ll9/d;->i:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
