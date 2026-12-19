.class public final Lic/q;
.super Lic/o;
.source "SourceFile"


# instance fields
.field public final A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final B:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final C:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

.field public final D:Ljava/lang/String;

.field public E:I

.field public F:Lcom/honeyspace/sdk/source/entity/IconItem;

.field public G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

.field public final H:Lmm/j;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Landroid/content/Context;Lcom/honeyspace/ui/common/drag/ClipDataHelper;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p3, p1, p4}, Lic/o;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/common/drag/ClipDataHelper;)V

    iput-object p1, p0, Lic/q;->A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iput-object p2, p0, Lic/q;->B:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object p4, p0, Lic/q;->C:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    const-string p1, "HotseatOnDockedTaskbarDragOperator"

    iput-object p1, p0, Lic/q;->D:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lic/q;->E:I

    const/16 p1, 0x19

    invoke-static {p3, p1}, Li4/e;->n(Landroid/content/Context;I)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lic/q;->H:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/DragEvent;)Z
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "event"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getAction()I

    move-result v2

    iget-object v3, v0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const/4 v4, -0x1

    iget-object v5, v0, Lic/q;->B:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v6, v0, Lic/q;->C:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    const/4 v7, 0x0

    iget-object v8, v0, Lic/q;->A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const/4 v9, 0x1

    const/4 v10, 0x0

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_c

    :pswitch_0
    iput v4, v0, Lic/o;->n:I

    iget v1, v0, Lic/o;->m:I

    invoke-virtual {v0, v1}, Lic/o;->r(I)V

    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    const/16 v0, 0xf

    invoke-static {v8, v10, v7, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->s(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;ILcom/honeyspace/sdk/source/entity/BaseItem;I)V

    return v9

    :pswitch_1
    iget-object v2, v8, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v1, "action drag entered show maxCount toast"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const v1, 0x7f1300ea

    iget-object v0, v0, Lic/o;->e:Landroid/content/Context;

    invoke-static {v0, v1, v10}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v10

    :cond_0
    iput-boolean v9, v0, Lic/o;->o:Z

    invoke-virtual {v8, v9}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->A(Z)V

    iget-object v2, v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v2, v9, :cond_1

    invoke-virtual {v8, v10}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->p(I)V

    :cond_1
    invoke-virtual {v6, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v1

    iput-object v1, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v8, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->g(Landroid/view/View;)V

    iget v1, v0, Lic/o;->n:I

    if-eq v1, v4, :cond_2

    new-instance v1, Landroid/graphics/Point;

    iget v0, v0, Lic/o;->n:I

    invoke-direct {v1, v0, v10}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v8, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->d(Landroid/graphics/Point;)V

    :cond_2
    return v9

    :cond_3
    const-string v0, "viewModel"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    :pswitch_2
    iget-boolean v2, v0, Lic/o;->o:Z

    if-eqz v2, :cond_5

    iget-object v2, v0, Lic/q;->F:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v2, :cond_5

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getResult()Z

    move-result v2

    if-nez v2, :cond_5

    iget v2, v0, Lic/q;->E:I

    iget-object v3, v0, Lic/q;->F:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {v5, v2, v3, v10, v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->h0(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v0, Lic/q;->F:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v3, :cond_4

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    invoke-virtual {v8, v2, v10}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t(Ljava/util/ArrayList;Z)V

    iget-object v11, v0, Lic/q;->B:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x3f

    invoke-static/range {v11 .. v18}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    :cond_5
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getResult()Z

    move-result v2

    if-eqz v2, :cond_6

    iget-object v2, v0, Lic/q;->F:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v2, :cond_8

    invoke-virtual {v5, v2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->c0(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    goto :goto_1

    :cond_6
    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_7

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, v9, :cond_7

    move v2, v9

    goto :goto_0

    :cond_7
    move v2, v10

    :goto_0
    if-eqz v2, :cond_8

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v2, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_1
    invoke-virtual {v8}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->clearDragItem(Lcom/honeyspace/sdk/HoneyType;)V

    const/4 v2, 0x3

    invoke-static {v8, v7, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V

    iput-boolean v10, v0, Lic/o;->j:Z

    iput-object v7, v0, Lic/q;->F:Lcom/honeyspace/sdk/source/entity/IconItem;

    iput-boolean v10, v0, Lic/o;->o:Z

    iput-object v7, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getResult()Z

    return v9

    :pswitch_3
    invoke-virtual {v6, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v2

    iput-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_1f

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v6

    const-string v7, "ACTION_DROP handled: "

    if-eqz v6, :cond_f

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v9, :cond_f

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v6, v5, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    add-int/2addr v6, v2

    invoke-virtual/range {p0 .. p0}, Lic/o;->o()I

    move-result v2

    if-le v6, v2, :cond_f

    iput-boolean v10, v0, Lic/o;->o:Z

    invoke-virtual/range {p0 .. p1}, Lic/o;->h(Landroid/view/DragEvent;)I

    move-result v2

    invoke-virtual/range {p0 .. p1}, Lic/o;->d(Landroid/view/DragEvent;)Z

    move-result v6

    if-nez v6, :cond_b

    iget-boolean v6, v0, Lic/o;->k:Z

    if-nez v6, :cond_b

    invoke-virtual {v8, v2}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    sub-int/2addr v2, v9

    goto :goto_2

    :cond_9
    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    :goto_2
    invoke-virtual/range {p0 .. p0}, Lic/o;->o()I

    move-result v3

    if-ge v2, v3, :cond_a

    move v2, v9

    goto :goto_3

    :cond_a
    move v2, v10

    :goto_3
    if-eqz v2, :cond_b

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_b

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v3

    sget-object v6, Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;

    invoke-interface {v3, v6, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    invoke-virtual {v5}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Lic/o;->q(Landroid/view/DragEvent;Z)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_c

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, v9, :cond_c

    goto :goto_4

    :cond_c
    move v9, v10

    :goto_4
    if-eqz v9, :cond_d

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v2, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    iget-object v2, v0, Lic/q;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz v2, :cond_e

    invoke-interface {v2}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_f
    iput-boolean v10, v0, Lic/o;->o:Z

    invoke-virtual {v0, v1, v10}, Lic/o;->q(Landroid/view/DragEvent;Z)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_12

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;

    invoke-interface {v3, v4, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    :cond_10
    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_11

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, v9, :cond_11

    goto :goto_5

    :cond_11
    move v9, v10

    :goto_5
    if-eqz v9, :cond_12

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v2, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    :goto_6
    iget-object v2, v0, Lic/q;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz v2, :cond_13

    invoke-interface {v2}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_13
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :pswitch_4
    iget-boolean v2, v0, Lic/o;->o:Z

    if-eqz v2, :cond_1b

    invoke-virtual/range {p0 .. p1}, Lic/o;->h(Landroid/view/DragEvent;)I

    move-result v1

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-gt v2, v1, :cond_14

    move v2, v1

    goto :goto_7

    :cond_14
    move v2, v4

    :goto_7
    iget v5, v0, Lic/o;->m:I

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    sub-int/2addr v6, v9

    if-ne v5, v6, :cond_16

    iget v5, v0, Lic/o;->m:I

    invoke-virtual {v3, v5, v10}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_15

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Lfc/d;

    goto :goto_8

    :cond_15
    move v5, v10

    :goto_8
    if-eqz v5, :cond_16

    move v10, v9

    goto :goto_9

    :cond_16
    if-eq v2, v4, :cond_17

    invoke-virtual {v3, v2, v10}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Lfc/d;

    move v10, v2

    :cond_17
    :goto_9
    if-eqz v10, :cond_18

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "isAppsButtonPosition "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v9

    :cond_18
    invoke-virtual {v0, v1}, Lic/o;->c(I)V

    if-ltz v1, :cond_1b

    iget v2, v0, Lic/o;->n:I

    if-eq v2, v1, :cond_1b

    iget-boolean v2, v0, Lic/o;->j:Z

    if-eqz v2, :cond_19

    goto :goto_a

    :cond_19
    iget-object v2, v0, Lic/o;->p:Lkotlinx/coroutines/Job;

    if-eqz v2, :cond_1a

    invoke-static {v2, v7, v9, v7}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_1a
    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lic/k;

    invoke-direct {v13, v0, v1, v7}, Lic/k;-><init>(Lic/o;ILkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lic/o;->p:Lkotlinx/coroutines/Job;

    if-eqz v1, :cond_1b

    new-instance v2, Landroidx/compose/ui/platform/e;

    const/16 v3, 0x1d

    invoke-direct {v2, v3, v0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    invoke-interface {v1, v2}, Lkotlinx/coroutines/Job;->invokeOnCompletion(Lum/c;)Lkotlinx/coroutines/DisposableHandle;

    :cond_1b
    :goto_a
    return v9

    :pswitch_5
    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v6, v1, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v3

    if-eqz v3, :cond_1f

    invoke-virtual {v6, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v3

    iput-object v3, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v3, :cond_1e

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lic/o;->i(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v8, v0, v9}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t(Ljava/util/ArrayList;Z)V

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    new-instance v0, Lcom/honeyspace/common/reflection/ViewRootImplReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/ViewRootImplReflection;-><init>()V

    new-instance v2, Lcom/honeyspace/common/reflection/ViewReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/ViewReflection;-><init>()V

    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_1c

    check-cast v3, Landroid/view/View;

    goto :goto_b

    :cond_1c
    move-object v3, v7

    :goto_b
    invoke-virtual {v2, v3}, Lcom/honeyspace/common/reflection/ViewReflection;->getViewRootImpl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v8}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_1d

    move-object v7, v3

    check-cast v7, Landroid/view/View;

    :cond_1d
    invoke-virtual {v0, v2, v7, v1}, Lcom/honeyspace/common/reflection/ViewRootImplReflection;->setDragFocus(Ljava/lang/Object;Landroid/view/View;Landroid/view/DragEvent;)V

    :cond_1e
    return v9

    :cond_1f
    :goto_c
    return v10

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 36

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move/from16 v10, p2

    move-object/from16 v11, p3

    const-string v1, "view"

    invoke-static {v9, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lic/q;->H:Lmm/j;

    invoke-virtual {v1}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v12, 0x0

    if-eqz v1, :cond_0

    invoke-virtual/range {p0 .. p0}, Lic/o;->k()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f130110

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "context.resources.getStr\u2026_screen_layout_is_locked)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Lic/o;->k()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1, v12}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return v12

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lfc/i;

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    check-cast v1, Lfc/i;

    goto :goto_0

    :cond_1
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    :cond_2
    move-object v13, v3

    if-eqz v13, :cond_8

    iget-object v1, v0, Lic/q;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v1, :cond_3

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v1, v9}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v1

    iput-object v1, v0, Lic/q;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    :cond_3
    new-instance v1, Landroid/content/ClipDescription;

    const-string v2, "text/vnd.android.intent"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "add_icon_from_task_bar"

    invoke-direct {v1, v3, v2}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    const-string v3, "android.intent.extra.USER"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    new-instance v14, Landroid/content/ClipData;

    new-instance v3, Landroid/content/ClipData$Item;

    invoke-direct {v3, v2}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {v14, v1, v3}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    iget-object v15, v0, Lic/q;->C:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-virtual {v15, v9}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setClipDataView(Landroid/view/View;)V

    iget-object v8, v0, Lic/q;->A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v8, v10, v9, v13}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)Ljava/util/ArrayList;

    move-result-object v7

    new-instance v6, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v16, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lfc/i;

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    const/16 v20, 0x0

    const/4 v5, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1c

    const/16 v25, 0x0

    const/4 v4, 0x0

    const/16 v19, 0x0

    move-object/from16 v1, v16

    move-object/from16 v2, p1

    move-object/from16 v26, v6

    move/from16 v6, v17

    move-object v12, v7

    move/from16 v7, v18

    move-object/from16 v27, v13

    move-object v13, v8

    move-object/from16 v8, v19

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static/range {v16 .. v16}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v29, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v30, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    const/4 v5, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    const/16 v21, 0x0

    move-object/from16 v17, v2

    move-object/from16 v18, v29

    move-object/from16 v19, v30

    invoke-direct/range {v17 .. v24}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    const/16 v21, 0xc

    move-object/from16 v16, v26

    move-object/from16 v17, v1

    move-object/from16 v18, v2

    move-object/from16 v19, v25

    invoke-direct/range {v16 .. v22}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V

    move-object/from16 v8, v26

    invoke-virtual {v15, v8}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setDragInfo(Lcom/honeyspace/ui/common/drag/DragInfo;)V

    invoke-static {v9, v12}, Lic/o;->l(Landroid/view/View;Ljava/util/ArrayList;)Lic/i;

    move-result-object v3

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    const/4 v2, 0x0

    invoke-virtual {v1, v9, v3, v12, v2}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;

    move-result-object v15

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v2, p1

    move-object v4, v12

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;ZILjava/lang/Object;)Landroid/view/View$DragShadowBuilder;

    move-result-object v1

    if-eqz v11, :cond_4

    iget v2, v11, Landroid/graphics/PointF;->x:F

    iget v3, v11, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, v2, v3}, Landroid/view/View$DragShadowBuilder;->semSetLastTouchPoint(FF)V

    :cond_4
    invoke-static {v12}, Lic/o;->i(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    const/4 v6, 0x1

    invoke-virtual {v13, v2, v6}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t(Ljava/util/ArrayList;Z)V

    iget-object v2, v0, Lic/q;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    const/16 v3, 0x300

    if-eqz v2, :cond_6

    new-instance v4, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v5, Lcom/honeyspace/ui/common/drag/DragType;

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1c

    const/16 v35, 0x0

    move-object/from16 v28, v5

    invoke-direct/range {v28 .. v35}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v7, Lic/p;

    const/4 v8, 0x0

    invoke-direct {v7, v8, v0}, Lic/p;-><init>(ILjava/lang/Object;)V

    new-instance v8, Lla/f;

    const/4 v10, 0x4

    invoke-direct {v8, v10, v2, v0}, Lla/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v4, v12, v5, v7, v8}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    invoke-virtual {v9, v14, v15, v4, v3}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v3, 0x0

    new-instance v4, Lla/g;

    invoke-direct {v4, v9, v1, v6}, Lla/g;-><init>(Landroid/view/View;Landroid/view/View$DragShadowBuilder;I)V

    const/4 v5, 0x2

    const/4 v7, 0x0

    move-object v0, v2

    move-object v1, v12

    move v2, v3

    move-object v3, v4

    move v4, v5

    move-object v5, v7

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$DefaultImpls;->startDrag$default(Lcom/honeyspace/ui/common/drag/DragAnimationOperator;Ljava/util/ArrayList;FLum/a;ILjava/lang/Object;)V

    move v12, v6

    goto :goto_1

    :cond_5
    const/4 v12, 0x0

    :goto_1
    return v12

    :cond_6
    invoke-virtual {v9, v14, v1, v8, v3}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {v0, v10}, Lic/o;->v(I)V

    iput v10, v0, Lic/q;->E:I

    move-object/from16 v3, v27

    iput-object v3, v0, Lic/q;->F:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual/range {p0 .. p0}, Lic/o;->u()V

    invoke-virtual {v13, v9}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    iget-object v0, v0, Lic/q;->B:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Y()V

    return v6

    :cond_7
    const/4 v0, 0x0

    goto :goto_2

    :cond_8
    move v0, v12

    :goto_2
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lic/q;->D:Ljava/lang/String;

    return-object p0
.end method
