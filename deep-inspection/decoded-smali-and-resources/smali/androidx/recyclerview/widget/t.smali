.class public final Landroidx/recyclerview/widget/t;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Z

.field public final d:Ljava/lang/Object;

.field public final e:Ljava/io/Serializable;

.field public final f:Ljava/lang/Object;

.field public final g:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 11

    const-string v5, "context"

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "deviceType"

    invoke-static {p2, v5}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    const-string v5, "coverSyncHelper"

    invoke-static {p3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "taskbarUtil"

    invoke-static {p4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Landroidx/recyclerview/widget/t;->d:Ljava/lang/Object;

    .line 3
    new-instance v5, Lhc/c;

    const/4 v6, 0x7

    invoke-direct {v5, v6, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v5

    iput-object v5, p0, Landroidx/recyclerview/widget/t;->e:Ljava/io/Serializable;

    .line 4
    move-object v6, v5

    check-cast v6, Lmm/d;

    invoke-interface {v6}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 5
    invoke-virtual {v6}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v6

    iput v6, p0, Landroidx/recyclerview/widget/t;->a:I

    .line 6
    move-object v7, v5

    check-cast v7, Lmm/d;

    invoke-interface {v7}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 7
    invoke-virtual {v7}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v7

    .line 8
    move-object v8, v5

    check-cast v8, Lmm/d;

    invoke-interface {v8}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 9
    invoke-virtual {v8}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->left:I

    sub-int/2addr v7, v8

    iput v7, p0, Landroidx/recyclerview/widget/t;->b:I

    .line 10
    check-cast v5, Lmm/d;

    invoke-interface {v5}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/common/ui/window/WindowBounds;

    .line 11
    invoke-virtual {v5}, Lcom/honeyspace/common/ui/window/WindowBounds;->getSystemInsets()Landroid/graphics/Insets;

    move-result-object v5

    iput-object v5, p0, Landroidx/recyclerview/widget/t;->f:Ljava/lang/Object;

    .line 12
    iget v8, v5, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p4, p1}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result v4

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-lt v8, v4, :cond_0

    move v8, v10

    goto :goto_0

    :cond_0
    move v8, v9

    :goto_0
    iput-boolean v8, p0, Landroidx/recyclerview/widget/t;->c:Z

    if-eqz p2, :cond_8

    add-int/lit8 v1, p2, -0x1

    const/4 v4, 0x2

    if-eqz v1, :cond_7

    if-eq v1, v10, :cond_2

    if-ne v1, v4, :cond_1

    .line 13
    new-instance v9, Lmc/a;

    .line 14
    iget v1, v5, Landroid/graphics/Insets;->bottom:I

    sub-int v4, v6, v1

    const/4 v6, 0x3

    move-object v1, v9

    move-object v2, p1

    move v3, v7

    move v5, v8

    .line 15
    invoke-direct/range {v1 .. v6}, Lmc/a;-><init>(Landroid/content/Context;IIZI)V

    goto :goto_1

    :cond_1
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    .line 16
    :cond_2
    invoke-virtual {p3, v10}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay(Z)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    sget-object v5, Lmc/c;->a:[I

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v1, v5, v1

    if-eq v1, v10, :cond_6

    if-ne v1, v4, :cond_5

    .line 17
    invoke-virtual {p3}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v1

    if-ne v1, v10, :cond_3

    .line 18
    new-instance v9, Lmc/a;

    const/4 v10, 0x1

    move-object v1, v9

    move-object v2, p1

    move v3, v7

    move v4, v6

    move v5, v8

    move v6, v10

    invoke-direct/range {v1 .. v6}, Lmc/a;-><init>(Landroid/content/Context;IIZI)V

    goto :goto_1

    :cond_3
    if-nez v1, :cond_4

    .line 19
    new-instance v1, Lmc/a;

    invoke-direct {v1, v7, p1, v6, v9}, Lmc/a;-><init>(ILandroid/content/Context;II)V

    move-object v9, v1

    goto :goto_1

    :cond_4
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    :cond_5
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0

    .line 20
    :cond_6
    new-instance v9, Lmc/a;

    const/4 v10, 0x1

    move-object v1, v9

    move-object v2, p1

    move v3, v7

    move v4, v6

    move v5, v8

    move v6, v10

    invoke-direct/range {v1 .. v6}, Lmc/a;-><init>(Landroid/content/Context;IIZI)V

    goto :goto_1

    .line 21
    :cond_7
    new-instance v9, Lmc/a;

    invoke-direct {v9, v7, p1, v6, v4}, Lmc/a;-><init>(ILandroid/content/Context;II)V

    .line 22
    :goto_1
    iput-object v9, p0, Landroidx/recyclerview/widget/t;->g:Ljava/lang/Object;

    return-void

    :cond_8
    const/4 v0, 0x0

    throw v0
.end method

.method public constructor <init>(Lzn/a;Ljava/util/ArrayList;[I[I)V
    .locals 11

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    iput-object p2, p0, Landroidx/recyclerview/widget/t;->d:Ljava/lang/Object;

    .line 25
    iput-object p3, p0, Landroidx/recyclerview/widget/t;->e:Ljava/io/Serializable;

    .line 26
    iput-object p4, p0, Landroidx/recyclerview/widget/t;->f:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 27
    invoke-static {p3, v0}, Ljava/util/Arrays;->fill([II)V

    .line 28
    invoke-static {p4, v0}, Ljava/util/Arrays;->fill([II)V

    .line 29
    iput-object p1, p0, Landroidx/recyclerview/widget/t;->g:Ljava/lang/Object;

    .line 30
    invoke-virtual {p1}, Lzn/a;->x()I

    move-result p3

    iput p3, p0, Landroidx/recyclerview/widget/t;->a:I

    .line 31
    invoke-virtual {p1}, Lzn/a;->w()I

    move-result p1

    iput p1, p0, Landroidx/recyclerview/widget/t;->b:I

    const/4 p4, 0x1

    .line 32
    iput-boolean p4, p0, Landroidx/recyclerview/widget/t;->c:Z

    .line 33
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/s;

    :goto_0
    if-eqz v1, :cond_1

    .line 34
    iget v2, v1, Landroidx/recyclerview/widget/s;->a:I

    if-nez v2, :cond_1

    iget v1, v1, Landroidx/recyclerview/widget/s;->b:I

    if-eqz v1, :cond_2

    .line 35
    :cond_1
    new-instance v1, Landroidx/recyclerview/widget/s;

    invoke-direct {v1, v0, v0, v0}, Landroidx/recyclerview/widget/s;-><init>(III)V

    invoke-interface {p2, v0, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 36
    :cond_2
    new-instance v1, Landroidx/recyclerview/widget/s;

    invoke-direct {v1, p3, p1, v0}, Landroidx/recyclerview/widget/s;-><init>(III)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    iget-object v1, p0, Landroidx/recyclerview/widget/t;->g:Ljava/lang/Object;

    iget-object v2, p0, Landroidx/recyclerview/widget/t;->f:Ljava/lang/Object;

    iget-object v3, p0, Landroidx/recyclerview/widget/t;->e:Ljava/io/Serializable;

    if-eqz p3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroidx/recyclerview/widget/s;

    move v4, v0

    .line 38
    :goto_1
    iget v5, p3, Landroidx/recyclerview/widget/s;->c:I

    if-ge v4, v5, :cond_3

    .line 39
    iget v5, p3, Landroidx/recyclerview/widget/s;->a:I

    add-int/2addr v5, v4

    .line 40
    iget v6, p3, Landroidx/recyclerview/widget/s;->b:I

    add-int/2addr v6, v4

    .line 41
    move-object v7, v1

    check-cast v7, Lzn/a;

    invoke-virtual {v7, v5, v6}, Lzn/a;->c(II)Z

    move-result v7

    if-eqz v7, :cond_4

    move v7, p4

    goto :goto_2

    :cond_4
    const/4 v7, 0x2

    .line 42
    :goto_2
    move-object v8, v3

    check-cast v8, [I

    shl-int/lit8 v9, v6, 0x4

    or-int/2addr v9, v7

    aput v9, v8, v5

    .line 43
    move-object v8, v2

    check-cast v8, [I

    shl-int/lit8 v5, v5, 0x4

    or-int/2addr v5, v7

    aput v5, v8, v6

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 44
    :cond_5
    iget-boolean p0, p0, Landroidx/recyclerview/widget/t;->c:Z

    if-eqz p0, :cond_b

    .line 45
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move p1, v0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroidx/recyclerview/widget/s;

    .line 46
    :goto_4
    iget p4, p3, Landroidx/recyclerview/widget/s;->a:I

    if-ge p1, p4, :cond_a

    .line 47
    move-object p4, v3

    check-cast p4, [I

    aget v4, p4, p1

    if-nez v4, :cond_9

    .line 48
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v4

    move v5, v0

    move v6, v5

    :goto_5
    if-ge v5, v4, :cond_9

    .line 49
    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/recyclerview/widget/s;

    .line 50
    :goto_6
    iget v8, v7, Landroidx/recyclerview/widget/s;->b:I

    if-ge v6, v8, :cond_8

    .line 51
    move-object v8, v2

    check-cast v8, [I

    aget v9, v8, v6

    if-nez v9, :cond_7

    .line 52
    move-object v9, v1

    check-cast v9, Lzn/a;

    invoke-virtual {v9, p1, v6}, Lzn/a;->d(II)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 53
    invoke-virtual {v9, p1, v6}, Lzn/a;->c(II)Z

    move-result v4

    if-eqz v4, :cond_6

    const/16 v4, 0x8

    goto :goto_7

    :cond_6
    const/4 v4, 0x4

    :goto_7
    shl-int/lit8 v5, v6, 0x4

    or-int/2addr v5, v4

    .line 54
    aput v5, p4, p1

    shl-int/lit8 p4, p1, 0x4

    or-int/2addr p4, v4

    .line 55
    aput p4, v8, v6

    goto :goto_8

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_6

    .line 56
    :cond_8
    iget v6, v7, Landroidx/recyclerview/widget/s;->c:I

    add-int/2addr v6, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    :cond_9
    :goto_8
    add-int/lit8 p1, p1, 0x1

    goto :goto_4

    .line 57
    :cond_a
    iget p1, p3, Landroidx/recyclerview/widget/s;->c:I

    add-int/2addr p1, p4

    goto :goto_3

    :cond_b
    return-void
.end method

.method public static b(Ljava/util/ArrayDeque;IZ)Landroidx/recyclerview/widget/u;
    .locals 2

    invoke-virtual {p0}, Ljava/util/ArrayDeque;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/u;

    iget v1, v0, Landroidx/recyclerview/widget/u;->a:I

    if-ne v1, p1, :cond_0

    iget-boolean v1, v0, Landroidx/recyclerview/widget/u;->c:Z

    if-ne v1, p2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->remove()V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/u;

    if-eqz p2, :cond_2

    iget v1, p1, Landroidx/recyclerview/widget/u;->b:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p1, Landroidx/recyclerview/widget/u;->b:I

    goto :goto_0

    :cond_2
    iget v1, p1, Landroidx/recyclerview/widget/u;->b:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p1, Landroidx/recyclerview/widget/u;->b:I

    goto :goto_0

    :cond_3
    return-object v0
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/x0;)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Landroidx/recyclerview/widget/h;

    if-eqz v2, :cond_0

    check-cast v1, Landroidx/recyclerview/widget/h;

    goto :goto_0

    :cond_0
    new-instance v2, Landroidx/recyclerview/widget/h;

    invoke-direct {v2, v1}, Landroidx/recyclerview/widget/h;-><init>(Landroidx/recyclerview/widget/x0;)V

    move-object v1, v2

    :goto_0
    new-instance v2, Ljava/util/ArrayDeque;

    invoke-direct {v2}, Ljava/util/ArrayDeque;-><init>()V

    iget-object v3, v0, Landroidx/recyclerview/widget/t;->d:Ljava/lang/Object;

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    sub-int/2addr v4, v5

    iget v6, v0, Landroidx/recyclerview/widget/t;->a:I

    iget v7, v0, Landroidx/recyclerview/widget/t;->b:I

    move v8, v7

    move v7, v6

    :goto_1
    if-ltz v4, :cond_b

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/recyclerview/widget/s;

    iget v10, v9, Landroidx/recyclerview/widget/s;->a:I

    iget v11, v9, Landroidx/recyclerview/widget/s;->c:I

    add-int/2addr v10, v11

    iget v12, v9, Landroidx/recyclerview/widget/s;->b:I

    add-int v13, v11, v12

    :goto_2
    const/4 v14, 0x0

    iget-object v15, v0, Landroidx/recyclerview/widget/t;->e:Ljava/io/Serializable;

    iget-object v5, v0, Landroidx/recyclerview/widget/t;->g:Ljava/lang/Object;

    if-le v7, v10, :cond_4

    add-int/lit8 v7, v7, -0x1

    check-cast v15, [I

    aget v15, v15, v7

    and-int/lit8 v16, v15, 0xc

    if-eqz v16, :cond_2

    move-object/from16 v16, v3

    shr-int/lit8 v3, v15, 0x4

    invoke-static {v2, v3, v14}, Landroidx/recyclerview/widget/t;->b(Ljava/util/ArrayDeque;IZ)Landroidx/recyclerview/widget/u;

    move-result-object v14

    if-eqz v14, :cond_1

    iget v14, v14, Landroidx/recyclerview/widget/u;->b:I

    sub-int v14, v6, v14

    move/from16 v17, v8

    const/4 v8, 0x1

    sub-int/2addr v14, v8

    invoke-virtual {v1, v7, v14}, Landroidx/recyclerview/widget/h;->c(II)V

    and-int/lit8 v15, v15, 0x4

    if-eqz v15, :cond_3

    check-cast v5, Lzn/a;

    invoke-virtual {v5, v7, v3}, Lzn/a;->s(II)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v14, v8, v3}, Landroidx/recyclerview/widget/h;->p(IILjava/lang/Object;)V

    goto :goto_3

    :cond_1
    move/from16 v17, v8

    const/4 v8, 0x1

    new-instance v3, Landroidx/recyclerview/widget/u;

    sub-int v5, v6, v7

    sub-int/2addr v5, v8

    invoke-direct {v3, v7, v5, v8}, Landroidx/recyclerview/widget/u;-><init>(IIZ)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_2
    move-object/from16 v16, v3

    move/from16 v17, v8

    const/4 v8, 0x1

    invoke-virtual {v1, v7, v8}, Landroidx/recyclerview/widget/h;->n(II)V

    add-int/lit8 v6, v6, -0x1

    :cond_3
    :goto_3
    move-object/from16 v3, v16

    move/from16 v8, v17

    const/4 v5, 0x1

    goto :goto_2

    :cond_4
    move-object/from16 v16, v3

    move/from16 v17, v8

    :goto_4
    if-le v8, v13, :cond_8

    add-int/lit8 v8, v8, -0x1

    iget-object v3, v0, Landroidx/recyclerview/widget/t;->f:Ljava/lang/Object;

    check-cast v3, [I

    aget v3, v3, v8

    and-int/lit8 v10, v3, 0xc

    if-eqz v10, :cond_6

    shr-int/lit8 v10, v3, 0x4

    const/4 v14, 0x1

    invoke-static {v2, v10, v14}, Landroidx/recyclerview/widget/t;->b(Ljava/util/ArrayDeque;IZ)Landroidx/recyclerview/widget/u;

    move-result-object v0

    if-nez v0, :cond_5

    new-instance v0, Landroidx/recyclerview/widget/u;

    sub-int v3, v6, v7

    const/4 v10, 0x0

    invoke-direct {v0, v8, v3, v10}, Landroidx/recyclerview/widget/u;-><init>(IIZ)V

    invoke-virtual {v2, v0}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    move/from16 v17, v10

    goto :goto_5

    :cond_5
    const/16 v17, 0x0

    iget v0, v0, Landroidx/recyclerview/widget/u;->b:I

    sub-int v0, v6, v0

    sub-int/2addr v0, v14

    invoke-virtual {v1, v0, v7}, Landroidx/recyclerview/widget/h;->c(II)V

    and-int/lit8 v0, v3, 0x4

    if-eqz v0, :cond_7

    move-object v0, v5

    check-cast v0, Lzn/a;

    invoke-virtual {v0, v10, v8}, Lzn/a;->s(II)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v7, v14, v0}, Landroidx/recyclerview/widget/h;->p(IILjava/lang/Object;)V

    goto :goto_5

    :cond_6
    move/from16 v17, v14

    const/4 v14, 0x1

    invoke-virtual {v1, v7, v14}, Landroidx/recyclerview/widget/h;->i(II)V

    add-int/lit8 v6, v6, 0x1

    :cond_7
    :goto_5
    move-object/from16 v0, p0

    move/from16 v14, v17

    goto :goto_4

    :cond_8
    move/from16 v17, v14

    iget v7, v9, Landroidx/recyclerview/widget/s;->a:I

    move v0, v7

    move v3, v12

    :goto_6
    if-ge v14, v11, :cond_a

    move-object v8, v15

    check-cast v8, [I

    aget v8, v8, v0

    and-int/lit8 v8, v8, 0xf

    const/4 v9, 0x2

    if-ne v8, v9, :cond_9

    move-object v8, v5

    check-cast v8, Lzn/a;

    invoke-virtual {v8, v0, v3}, Lzn/a;->s(II)Ljava/lang/Object;

    move-result-object v8

    const/4 v9, 0x1

    invoke-virtual {v1, v0, v9, v8}, Landroidx/recyclerview/widget/h;->p(IILjava/lang/Object;)V

    goto :goto_7

    :cond_9
    const/4 v9, 0x1

    :goto_7
    add-int/lit8 v0, v0, 0x1

    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v14, v14, 0x1

    goto :goto_6

    :cond_a
    const/4 v9, 0x1

    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, p0

    move v5, v9

    move v8, v12

    move-object/from16 v3, v16

    goto/16 :goto_1

    :cond_b
    invoke-virtual {v1}, Landroidx/recyclerview/widget/h;->a()V

    return-void
.end method
