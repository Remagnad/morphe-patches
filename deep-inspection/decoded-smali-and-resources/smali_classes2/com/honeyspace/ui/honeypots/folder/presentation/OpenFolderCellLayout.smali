.class public final Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;
.super Lcom/honeyspace/ui/common/CellLayout;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnDragListener;


# static fields
.field public static final synthetic p:I


# instance fields
.field public final e:Ljava/lang/String;

.field public h:Lkotlinx/coroutines/Job;

.field public i:I

.field public final j:Leb/w1;

.field public k:Lbb/i;

.field public final l:Lcom/honeyspace/common/ui/LongLongClickOperator;

.field public m:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

.field public n:Lum/a;

.field public o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "OpenFolderCellLayout"

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->e:Ljava/lang/String;

    const/4 p2, -0x1

    iput p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i:I

    new-instance p2, Leb/w1;

    invoke-direct {p2, p1}, Leb/w1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->j:Leb/w1;

    new-instance p1, Lcom/honeyspace/common/ui/LongLongClickOperator;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/honeyspace/common/ui/LongLongClickOperator;-><init>(Lkotlinx/coroutines/CoroutineScope;)V

    new-instance p2, Lr9/b;

    const/16 v0, 0xe

    invoke-direct {p2, v0, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p1, p2}, Lcom/honeyspace/common/ui/LongLongClickOperator;->setLongLongClickListener(Lum/a;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->l:Lcom/honeyspace/common/ui/LongLongClickOperator;

    sget-object p1, Lf9/y1;->t:Lf9/y1;

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->n:Lum/a;

    invoke-virtual {p0, p0}, Landroid/view/View;->setOnDragListener(Landroid/view/View$OnDragListener;)V

    return-void
.end method

.method private final getMaxItemCountPerPage()I
    .locals 1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result p0

    mul-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/common/drag/DragInfo;IFFZ)Lmm/n;
    .locals 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v2, :cond_2f

    iget-object v3, v2, Lbb/i;->h:Lhb/i0;

    if-eqz v3, :cond_2f

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->getMaxItemCountPerPage()I

    move-result v4

    iget-object v2, v2, Lbb/i;->j:Ljava/lang/Integer;

    const/4 v5, 0x1

    iget-object v6, v3, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v7

    mul-int/2addr v7, v4

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    add-int/2addr v8, v5

    mul-int/2addr v4, v8

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-lez v2, :cond_c

    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_c

    if-ne v7, v1, :cond_c

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v2, v9}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v9}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lcb/n;

    invoke-virtual {v8}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v11}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v14

    invoke-interface {v14}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v14

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v13

    if-ne v14, v13, :cond_4

    move v13, v5

    goto :goto_2

    :cond_4
    const/4 v13, 0x0

    :goto_2
    if-eqz v13, :cond_3

    move v11, v5

    goto :goto_4

    :cond_5
    :goto_3
    const/4 v11, 0x0

    :goto_4
    if-nez v11, :cond_1

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_6
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_7

    const/4 v2, -0x1

    goto :goto_6

    :cond_7
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcb/n;

    invoke-virtual {v8}, Lcb/n;->e()I

    move-result v8

    :cond_8
    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcb/n;

    invoke-virtual {v9}, Lcb/n;->e()I

    move-result v9

    if-ge v8, v9, :cond_8

    move v8, v9

    goto :goto_5

    :cond_9
    move v2, v8

    :goto_6
    add-int/2addr v2, v5

    if-eq v2, v1, :cond_c

    move v1, v2

    goto :goto_7

    :cond_a
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_b
    const/4 v7, 0x0

    :cond_c
    :goto_7
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getFromType()Lcom/honeyspace/ui/common/drag/DragType;

    move-result-object v2

    sget-object v8, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v2, v8}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result v8

    if-nez v8, :cond_f

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v8}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v8

    if-nez v8, :cond_f

    sget-object v8, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v2, v8}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/ui/common/drag/OtherType;)Z

    move-result v8

    if-nez v8, :cond_f

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->RUNNINGTASKS:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v8}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v8

    if-nez v8, :cond_f

    iget-object v8, v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v8, :cond_d

    iget-object v8, v8, Lbb/i;->h:Lhb/i0;

    if-eqz v8, :cond_d

    invoke-virtual {v8}, Lhb/i0;->P0()Z

    move-result v8

    if-ne v8, v5, :cond_d

    move v8, v5

    goto :goto_8

    :cond_d
    const/4 v8, 0x0

    :goto_8
    if-eqz v8, :cond_e

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v8}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v8

    if-nez v8, :cond_f

    sget-object v8, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    invoke-virtual {v2, v8}, Lcom/honeyspace/ui/common/drag/DragType;->from(Lcom/honeyspace/sdk/HoneyState;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_9

    :cond_e
    const/4 v5, 0x0

    :cond_f
    :goto_9
    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v9

    const-string v10, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v9, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v3}, Lhb/i0;->F()Z

    move-result v11

    if-nez v11, :cond_14

    invoke-virtual {v3, v6}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object v11

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_10
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_12

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lcb/n;

    invoke-virtual {v13}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v13

    invoke-interface {v13}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v13

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v14

    if-ne v13, v14, :cond_11

    const/4 v13, 0x1

    goto :goto_b

    :cond_11
    const/4 v13, 0x0

    :goto_b
    if-eqz v13, :cond_10

    goto :goto_c

    :cond_12
    const/4 v12, 0x0

    :goto_c
    check-cast v12, Lcb/n;

    if-eqz v12, :cond_13

    invoke-virtual {v3, v12}, Lhb/i0;->X0(Lcb/n;)V

    :cond_13
    move-object/from16 p2, v2

    goto/16 :goto_11

    :cond_14
    invoke-virtual {v3, v9}, Lhb/i0;->J0(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v11

    const-string v12, " item: "

    const-string v13, " "

    if-eqz v11, :cond_19

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_d
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_17

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lcb/n;

    invoke-virtual {v15}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v15

    invoke-interface {v15}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v15

    move-object/from16 p2, v2

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    if-ne v15, v2, :cond_15

    const/4 v2, 0x1

    goto :goto_e

    :cond_15
    const/4 v2, 0x0

    :goto_e
    if-eqz v2, :cond_16

    goto :goto_f

    :cond_16
    move-object/from16 v2, p2

    goto :goto_d

    :cond_17
    move-object/from16 p2, v2

    const/4 v14, 0x0

    :goto_f
    check-cast v14, Lcb/n;

    if-eqz v14, :cond_1b

    invoke-virtual {v14}, Lcb/n;->e()I

    move-result v2

    if-eq v2, v1, :cond_18

    invoke-virtual {v3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "addDropItem to "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v14, v1}, Lcb/n;->i(I)V

    invoke-virtual {v3}, Lhb/i0;->R()Ldb/a;

    move-result-object v2

    iget v9, v3, Lhb/i0;->i:I

    invoke-interface {v2, v14, v9}, Ldb/a;->b(Lcb/n;I)V

    :cond_18
    invoke-virtual {v3, v14}, Lhb/i0;->X0(Lcb/n;)V

    goto :goto_11

    :cond_19
    move-object/from16 p2, v2

    invoke-virtual {v3}, Lhb/i0;->P0()Z

    move-result v2

    invoke-virtual {v3, v1, v9, v2, v5}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v2

    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v9

    invoke-virtual {v3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v11

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "addDropItem from external to "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v5, :cond_1a

    invoke-virtual {v3}, Lhb/i0;->R()Ldb/a;

    move-result-object v9

    iget v11, v3, Lhb/i0;->i:I

    invoke-interface {v9, v2, v11}, Ldb/a;->g(Lcb/n;I)V

    goto :goto_10

    :cond_1a
    invoke-virtual {v3}, Lhb/i0;->R()Ldb/a;

    move-result-object v9

    iget v11, v3, Lhb/i0;->i:I

    invoke-interface {v9, v2, v11}, Ldb/a;->b(Lcb/n;I)V

    :goto_10
    invoke-virtual {v3, v2}, Lhb/i0;->X0(Lcb/n;)V

    :cond_1b
    :goto_11
    if-lt v1, v7, :cond_2a

    if-ge v1, v4, :cond_2a

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const-string v9, "null cannot be cast to non-null type android.view.View"

    invoke-static {v2, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/view/View;

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h(Landroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_2a

    if-nez p5, :cond_1c

    goto/16 :goto_1d

    :cond_1c
    invoke-virtual {v3}, Lhb/i0;->F()Z

    move-result v2

    if-eqz v2, :cond_1d

    add-int/lit8 v2, v1, 0x1

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->getMaxItemCountPerPage()I

    move-result v9

    rem-int/2addr v1, v9

    move/from16 v22, v2

    move v2, v1

    move/from16 v1, v22

    goto :goto_14

    :cond_1d
    invoke-virtual {v3, v6}, Lhb/i0;->i0(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_20

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v11, v9

    check-cast v11, Lcb/n;

    invoke-virtual {v11}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v12

    invoke-interface {v12}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v12

    if-ne v11, v12, :cond_1f

    const/4 v11, 0x1

    goto :goto_12

    :cond_1f
    const/4 v11, 0x0

    :goto_12
    if-eqz v11, :cond_1e

    goto :goto_13

    :cond_20
    const/4 v9, 0x0

    :goto_13
    check-cast v9, Lcb/n;

    if-eqz v9, :cond_21

    invoke-virtual {v9}, Lcb/n;->e()I

    move-result v2

    goto :goto_14

    :cond_21
    const/4 v2, -0x1

    :goto_14
    const/4 v9, -0x1

    if-eq v2, v9, :cond_29

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v9

    invoke-static {v9, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v9, :cond_22

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v8

    goto :goto_15

    :cond_22
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v8

    const-string v9, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v8, v9}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v8

    :goto_15
    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_29

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->j:Leb/w1;

    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v14, Landroid/widget/ImageView;

    iget-object v9, v15, Leb/w1;->a:Landroid/content/Context;

    invoke-direct {v14, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_23

    const/4 v11, 0x7

    const/4 v12, 0x0

    invoke-static {v10, v12, v12, v11}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v10

    goto :goto_16

    :cond_23
    const/4 v10, 0x0

    :goto_16
    invoke-virtual {v14, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    if-eqz v10, :cond_24

    invoke-virtual {v10}, Landroid/graphics/drawable/Drawable;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v10

    goto :goto_17

    :cond_24
    const/4 v10, 0x0

    :goto_17
    invoke-virtual {v14, v10}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    div-int/lit8 v10, v8, 0x2

    int-to-float v10, v10

    sub-float v11, p3, v10

    invoke-virtual {v14, v11}, Landroid/view/View;->setX(F)V

    sub-float v10, p4, v10

    invoke-virtual {v14, v10}, Landroid/view/View;->setY(F)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v10

    const-string v11, "dropContainer.rootView"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v11, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v11, v8, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-static {v10, v14, v11}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    const-string v10, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v8, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    iget v10, v8, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/high16 v11, 0x40000000    # 2.0f

    invoke-static {v10, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    iget v12, v8, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v12, v11}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v11

    invoke-virtual {v2, v10, v11}, Landroid/view/View;->measure(II)V

    new-instance v13, Landroidx/dynamicanimation/animation/q;

    new-instance v10, Landroidx/dynamicanimation/animation/p;

    invoke-direct {v10}, Landroidx/dynamicanimation/animation/p;-><init>()V

    invoke-direct {v13, v10}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v10

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v11

    invoke-static {v9}, Landroid/support/v4/media/e;->i(Landroid/content/Context;)I

    move-result v9

    const/4 v12, 0x1

    if-ne v9, v12, :cond_25

    goto :goto_18

    :cond_25
    const/4 v12, 0x0

    :goto_18
    iget v9, v8, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {v2, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->setSizeWithHideOption(I)V

    iget v9, v8, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {v2, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->getPaddingForStartPosition(I)Landroid/graphics/Rect;

    move-result-object v9

    invoke-virtual {v10}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getOrientation()I

    move-result v10

    const/high16 v16, 0x40000000    # 2.0f

    move/from16 v18, v1

    const/4 v1, 0x1

    if-ne v10, v1, :cond_27

    if-eqz v12, :cond_26

    iget v1, v9, Landroid/graphics/Rect;->right:I

    goto :goto_19

    :cond_26
    iget v1, v9, Landroid/graphics/Rect;->left:I

    :goto_19
    int-to-float v1, v1

    goto :goto_1a

    :cond_27
    iget v1, v8, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    sub-int/2addr v1, v11

    int-to-float v1, v1

    div-float v1, v1, v16

    :goto_1a
    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getHorizontalStyle()Z

    move-result v10

    if-eqz v10, :cond_28

    iget v9, v8, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    sub-int/2addr v9, v11

    int-to-float v9, v9

    div-float v9, v9, v16

    goto :goto_1b

    :cond_28
    iget v9, v9, Landroid/graphics/Rect;->top:I

    int-to-float v9, v9

    :goto_1b
    move/from16 v17, v9

    int-to-float v9, v11

    invoke-virtual {v14}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    iget v10, v10, Landroid/view/ViewGroup$LayoutParams;->width:I

    int-to-float v10, v10

    div-float v19, v9, v10

    invoke-virtual {v14}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    iget v9, v9, Landroid/view/ViewGroup$LayoutParams;->width:I

    sub-int/2addr v9, v11

    int-to-float v9, v9

    div-float v16, v9, v16

    const/4 v9, 0x4

    invoke-virtual {v2, v9}, Landroid/view/View;->setVisibility(I)V

    const/4 v12, 0x2

    new-array v9, v12, [I

    invoke-virtual {v0, v9}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v10, 0x0

    aget v11, v9, v10

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result v20

    add-int v20, v20, v11

    aput v20, v9, v10

    const/4 v10, 0x1

    aget v11, v9, v10

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v8

    add-int/2addr v8, v11

    aput v8, v9, v10

    new-instance v8, Leb/v1;

    invoke-virtual {v14}, Landroid/view/View;->getX()F

    move-result v20

    invoke-virtual {v14}, Landroid/view/View;->getY()F

    move-result v21

    move-object v9, v8

    move-object v10, v14

    move-object v11, v2

    move v0, v12

    move/from16 v12, v20

    move-object v0, v13

    move/from16 v13, v21

    move/from16 v21, v4

    move-object v4, v14

    move v14, v1

    move-object v1, v15

    move/from16 v15, v17

    move/from16 v17, v19

    invoke-direct/range {v9 .. v17}, Leb/v1;-><init>(Landroid/widget/ImageView;Lcom/honeyspace/ui/common/iconview/IconView;FFFFFF)V

    new-instance v9, Lra/h0;

    const/4 v10, 0x1

    invoke-direct {v9, v10, v1, v8}, Lra/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v9}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    new-instance v1, Lcom/honeyspace/ui/common/c;

    const/4 v8, 0x2

    invoke-direct {v1, v2, v4, v8}, Lcom/honeyspace/ui/common/c;-><init>(Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    new-instance v1, Landroidx/dynamicanimation/animation/r;

    invoke-direct {v1}, Landroidx/dynamicanimation/animation/r;-><init>()V

    const/high16 v2, 0x43480000    # 200.0f

    invoke-virtual {v1, v2}, Landroidx/dynamicanimation/animation/r;->b(F)V

    const v2, 0x3f47ae14    # 0.78f

    invoke-virtual {v1, v2}, Landroidx/dynamicanimation/animation/r;->a(F)V

    iput-object v1, v0, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const v1, 0x3b03126f    # 0.002f

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/k;->e(F)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/k;->g(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroidx/dynamicanimation/animation/q;->k(F)V

    goto :goto_1c

    :cond_29
    move/from16 v18, v1

    move/from16 v21, v4

    :goto_1c
    move/from16 v1, v18

    goto :goto_1e

    :cond_2a
    :goto_1d
    move/from16 v21, v4

    add-int/lit8 v1, v1, 0x1

    :goto_1e
    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move/from16 v4, v21

    goto/16 :goto_a

    :cond_2b
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    move-object/from16 v1, p1

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v2, :cond_2c

    goto :goto_1f

    :cond_2d
    const/4 v1, 0x0

    :goto_1f
    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    if-eqz v1, :cond_2e

    invoke-static {v3}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v4, Lhb/w;

    const/4 v5, 0x0

    invoke-direct {v4, v3, v5}, Lhb/w;-><init>(Lhb/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    move-object/from16 p0, v0

    move-object/from16 p1, v1

    move-object/from16 p2, v2

    move-object/from16 p3, v4

    move/from16 p4, v5

    move-object/from16 p5, v6

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2e
    const/4 v0, 0x0

    invoke-virtual {v3, v0}, Lhb/i0;->Y0(Z)V

    sget-object v0, Lmm/n;->a:Lmm/n;

    goto :goto_20

    :cond_2f
    const/4 v0, 0x0

    :goto_20
    return-object v0
.end method

.method public final d(Z)V
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lbb/i;->h:Lhb/i0;

    if-eqz v1, :cond_1

    iget-object v1, v1, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const-string v1, "context"

    invoke-static {v4, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v7

    new-instance v8, Leb/o1;

    invoke-direct {v8, v0}, Leb/o1;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const-string v9, "context.resources"

    invoke-static {v10, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    const/4 v15, 0x0

    if-eqz v9, :cond_0

    iget-object v9, v9, Lbb/i;->h:Lhb/i0;

    if-eqz v9, :cond_0

    iget-object v9, v9, Lhb/i0;->I:Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v11, v9

    goto :goto_0

    :cond_0
    move-object v11, v15

    :goto_0
    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0xfc

    const/16 v20, 0x0

    move-object v9, v1

    move-object/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move/from16 v18, v19

    move-object/from16 v19, v20

    invoke-direct/range {v9 .. v19}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;-><init>(Landroid/content/res/Resources;Lcom/honeyspace/sdk/source/entity/IconStyle;ZIILjava/lang/Integer;IZILkotlin/jvm/internal/f;)V

    const/4 v10, 0x0

    const/16 v11, 0x40

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->createDragOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/view/View;IILum/a;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;ZILjava/lang/Object;)V

    if-eqz p1, :cond_1

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v1, v2, v3, v4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;ZILjava/lang/Object;)V

    iget v1, v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i:I

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i(I)V

    :cond_1
    return-void
.end method

.method public final e(Lcom/honeyspace/ui/common/drag/DragInfo;FFZ)Lmm/n;
    .locals 9

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v1, :cond_8

    iget-object v6, v1, Lbb/i;->h:Lhb/i0;

    if-eqz v6, :cond_7

    invoke-virtual {v6}, Lhb/i0;->P0()Z

    move-result v2

    if-nez v2, :cond_0

    sget-object v2, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {p1, v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v2, v1, Lbb/i;->j:Ljava/lang/Integer;

    const/4 v7, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->getMaxItemCountPerPage()I

    move-result v3

    mul-int/2addr v2, v3

    goto :goto_0

    :cond_1
    move v2, v7

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->getMaxItemCountPerPage()I

    move-result v4

    const/4 v8, 0x1

    sub-int/2addr v4, v8

    if-le v3, v4, :cond_2

    move v3, v4

    :cond_2
    add-int/2addr v3, v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "dropToOutSideCell rankStart: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " targetRank: "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    instance-of v2, v2, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v2, :cond_3

    invoke-virtual {v6, v3}, Lhb/i0;->s(I)V

    goto :goto_3

    :cond_3
    invoke-virtual {v6, v3, v7}, Lhb/i0;->l1(IZ)V

    iget-object v1, v1, Lbb/i;->j:Ljava/lang/Integer;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v6, v3, v1}, Lhb/i0;->g(II)I

    move-result v1

    move v2, v1

    goto :goto_1

    :cond_4
    move v2, v3

    :goto_1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v6, v2, v1}, Lhb/i0;->r(ILjava/util/List;)V

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->c(Lcom/honeyspace/ui/common/drag/DragInfo;IFFZ)Lmm/n;

    iget-object v0, v6, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v0, :cond_5

    sget-object v1, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    move v7, v8

    :cond_5
    if-eqz v7, :cond_7

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v0

    iget-object v1, v6, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    sget-object v1, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    goto :goto_2

    :cond_6
    sget-object v1, Lcom/honeyspace/ui/common/drag/DropTarget$AppsFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$AppsFolder;

    :goto_2
    invoke-interface {v0, v1, p1}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    :goto_3
    sget-object v0, Lmm/n;->a:Lmm/n;

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    :goto_4
    return-object v0
.end method

.method public final f(Landroid/view/DragEvent;)I
    .locals 5

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object p1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lbb/i;->j:Ljava/lang/Integer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->getMaxItemCountPerPage()I

    move-result v2

    mul-int/2addr v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    mul-int/2addr v4, v3

    add-int/2addr v4, v2

    if-le v1, v4, :cond_2

    iget v1, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    mul-int/2addr p0, p1

    add-int/2addr v1, p0

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public final g()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    iget-object v1, p0, Lbb/i;->i:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/FastRecyclerViewModel;->getCurrentPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object p0, p0, Lbb/i;->j:Ljava/lang/Integer;

    if-nez p0, :cond_0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    :cond_0
    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne v1, p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    :goto_0
    return v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->e:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Landroid/view/View;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F

    move-result p0

    const v0, 0x3f7d70a4    # 0.99f

    cmpg-float p0, p0, v0

    const/4 v1, 0x1

    if-ltz p0, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getScaleY()F

    move-result p0

    cmpg-float p0, p0, v0

    if-ltz p0, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getTranslationX()F

    move-result p0

    const/4 v0, 0x0

    cmpg-float p0, p0, v0

    const/4 v2, 0x0

    if-nez p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v2

    :goto_0
    if-eqz p0, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->getTranslationY()F

    move-result p0

    cmpg-float p0, p0, v0

    if-nez p0, :cond_1

    move p0, v1

    goto :goto_1

    :cond_1
    move p0, v2

    :goto_1
    if-nez p0, :cond_2

    goto :goto_2

    :cond_2
    move v1, v2

    :cond_3
    :goto_2
    return v1
.end method

.method public final i(I)V
    .locals 10

    invoke-direct {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->getMaxItemCountPerPage()I

    move-result v0

    rem-int/2addr p1, v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "context"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->isRtl()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    rem-int v4, p1, v4

    sub-int/2addr v3, v4

    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v3

    rem-int v3, p1, v3

    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    div-int/2addr p1, v4

    invoke-direct {v2, v3, p1}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellHeight()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x70

    const/4 v9, 0x0

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->checkAndUpdateDragOutlinePosition$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/graphics/Point;IIIIZILjava/lang/Object;)V

    return-void
.end method

.method public final initAccessibilityMoveOperator(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 7

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v5

    if-eqz v5, :cond_0

    new-instance v0, Leb/x0;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v3

    iget-object v6, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    move-object v1, v0

    move-object v2, p1

    move-object v4, p0

    invoke-direct/range {v1 .. v6}, Leb/x0;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/common/utils/AccessibilityUtils;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;Lcom/honeyspace/ui/common/FastRecyclerView;Lbb/i;)V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->setAccessibilityMoveOperator(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V

    :cond_0
    return-void
.end method

.method public final moveToOutside(Lcom/honeyspace/ui/common/iconview/IconView;Z)V
    .locals 12

    const-string v0, "iconView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lbb/i;->h:Lhb/i0;

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v1

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "moveToOutside: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, v0, Lhb/i0;->j:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-ne v6, v1, :cond_1

    const/4 v6, 0x1

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    if-eqz v6, :cond_0

    goto :goto_1

    :cond_2
    move-object v4, v5

    :goto_1
    check-cast v4, Lcb/n;

    if-eqz v4, :cond_4

    invoke-virtual {v2, v4}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Lhb/i0;->R()Ldb/a;

    move-result-object v1

    const-string v2, "MoveToOutside"

    invoke-interface {v1, v4, v2}, Ldb/a;->c(Lcb/n;Ljava/lang/String;)V

    invoke-static {v4}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-static {v0, v1}, Lhb/i0;->Z0(Lhb/i0;Ljava/util/List;)V

    if-eqz p2, :cond_3

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    const-string v2, "item"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v6

    const/4 v7, 0x0

    const/4 v8, 0x0

    new-instance v9, Lhb/d;

    invoke-direct {v9, v0, v1, v5}, Lhb/d;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/BaseItem;Lkotlin/coroutines/Continuation;)V

    const/4 v10, 0x3

    const/4 v11, 0x0

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_2

    :cond_3
    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v6, Lhb/v;

    invoke-direct {v6, v4, v0, v5}, Lhb/v;-><init>(Lcb/n;Lhb/i0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    move-object v3, v6

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_4
    :goto_2
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 1

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lbb/i;

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    return-void
.end method

.method public final onDrag(Landroid/view/View;Landroid/view/DragEvent;)Z
    .locals 13

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->l:Lcom/honeyspace/common/ui/LongLongClickOperator;

    invoke-virtual {p1, p2}, Lcom/honeyspace/common/ui/LongLongClickOperator;->checkLongLongClick(Landroid/view/DragEvent;)V

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/DragEvent;->getAction()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const/4 v2, 0x1

    const/4 v3, -0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-nez v1, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    if-ne v6, v2, :cond_b

    iput v3, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i:I

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->m:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v1, :cond_2

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->m:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v1, :cond_a

    iget-object v1, v1, Lbb/i;->h:Lhb/i0;

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "drag started "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Lhb/i0;->q1(Landroid/view/DragEvent;)V

    iget-object v3, v1, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v3, :cond_a

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->g()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-virtual {v1}, Lhb/i0;->P0()Z

    move-result v6

    if-nez v6, :cond_3

    sget-object v6, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v3, v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string p1, "skip dragging deep shortcut in apps open folder item "

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v5

    :cond_3
    iget-boolean v6, v1, Lhb/i0;->o0:Z

    if-nez v6, :cond_4

    invoke-virtual {v1}, Lhb/i0;->O0()Z

    move-result v6

    if-eqz v6, :cond_5

    :cond_4
    invoke-virtual {p1, v2}, Lcom/honeyspace/common/ui/LongLongClickOperator;->setLongLongClickEnable(Z)V

    :cond_5
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->m:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez p1, :cond_7

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v7

    invoke-virtual {v1, v7}, Lhb/i0;->J0(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_6

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_1

    :cond_7
    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {p1, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_8
    invoke-virtual {v1, v6}, Lhb/i0;->r1(Ljava/util/ArrayList;)V

    invoke-virtual {v1}, Lhb/i0;->F()Z

    move-result p1

    if-eqz p1, :cond_9

    sget-object p1, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v3, p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-virtual {v1, p1}, Lhb/i0;->J0(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result p1

    if-eqz p1, :cond_9

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->f(Landroid/view/DragEvent;)I

    move-result p1

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz p2, :cond_9

    iget-object p2, p2, Lbb/i;->h:Lhb/i0;

    if-eqz p2, :cond_9

    invoke-virtual {p2, p1, v2}, Lhb/i0;->l1(IZ)V

    :cond_9
    invoke-static {p0, v5, v5, v4, v0}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    :cond_a
    return v2

    :cond_b
    :goto_3
    if-nez v1, :cond_c

    goto/16 :goto_8

    :cond_c
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v4, :cond_1a

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz p1, :cond_19

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->g()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type android.view.View"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h(Landroid/view/View;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto/16 :goto_7

    :cond_d
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v3, v1, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v3, :cond_e

    check-cast v1, Lcom/honeyspace/ui/common/FastRecyclerView;

    goto :goto_4

    :cond_e
    move-object v1, v0

    :goto_4
    if-eqz v1, :cond_f

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v3

    invoke-virtual {v1, v3, p0}, Lcom/honeyspace/ui/common/FastRecyclerView;->showScrollHintOnDragOver(FLcom/honeyspace/ui/common/CellLayout;)V

    :cond_f
    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->f(Landroid/view/DragEvent;)I

    move-result p2

    iget v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i:I

    if-eq v1, p2, :cond_17

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_10

    invoke-static {v1, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_10
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h:Lkotlinx/coroutines/Job;

    iget-object v1, p1, Lbb/i;->h:Lhb/i0;

    if-eqz v1, :cond_11

    iget-boolean v3, v1, Lhb/i0;->N:Z

    if-nez v3, :cond_11

    move v3, v2

    goto :goto_5

    :cond_11
    move v3, v5

    :goto_5
    if-nez v3, :cond_13

    if-eqz v1, :cond_12

    iget-boolean v1, v1, Lhb/i0;->o0:Z

    if-ne v1, v2, :cond_12

    move v1, v2

    goto :goto_6

    :cond_12
    move v1, v5

    :goto_6
    if-eqz v1, :cond_14

    :cond_13
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-static {v1, v5, v2, v0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;ZILjava/lang/Object;)V

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i(I)V

    :cond_14
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-nez v1, :cond_15

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v1

    if-eqz v1, :cond_15

    new-instance v3, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object v4

    invoke-direct {v3, v1, p0, v4}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    iput-object v3, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    :cond_15
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v1, :cond_16

    new-instance v3, Landroid/graphics/Point;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    rem-int v4, p2, v4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v6

    div-int v6, p2, v6

    invoke-direct {v3, v4, v6}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->enterNewCell(Landroid/graphics/Point;)V

    :cond_16
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz v1, :cond_17

    invoke-virtual {v1, v5, v2}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->announce(IZ)V

    :cond_17
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h:Lkotlinx/coroutines/Job;

    if-nez v1, :cond_18

    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Leb/p1;

    invoke-direct {v6, p0, p2, v0}, Leb/p1;-><init>(Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;ILkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h:Lkotlinx/coroutines/Job;

    :cond_18
    iput p2, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i:I

    iget-object p0, p1, Lbb/i;->h:Lhb/i0;

    if-eqz p0, :cond_19

    invoke-virtual {p0, v2}, Lhb/i0;->p1(Z)V

    :cond_19
    :goto_7
    return v2

    :cond_1a
    :goto_8
    const-string p1, " "

    if-nez v1, :cond_1b

    goto/16 :goto_d

    :cond_1b
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_26

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v1, :cond_24

    iget-object v3, v1, Lbb/i;->h:Lhb/i0;

    if-eqz v3, :cond_24

    iget-object v6, v3, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v6, :cond_1c

    sget-object v7, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v6, v7}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v6

    if-ne v6, v2, :cond_1c

    move v6, v2

    goto :goto_9

    :cond_1c
    move v6, v5

    :goto_9
    if-eqz v6, :cond_1d

    invoke-virtual {v3, p2}, Lhb/i0;->q1(Landroid/view/DragEvent;)V

    :cond_1d
    iget-object v6, v3, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v6, :cond_24

    invoke-virtual {v3}, Lhb/i0;->P0()Z

    move-result v7

    if-nez v7, :cond_1e

    sget-object v7, Lcom/honeyspace/ui/common/drag/OtherType;->QUICK_OPTION:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {v6, v7}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1e

    goto/16 :goto_c

    :cond_1e
    invoke-virtual {v3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "drag dropped dragInfo: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v7, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h:Lkotlinx/coroutines/Job;

    if-eqz v7, :cond_1f

    invoke-static {v7, v0, v2, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1f
    iput-object v0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->h:Lkotlinx/coroutines/Job;

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->f(Landroid/view/DragEvent;)I

    move-result v0

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v7

    instance-of v7, v7, Lcom/honeyspace/sdk/source/entity/PendingItem;

    if-eqz v7, :cond_20

    invoke-virtual {v3, v0}, Lhb/i0;->s(I)V

    goto/16 :goto_c

    :cond_20
    invoke-virtual {v3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "drag dropped dragRank: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3, v0, v5}, Lhb/i0;->l1(IZ)V

    iget-object p1, v1, Lbb/i;->j:Ljava/lang/Integer;

    if-eqz p1, :cond_21

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v3, v0, p1}, Lhb/i0;->g(II)I

    move-result p1

    move v9, p1

    goto :goto_a

    :cond_21
    move v9, v0

    :goto_a
    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v3, v9, p1}, Lhb/i0;->r(ILjava/util/List;)V

    new-array p1, v4, [I

    invoke-virtual {p0, p1}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result v0

    aget v1, p1, v5

    int-to-float v1, v1

    add-float v10, v0, v1

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result p2

    aget p1, p1, v2

    int-to-float p1, p1

    add-float v11, p2, p1

    const/4 v12, 0x1

    move-object v7, p0

    move-object v8, v6

    invoke-virtual/range {v7 .. v12}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->c(Lcom/honeyspace/ui/common/drag/DragInfo;IFFZ)Lmm/n;

    iget-object p1, v3, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz p1, :cond_22

    sget-object p2, Lcom/honeyspace/ui/common/drag/OtherType;->ADD_ITEM:Lcom/honeyspace/ui/common/drag/OtherType;

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    move v5, v2

    :cond_22
    if-eqz v5, :cond_24

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object p1

    iget-object p2, v3, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-static {p2, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_23

    sget-object p2, Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$HomeFolder;

    goto :goto_b

    :cond_23
    sget-object p2, Lcom/honeyspace/ui/common/drag/DropTarget$AppsFolder;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$AppsFolder;

    :goto_b
    invoke-interface {p1, p2, v6}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_24
    :goto_c
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result p1

    if-eqz p1, :cond_25

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz p0, :cond_25

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_25
    return v2

    :cond_26
    :goto_d
    if-nez v1, :cond_27

    goto :goto_e

    :cond_27
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x5

    if-ne v6, v7, :cond_29

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz p1, :cond_28

    iget-object p1, p1, Lbb/i;->h:Lhb/i0;

    if-eqz p1, :cond_28

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    :cond_28
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "drag entered: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v5}, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->d(Z)V

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->n:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return v2

    :cond_29
    :goto_e
    if-nez v1, :cond_2a

    goto :goto_f

    :cond_2a
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v6

    const/4 v7, 0x6

    if-ne v6, v7, :cond_2d

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz p1, :cond_2b

    iget-object p1, p1, Lbb/i;->h:Lhb/i0;

    if-eqz p1, :cond_2b

    invoke-virtual {p1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    :cond_2b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "drag exited: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput v3, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->i:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result p1

    if-eqz p1, :cond_2c

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz p0, :cond_2c

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_2c
    return v2

    :cond_2d
    :goto_f
    if-nez v1, :cond_2e

    goto :goto_11

    :cond_2e
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x4

    if-ne v1, v3, :cond_33

    invoke-virtual {p2}, Landroid/view/DragEvent;->getResult()Z

    move-result v1

    iget-object v6, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v6, :cond_2f

    iget-object v6, v6, Lbb/i;->h:Lhb/i0;

    if-eqz v6, :cond_2f

    invoke-virtual {v6}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v6

    goto :goto_10

    :cond_2f
    move-object v6, v0

    :goto_10
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "drag ended: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getResult()Z

    move-result p1

    if-nez p1, :cond_30

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz p1, :cond_30

    iget-object p1, p1, Lbb/i;->h:Lhb/i0;

    if-eqz p1, :cond_30

    invoke-virtual {p1, p2, p0, v5}, Lhb/i0;->W0(Landroid/view/DragEvent;Landroid/view/View;Z)V

    :cond_30
    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz p1, :cond_31

    iget-object p1, p1, Lbb/i;->h:Lhb/i0;

    if-eqz p1, :cond_31

    invoke-virtual {p1}, Lhb/i0;->t()V

    :cond_31
    invoke-static {p0, v3, v5, v4, v0}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result p1

    if-eqz p1, :cond_32

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->o:Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    if-eqz p0, :cond_32

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_32
    return v2

    :cond_33
    :goto_11
    return v5
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v1, v0, Lcom/honeyspace/ui/common/FastRecyclerView;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/FastRecyclerView;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isScrolling()Z

    move-result v0

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_3

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->k:Lbb/i;

    if-eqz v1, :cond_2

    iget-object v1, v1, Lbb/i;->h:Lhb/i0;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "block touch "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    if-eqz v0, :cond_4

    const/4 p0, 0x1

    return p0

    :cond_4
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->onInterceptTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public final setCancelCloseFolderOperation(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "operation"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;->n:Lum/a;

    return-void
.end method
