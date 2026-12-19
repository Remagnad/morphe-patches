.class public final Lpf/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lmf/b;

.field public final h:Ljava/lang/String;

.field public final i:Landroid/util/SparseIntArray;

.field public final j:Ljava/util/HashMap;

.field public final k:Ljava/util/HashMap;

.field public final l:Ljava/util/ArrayList;

.field public final m:Landroid/graphics/Point;

.field public final n:Lv0/a;

.field public final o:Lv0/a;

.field public final p:Lv0/a;

.field public final q:Lv0/a;


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Landroid/graphics/Point;Lmf/b;Lum/a;)V
    .locals 3

    const-string v0, "workspaceItems"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "repository"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Lpf/a;->e:Lmf/b;

    const-string v0, "HomeGridUpdater"

    iput-object v0, p0, Lpf/a;->h:Ljava/lang/String;

    check-cast p3, Ljf/q;

    invoke-virtual {p3}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object p3

    iput-object p3, p0, Lpf/a;->i:Landroid/util/SparseIntArray;

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p0, Lpf/a;->j:Ljava/util/HashMap;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lpf/a;->k:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lpf/a;->l:Ljava/util/ArrayList;

    new-instance v0, Landroid/graphics/Point;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lpf/a;->m:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    const/16 v0, 0xa

    invoke-static {p1, v0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-static {v0}, Lzn/a;->Q(I)I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    move v0, v1

    :cond_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Llf/i0;

    invoke-virtual {v2}, Llf/i0;->getId()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-virtual {p3, v1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    if-eqz p4, :cond_2

    invoke-interface {p4}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/HashMap;

    if-eqz p1, :cond_2

    iget-object p3, p0, Lpf/a;->k:Ljava/util/HashMap;

    invoke-virtual {p3, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    :cond_2
    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, p2}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    iput-object p1, p0, Lpf/a;->m:Landroid/graphics/Point;

    new-instance p2, Landroid/graphics/Point;

    invoke-direct {p2, p1}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    invoke-virtual {p0}, Lpf/a;->e()Ljava/lang/String;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "init gridUpdater, "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ", originalGrid = "

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", currentGrid = "

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lv0/a;

    const/4 p2, 0x3

    invoke-direct {p1, p2}, Lv0/a;-><init>(I)V

    iput-object p1, p0, Lpf/a;->n:Lv0/a;

    new-instance p1, Lv0/a;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lv0/a;-><init>(I)V

    iput-object p1, p0, Lpf/a;->o:Lv0/a;

    new-instance p1, Lv0/a;

    const/4 p2, 0x5

    invoke-direct {p1, p2}, Lv0/a;-><init>(I)V

    iput-object p1, p0, Lpf/a;->p:Lv0/a;

    new-instance p1, Lv0/a;

    const/4 p2, 0x6

    invoke-direct {p1, p2}, Lv0/a;-><init>(I)V

    iput-object p1, p0, Lpf/a;->q:Lv0/a;

    return-void
.end method

.method public static a([ILcom/honeyspace/ui/common/GridOccupancy;IIIIIIII)V
    .locals 15

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v6, p4

    move/from16 v7, p5

    add-int/lit8 v2, v6, -0x1

    if-le v0, v2, :cond_0

    sub-int v0, v0, p8

    :cond_0
    move v8, v0

    add-int/lit8 v0, v7, -0x1

    if-le v1, v0, :cond_1

    sub-int v0, v1, p9

    move v9, v0

    goto :goto_0

    :cond_1
    move v9, v1

    :goto_0
    const/4 v10, 0x1

    const/4 v11, -0x1

    const/4 v12, 0x0

    if-gt v8, v6, :cond_7

    if-le v9, v7, :cond_2

    goto :goto_5

    :cond_2
    aput v11, p0, v12

    aput v11, p0, v10

    move v13, v9

    :goto_1
    if-ltz v13, :cond_7

    add-int v0, v13, p7

    if-gt v0, v7, :cond_7

    if-ne v13, v9, :cond_4

    move v14, v8

    :goto_2
    if-ltz v14, :cond_6

    add-int v0, v14, p6

    if-gt v0, v6, :cond_3

    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v14

    move v3, v13

    move/from16 v4, p6

    move/from16 v5, p7

    invoke-static/range {v0 .. v5}, Lpf/a;->b([ILcom/honeyspace/ui/common/GridOccupancy;IIII)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_4

    :cond_3
    add-int/lit8 v14, v14, -0x1

    goto :goto_2

    :cond_4
    move v14, v12

    :goto_3
    add-int v0, v14, p6

    if-gt v0, v6, :cond_6

    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v14

    move v3, v13

    move/from16 v4, p6

    move/from16 v5, p7

    invoke-static/range {v0 .. v5}, Lpf/a;->b([ILcom/honeyspace/ui/common/GridOccupancy;IIII)Z

    move-result v0

    if-eqz v0, :cond_5

    :goto_4
    move v0, v10

    goto :goto_6

    :cond_5
    add-int/lit8 v14, v14, 0x1

    goto :goto_3

    :cond_6
    add-int/lit8 v13, v13, -0x1

    goto :goto_1

    :cond_7
    :goto_5
    move v0, v12

    :goto_6
    if-nez v0, :cond_e

    if-gt v8, v6, :cond_c

    if-le v9, v7, :cond_8

    goto :goto_a

    :cond_8
    aput v11, p0, v12

    aput v11, p0, v10

    move v13, v9

    :goto_7
    add-int v0, v13, p7

    if-gt v0, v7, :cond_c

    move v14, v12

    :goto_8
    add-int v0, v14, p6

    if-gt v0, v6, :cond_b

    if-ne v13, v9, :cond_9

    if-ge v14, v8, :cond_9

    goto :goto_9

    :cond_9
    move-object v0, p0

    move-object/from16 v1, p1

    move v2, v14

    move v3, v13

    move/from16 v4, p6

    move/from16 v5, p7

    invoke-static/range {v0 .. v5}, Lpf/a;->b([ILcom/honeyspace/ui/common/GridOccupancy;IIII)Z

    move-result v0

    if-eqz v0, :cond_a

    move v0, v10

    goto :goto_b

    :cond_a
    :goto_9
    add-int/lit8 v14, v14, 0x1

    goto :goto_8

    :cond_b
    add-int/lit8 v13, v13, 0x1

    goto :goto_7

    :cond_c
    :goto_a
    move v0, v12

    :goto_b
    if-eqz v0, :cond_d

    goto :goto_c

    :cond_d
    aput v11, p0, v12

    aput v11, p0, v10

    :cond_e
    :goto_c
    return-void
.end method

.method public static b([ILcom/honeyspace/ui/common/GridOccupancy;IIII)Z
    .locals 6

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/GridOccupancy;->getCells()[[Z

    move-result-object v0

    aget-object v0, v0, p2

    aget-boolean v0, v0, p3

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    add-int/2addr p4, p2

    move v2, p2

    :goto_0
    const/4 v3, 0x0

    if-ge v2, p4, :cond_3

    add-int v4, p3, p5

    move v5, p3

    :goto_1
    if-ge v5, v4, :cond_2

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/GridOccupancy;->getCells()[[Z

    move-result-object v0

    aget-object v0, v0, v2

    aget-boolean v0, v0, v5

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_2

    :cond_0
    move v0, v3

    :goto_2
    if-nez v0, :cond_1

    move v0, v3

    goto :goto_3

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    :goto_3
    if-eqz v0, :cond_4

    aput p2, p0, v3

    aput p3, p0, v1

    return v1

    :cond_4
    return v3
.end method

.method public static c(Llf/i0;)Landroid/graphics/Point;
    .locals 2

    instance-of v0, p0, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v0, :cond_0

    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p0}, Llf/i0;->getSpanX()I

    move-result v1

    invoke-virtual {p0}, Llf/i0;->getSpanY()I

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/Point;

    const/4 p0, 0x1

    invoke-direct {v0, p0, p0}, Landroid/graphics/Point;-><init>(II)V

    :goto_0
    return-object v0
.end method


# virtual methods
.method public final d(Landroid/content/Context;Landroid/graphics/Point;Z)Ljava/util/ArrayList;
    .locals 32

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    const-string v0, "context"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v9, v6, Lpf/a;->m:Landroid/graphics/Point;

    invoke-static {v9, v8}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    iget-object v1, v6, Lpf/a;->j:Ljava/util/HashMap;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0

    :cond_0
    iget-object v10, v6, Lpf/a;->l:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    const-string v1, "originalWorkspaceItems.values"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    if-eqz p3, :cond_1

    invoke-virtual {v1}, Llf/i0;->a()Llf/i0;

    move-result-object v1

    goto :goto_1

    :cond_1
    const-string v2, "it"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_1
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    new-instance v11, Landroid/graphics/Point;

    iget v0, v9, Landroid/graphics/Point;->x:I

    iget v1, v8, Landroid/graphics/Point;->x:I

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget v1, v9, Landroid/graphics/Point;->y:I

    iget v2, v8, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-direct {v11, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    new-instance v12, Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    iget v1, v11, Landroid/graphics/Point;->x:I

    iget v2, v11, Landroid/graphics/Point;->y:I

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    const/4 v13, -0x1

    invoke-virtual {v0, v13, v13}, Landroid/graphics/Point;->offset(II)V

    invoke-direct {v12, v0}, Landroid/graphics/Point;-><init>(Landroid/graphics/Point;)V

    invoke-static {v10}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    const/16 v2, 0xa

    invoke-static {v0, v2}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    invoke-virtual {v2}, Llf/i0;->c()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-static {v1}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Le0/g;

    const/16 v2, 0x9

    invoke-direct {v1, v2, v6}, Le0/g;-><init>(ILjava/lang/Object;)V

    invoke-static {v0, v1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_3
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3f

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lcom/honeyspace/ui/common/GridOccupancy;

    iget v3, v8, Landroid/graphics/Point;->x:I

    iget v5, v8, Landroid/graphics/Point;->y:I

    invoke-direct {v2, v3, v5}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    const/16 v25, 0x0

    if-eqz v15, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    move-object/from16 v16, v15

    check-cast v16, Llf/i0;

    invoke-virtual/range {v16 .. v16}, Llf/i0;->c()I

    move-result v13

    if-ne v13, v0, :cond_4

    const/16 v25, 0x1

    :cond_4
    if-eqz v25, :cond_5

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    const/4 v13, -0x1

    goto :goto_4

    :cond_6
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move/from16 v15, v25

    move/from16 v16, v15

    move/from16 v17, v16

    move/from16 v18, v17

    :goto_5
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_f

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Llf/i0;

    move-object/from16 v20, v13

    invoke-virtual/range {v19 .. v19}, Llf/i0;->d()I

    move-result v13

    move-object/from16 v26, v14

    invoke-virtual/range {v19 .. v19}, Llf/i0;->e()I

    move-result v14

    move/from16 v27, v0

    invoke-static/range {v19 .. v19}, Lpf/a;->c(Llf/i0;)Landroid/graphics/Point;

    move-result-object v0

    move-object/from16 v28, v10

    iget v10, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    move-object/from16 v29, v4

    iget v4, v8, Landroid/graphics/Point;->x:I

    move-object/from16 v30, v1

    if-le v10, v4, :cond_7

    move v10, v4

    :cond_7
    iget v1, v8, Landroid/graphics/Point;->y:I

    if-le v0, v1, :cond_8

    move v0, v1

    :cond_8
    if-ge v13, v4, :cond_9

    if-ge v14, v1, :cond_9

    move-object/from16 v31, v2

    add-int v2, v13, v10

    if-gt v2, v4, :cond_a

    add-int v2, v14, v0

    if-gt v2, v1, :cond_a

    mul-int v2, v10, v0

    add-int/2addr v15, v2

    goto :goto_6

    :cond_9
    move-object/from16 v31, v2

    :cond_a
    :goto_6
    iget v2, v12, Landroid/graphics/Point;->x:I

    if-le v13, v2, :cond_b

    if-ge v14, v1, :cond_b

    move/from16 v19, v15

    add-int v15, v14, v0

    if-gt v15, v1, :cond_c

    mul-int v1, v10, v0

    add-int v16, v1, v16

    goto :goto_7

    :cond_b
    move/from16 v19, v15

    :cond_c
    :goto_7
    if-ge v13, v4, :cond_d

    iget v1, v12, Landroid/graphics/Point;->y:I

    if-le v14, v1, :cond_d

    add-int v1, v13, v10

    if-gt v1, v4, :cond_d

    mul-int v1, v10, v0

    add-int v17, v1, v17

    :cond_d
    if-le v13, v2, :cond_e

    iget v1, v12, Landroid/graphics/Point;->y:I

    if-le v14, v1, :cond_e

    mul-int/2addr v10, v0

    add-int v18, v10, v18

    :cond_e
    move/from16 v15, v19

    move-object/from16 v13, v20

    move-object/from16 v14, v26

    move/from16 v0, v27

    move-object/from16 v10, v28

    move-object/from16 v4, v29

    move-object/from16 v1, v30

    move-object/from16 v2, v31

    goto/16 :goto_5

    :cond_f
    move/from16 v27, v0

    move-object/from16 v30, v1

    move-object/from16 v31, v2

    move-object/from16 v29, v4

    move-object/from16 v28, v10

    move-object/from16 v26, v14

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Ljava/util/Collections;->max(Ljava/util/Collection;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x2

    const/4 v4, 0x3

    if-eqz v2, :cond_33

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    new-instance v5, Landroid/graphics/Point;

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v10

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v13

    invoke-direct {v5, v10, v13}, Landroid/graphics/Point;-><init>(II)V

    instance-of v10, v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v10, :cond_1e

    move-object v10, v2

    check-cast v10, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v13

    iget v14, v8, Landroid/graphics/Point;->x:I

    if-le v13, v14, :cond_11

    invoke-interface {v10, v14}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->setSpanX(I)V

    const/4 v13, 0x1

    if-eq v0, v13, :cond_10

    if-eq v0, v4, :cond_10

    goto :goto_9

    :cond_10
    iget v13, v5, Landroid/graphics/Point;->x:I

    iget v14, v11, Landroid/graphics/Point;->x:I

    add-int/2addr v13, v14

    iput v13, v5, Landroid/graphics/Point;->x:I

    :cond_11
    :goto_9
    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v13

    iget v14, v8, Landroid/graphics/Point;->y:I

    if-le v13, v14, :cond_13

    invoke-interface {v10, v14}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->setSpanY(I)V

    if-eq v0, v3, :cond_12

    if-eq v0, v4, :cond_12

    goto :goto_a

    :cond_12
    iget v13, v5, Landroid/graphics/Point;->y:I

    iget v14, v11, Landroid/graphics/Point;->y:I

    add-int/2addr v13, v14

    iput v13, v5, Landroid/graphics/Point;->y:I

    :cond_13
    :goto_a
    if-eqz p3, :cond_1e

    iget v13, v8, Landroid/graphics/Point;->x:I

    iget v14, v8, Landroid/graphics/Point;->y:I

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v15

    iget v3, v9, Landroid/graphics/Point;->x:I

    if-eq v15, v3, :cond_14

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v3

    iget v15, v9, Landroid/graphics/Point;->y:I

    if-ne v3, v15, :cond_1e

    :cond_14
    iget-object v3, v6, Lpf/a;->k:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v15

    if-nez v15, :cond_15

    goto/16 :goto_f

    :cond_15
    instance-of v15, v10, Llf/h0;

    if-nez v15, :cond_16

    goto/16 :goto_f

    :cond_16
    move-object v15, v10

    check-cast v15, Llf/h0;

    iget v15, v15, Llf/h0;->n:I

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v3, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    if-nez v3, :cond_17

    goto :goto_f

    :cond_17
    iget v15, v9, Landroid/graphics/Point;->x:I

    iget v4, v9, Landroid/graphics/Point;->y:I

    invoke-virtual {v3, v7, v15, v4}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->updateMaxSpan(Landroid/content/Context;II)V

    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4, v13, v14}, Landroid/graphics/Point;-><init>(II)V

    iget v15, v9, Landroid/graphics/Point;->x:I

    move-object/from16 v22, v1

    if-eq v13, v15, :cond_18

    const/4 v15, 0x1

    goto :goto_b

    :cond_18
    move/from16 v15, v25

    :goto_b
    iget v1, v9, Landroid/graphics/Point;->y:I

    if-eq v14, v1, :cond_19

    const/4 v1, 0x1

    goto :goto_c

    :cond_19
    move/from16 v1, v25

    :goto_c
    invoke-virtual {v3, v4, v15, v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->isSpanExpandPossible(Landroid/graphics/Point;ZZ)Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_10

    :cond_1a
    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanX()I

    move-result v1

    iget v4, v9, Landroid/graphics/Point;->x:I

    if-ne v1, v4, :cond_1b

    invoke-virtual {v3, v13, v4}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->canResizeWidgetHorizontally(II)Z

    move-result v1

    if-eqz v1, :cond_1b

    const/4 v1, 0x1

    goto :goto_d

    :cond_1b
    move/from16 v1, v25

    :goto_d
    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->getSpanY()I

    move-result v4

    iget v15, v9, Landroid/graphics/Point;->y:I

    if-ne v4, v15, :cond_1c

    invoke-virtual {v3, v14, v15}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->canResizeWidgetVertically(II)Z

    move-result v3

    if-eqz v3, :cond_1c

    const/4 v3, 0x1

    goto :goto_e

    :cond_1c
    move/from16 v3, v25

    :goto_e
    if-eqz v1, :cond_1d

    invoke-interface {v10, v13}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->setSpanX(I)V

    :cond_1d
    if-eqz v3, :cond_1f

    invoke-interface {v10, v14}, Lcom/honeyspace/sdk/source/entity/SpannableItem;->setSpanY(I)V

    goto :goto_10

    :cond_1e
    :goto_f
    move-object/from16 v22, v1

    :cond_1f
    :goto_10
    invoke-static {v2}, Lpf/a;->c(Llf/i0;)Landroid/graphics/Point;

    move-result-object v1

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v3

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v4

    new-instance v10, Landroid/graphics/Point;

    iget v13, v12, Landroid/graphics/Point;->x:I

    iget v14, v12, Landroid/graphics/Point;->y:I

    invoke-direct {v10, v13, v14}, Landroid/graphics/Point;-><init>(II)V

    const/4 v13, 0x1

    invoke-virtual {v10, v13, v13}, Landroid/graphics/Point;->offset(II)V

    iget v14, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget v15, v8, Landroid/graphics/Point;->x:I

    if-le v14, v15, :cond_21

    if-eq v0, v13, :cond_20

    const/4 v13, 0x3

    if-eq v0, v13, :cond_20

    goto :goto_11

    :cond_20
    iget v13, v10, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v13

    :goto_11
    move/from16 v18, v15

    goto :goto_12

    :cond_21
    move/from16 v18, v14

    :goto_12
    iget v13, v8, Landroid/graphics/Point;->y:I

    if-le v1, v13, :cond_23

    const/4 v14, 0x2

    if-eq v0, v14, :cond_22

    const/4 v1, 0x3

    if-eq v0, v1, :cond_22

    goto :goto_13

    :cond_22
    iget v1, v10, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v1

    :goto_13
    move/from16 v19, v13

    goto :goto_14

    :cond_23
    move/from16 v19, v1

    :goto_14
    const-string v1, "Wrong grid position"

    if-eqz v0, :cond_27

    const/4 v14, 0x1

    if-eq v0, v14, :cond_26

    const/4 v14, 0x2

    if-eq v0, v14, :cond_25

    const/4 v13, 0x3

    if-eq v0, v13, :cond_24

    invoke-static {v6, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_15

    :cond_24
    iget v13, v10, Landroid/graphics/Point;->x:I

    add-int/lit8 v14, v13, -0x1

    if-le v3, v14, :cond_28

    iget v10, v10, Landroid/graphics/Point;->y:I

    add-int/lit8 v14, v10, -0x1

    if-le v4, v14, :cond_28

    sub-int v16, v3, v13

    sub-int v17, v4, v10

    const/16 v20, 0x1

    move-object/from16 v15, v31

    invoke-virtual/range {v15 .. v20}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    goto :goto_15

    :cond_25
    add-int v13, v3, v18

    if-gt v13, v15, :cond_28

    iget v10, v10, Landroid/graphics/Point;->y:I

    add-int/lit8 v13, v10, -0x1

    if-le v4, v13, :cond_28

    sub-int v17, v4, v10

    const/16 v20, 0x1

    move-object/from16 v15, v31

    move/from16 v16, v3

    invoke-virtual/range {v15 .. v20}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    goto :goto_15

    :cond_26
    iget v10, v10, Landroid/graphics/Point;->x:I

    add-int/lit8 v14, v10, -0x1

    if-le v3, v14, :cond_28

    add-int v14, v4, v19

    if-gt v14, v13, :cond_28

    sub-int v16, v3, v10

    const/16 v20, 0x1

    move-object/from16 v15, v31

    move/from16 v17, v4

    invoke-virtual/range {v15 .. v20}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    goto :goto_15

    :cond_27
    add-int v10, v3, v18

    if-gt v10, v15, :cond_28

    add-int v10, v4, v19

    if-gt v10, v13, :cond_28

    const/16 v20, 0x1

    move-object/from16 v15, v31

    move/from16 v16, v3

    move/from16 v17, v4

    invoke-virtual/range {v15 .. v20}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    :cond_28
    :goto_15
    invoke-static {v2}, Lpf/a;->c(Llf/i0;)Landroid/graphics/Point;

    move-result-object v3

    if-eqz v0, :cond_2f

    const/4 v4, 0x1

    if-eq v0, v4, :cond_2d

    const/4 v4, 0x2

    if-eq v0, v4, :cond_2b

    const/4 v4, 0x3

    if-eq v0, v4, :cond_29

    invoke-static {v6, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_16

    :cond_29
    iget v1, v5, Landroid/graphics/Point;->x:I

    iget v3, v12, Landroid/graphics/Point;->x:I

    if-le v1, v3, :cond_31

    iget v3, v5, Landroid/graphics/Point;->y:I

    iget v4, v12, Landroid/graphics/Point;->y:I

    if-gt v3, v4, :cond_2a

    goto :goto_17

    :cond_2a
    iget v4, v11, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v4

    iput v1, v5, Landroid/graphics/Point;->x:I

    iget v1, v11, Landroid/graphics/Point;->y:I

    sub-int/2addr v3, v1

    iput v3, v5, Landroid/graphics/Point;->y:I

    goto :goto_16

    :cond_2b
    iget v1, v5, Landroid/graphics/Point;->x:I

    iget v3, v3, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v3

    iget v3, v8, Landroid/graphics/Point;->x:I

    if-gt v1, v3, :cond_31

    iget v1, v5, Landroid/graphics/Point;->y:I

    iget v3, v12, Landroid/graphics/Point;->y:I

    if-gt v1, v3, :cond_2c

    goto :goto_17

    :cond_2c
    iget v3, v11, Landroid/graphics/Point;->y:I

    sub-int/2addr v1, v3

    iput v1, v5, Landroid/graphics/Point;->y:I

    goto :goto_16

    :cond_2d
    iget v1, v5, Landroid/graphics/Point;->x:I

    iget v4, v12, Landroid/graphics/Point;->x:I

    if-le v1, v4, :cond_31

    iget v4, v5, Landroid/graphics/Point;->y:I

    iget v3, v3, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v3

    iget v3, v8, Landroid/graphics/Point;->y:I

    if-le v4, v3, :cond_2e

    goto :goto_17

    :cond_2e
    iget v3, v11, Landroid/graphics/Point;->x:I

    sub-int/2addr v1, v3

    iput v1, v5, Landroid/graphics/Point;->x:I

    goto :goto_16

    :cond_2f
    iget v1, v5, Landroid/graphics/Point;->x:I

    iget v4, v3, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v4

    iget v4, v8, Landroid/graphics/Point;->x:I

    if-gt v1, v4, :cond_31

    iget v1, v5, Landroid/graphics/Point;->y:I

    iget v3, v3, Landroid/graphics/Point;->y:I

    add-int/2addr v1, v3

    iget v3, v8, Landroid/graphics/Point;->y:I

    if-le v1, v3, :cond_30

    goto :goto_17

    :cond_30
    :goto_16
    move/from16 v1, v25

    goto :goto_18

    :cond_31
    :goto_17
    const/4 v1, 0x1

    :goto_18
    if-eqz v1, :cond_32

    move-object/from16 v1, v30

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_32
    move-object/from16 v1, v30

    iget v3, v5, Landroid/graphics/Point;->x:I

    invoke-virtual {v2, v3}, Llf/i0;->g(I)V

    iget v3, v5, Landroid/graphics/Point;->y:I

    invoke-virtual {v2, v3}, Llf/i0;->h(I)V

    :goto_19
    move-object/from16 v30, v1

    move-object/from16 v1, v22

    goto/16 :goto_8

    :cond_33
    move-object/from16 v1, v30

    const/4 v2, -0x1

    if-eq v0, v2, :cond_3d

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_34

    move-object/from16 v10, v28

    move-object/from16 v4, v29

    goto/16 :goto_1f

    :cond_34
    if-eqz v0, :cond_38

    const/4 v2, 0x1

    if-eq v0, v2, :cond_37

    const/4 v2, 0x2

    if-eq v0, v2, :cond_36

    const/4 v2, 0x3

    if-eq v0, v2, :cond_35

    goto :goto_1a

    :cond_35
    iget-object v0, v6, Lpf/a;->p:Lv0/a;

    invoke-static {v1, v0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    goto :goto_1a

    :cond_36
    iget-object v0, v6, Lpf/a;->q:Lv0/a;

    invoke-static {v1, v0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    goto :goto_1a

    :cond_37
    iget-object v0, v6, Lpf/a;->n:Lv0/a;

    invoke-static {v1, v0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    goto :goto_1a

    :cond_38
    iget-object v0, v6, Lpf/a;->o:Lv0/a;

    invoke-static {v1, v0}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    :goto_1a
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Llf/i0;

    const/4 v3, 0x2

    new-array v4, v3, [I

    invoke-static {v2}, Lpf/a;->c(Llf/i0;)Landroid/graphics/Point;

    move-result-object v5

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v17

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v18

    iget v10, v8, Landroid/graphics/Point;->x:I

    iget v13, v8, Landroid/graphics/Point;->y:I

    iget v14, v5, Landroid/graphics/Point;->x:I

    iget v15, v5, Landroid/graphics/Point;->y:I

    iget v3, v11, Landroid/graphics/Point;->x:I

    move-object/from16 v30, v0

    iget v0, v11, Landroid/graphics/Point;->y:I

    move/from16 v22, v15

    move-object v15, v4

    move-object/from16 v16, v31

    move/from16 v19, v10

    move/from16 v20, v13

    move/from16 v21, v14

    move/from16 v23, v3

    move/from16 v24, v0

    invoke-static/range {v15 .. v24}, Lpf/a;->a([ILcom/honeyspace/ui/common/GridOccupancy;IIIIIIII)V

    aget v0, v4, v25

    const/4 v3, -0x1

    if-eq v0, v3, :cond_39

    const/4 v10, 0x1

    aget v13, v4, v10

    if-eq v13, v3, :cond_39

    invoke-virtual {v2, v0}, Llf/i0;->g(I)V

    aget v0, v4, v10

    invoke-virtual {v2, v0}, Llf/i0;->h(I)V

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v16

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v17

    iget v0, v5, Landroid/graphics/Point;->x:I

    iget v2, v5, Landroid/graphics/Point;->y:I

    const/16 v20, 0x1

    move-object/from16 v15, v31

    move/from16 v18, v0

    move/from16 v19, v2

    invoke-virtual/range {v15 .. v20}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    move-object/from16 v4, v29

    goto :goto_1c

    :cond_39
    move-object/from16 v4, v29

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1c
    move-object/from16 v29, v4

    move-object/from16 v0, v30

    goto :goto_1b

    :cond_3a
    move-object/from16 v4, v29

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    move-object/from16 v10, v28

    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    const/4 v13, -0x1

    if-ne v2, v13, :cond_3b

    const-string v1, "outside item\'s index is not found"

    invoke-static {v6, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1e

    :cond_3b
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v10, v2, v1}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :goto_1e
    move-object/from16 v28, v10

    goto :goto_1d

    :cond_3c
    move-object/from16 v10, v28

    :goto_1f
    const/4 v13, -0x1

    goto :goto_20

    :cond_3d
    move v13, v2

    move-object/from16 v10, v28

    move-object/from16 v4, v29

    :goto_20
    iget-object v0, v6, Lpf/a;->e:Lmf/b;

    move/from16 v1, v27

    invoke-static {v0, v1}, Lt5/f;->s(Lmf/b;I)I

    move-result v0

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_3e

    goto :goto_21

    :cond_3e
    const/4 v1, 0x1

    add-int/2addr v1, v0

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object v3, v11

    move/from16 v5, p3

    invoke-virtual/range {v0 .. v5}, Lpf/a;->f(ILandroid/graphics/Point;Landroid/graphics/Point;Ljava/util/ArrayList;Z)I

    :goto_21
    move-object/from16 v14, v26

    goto/16 :goto_3

    :cond_3f
    return-object v10
.end method

.method public final e()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lpf/a;->j:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    iget-object p0, p0, Lpf/a;->k:Ljava/util/HashMap;

    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result p0

    const-string v1, "items.count = "

    const-string v2, ", widgetInfo.count = "

    invoke-static {v1, v0, v2, p0}, Landroid/support/v4/media/e;->m(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final f(ILandroid/graphics/Point;Landroid/graphics/Point;Ljava/util/ArrayList;Z)I
    .locals 26

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    iget-object v4, v0, Lpf/a;->e:Lmf/b;

    if-eqz p5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Insert page rank : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " for grid change"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v5, "for grid change"

    move-object v6, v4

    check-cast v6, Ljf/q;

    invoke-virtual {v6, v1, v5}, Ljf/q;->w(ILjava/lang/String;)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    :cond_0
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v15, Lcom/honeyspace/ui/common/GridOccupancy;

    iget v6, v2, Landroid/graphics/Point;->x:I

    iget v7, v2, Landroid/graphics/Point;->y:I

    invoke-direct {v15, v6, v7}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x1

    move/from16 v6, v17

    move v7, v6

    move/from16 v8, v18

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v14, v9

    check-cast v14, Llf/i0;

    const-string v9, "item"

    invoke-static {v14, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v14}, Lpf/a;->c(Llf/i0;)Landroid/graphics/Point;

    move-result-object v13

    invoke-static {v4, v1}, Lt5/f;->r(Lmf/b;I)I

    move-result v9

    invoke-virtual {v14, v9}, Llf/i0;->f(I)V

    iget v12, v13, Landroid/graphics/Point;->x:I

    add-int v9, v6, v12

    iget v10, v2, Landroid/graphics/Point;->x:I

    if-le v9, v10, :cond_1

    add-int/2addr v7, v8

    move/from16 v20, v7

    move/from16 v19, v17

    goto :goto_1

    :cond_1
    move/from16 v19, v6

    move/from16 v20, v7

    :goto_1
    iget v11, v13, Landroid/graphics/Point;->y:I

    add-int v6, v20, v11

    iget v9, v2, Landroid/graphics/Point;->y:I

    if-le v6, v9, :cond_2

    invoke-virtual {v5, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v6, v19

    move/from16 v7, v20

    goto :goto_0

    :cond_2
    const/4 v6, 0x2

    new-array v8, v6, [I

    iget v7, v3, Landroid/graphics/Point;->x:I

    iget v6, v3, Landroid/graphics/Point;->y:I

    move/from16 v21, v6

    move-object v6, v8

    move/from16 v22, v7

    move-object v7, v15

    move-object/from16 v23, v8

    move/from16 v8, v19

    move/from16 v24, v9

    move/from16 v9, v20

    move/from16 v25, v11

    move/from16 v11, v24

    move-object v0, v13

    move/from16 v13, v25

    move-object v2, v14

    move/from16 v14, v22

    move-object/from16 v22, v15

    move/from16 v15, v21

    invoke-static/range {v6 .. v15}, Lpf/a;->a([ILcom/honeyspace/ui/common/GridOccupancy;IIIIIIII)V

    aget v6, v23, v17

    const/4 v7, -0x1

    if-eq v6, v7, :cond_3

    aget v8, v23, v18

    if-eq v8, v7, :cond_3

    invoke-virtual {v2, v6}, Llf/i0;->g(I)V

    aget v6, v23, v18

    invoke-virtual {v2, v6}, Llf/i0;->h(I)V

    invoke-virtual {v2}, Llf/i0;->d()I

    move-result v7

    invoke-virtual {v2}, Llf/i0;->e()I

    move-result v8

    iget v9, v0, Landroid/graphics/Point;->x:I

    iget v10, v0, Landroid/graphics/Point;->y:I

    const/4 v11, 0x1

    move-object/from16 v6, v22

    invoke-virtual/range {v6 .. v11}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    :cond_3
    iget v2, v0, Landroid/graphics/Point;->x:I

    add-int v6, v19, v2

    iget v8, v0, Landroid/graphics/Point;->y:I

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move/from16 v7, v20

    move-object/from16 v15, v22

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_5

    add-int/lit8 v1, v1, 0x1

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object v4, v5

    move/from16 v5, p5

    invoke-virtual/range {v0 .. v5}, Lpf/a;->f(ILandroid/graphics/Point;Landroid/graphics/Point;Ljava/util/ArrayList;Z)I

    move-result v0

    goto :goto_2

    :cond_5
    move v0, v1

    :goto_2
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lpf/a;->h:Ljava/lang/String;

    return-object p0
.end method
