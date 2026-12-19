.class public final Lic/t;
.super Lic/o;
.source "SourceFile"


# instance fields
.field public final A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final B:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

.field public final C:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final D:Lcom/honeyspace/common/log/SALogging;

.field public final E:Lcom/honeyspace/sdk/HoneySharedData;

.field public final F:Ljava/lang/String;

.field public G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/common/drag/ClipDataHelper;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 1

    const-string v0, "parentHoney"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "saLogging"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p5, p1, p2}, Lic/o;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/common/drag/ClipDataHelper;)V

    iput-object p1, p0, Lic/t;->A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iput-object p2, p0, Lic/t;->B:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    iput-object p3, p0, Lic/t;->C:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p4, p0, Lic/t;->D:Lcom/honeyspace/common/log/SALogging;

    iput-object p6, p0, Lic/t;->E:Lcom/honeyspace/sdk/HoneySharedData;

    const-string p1, "HotseatOnHomeDragOperator"

    iput-object p1, p0, Lic/t;->F:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/DragEvent;)Z
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "event"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getAction()I

    move-result v2

    const/16 v3, 0xf

    const-string v4, "viewModel"

    iget-object v5, v0, Lic/o;->v:Lcom/honeyspace/common/utils/AccessibilityUtils;

    const/4 v6, -0x1

    iget-object v7, v0, Lic/t;->B:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    iget-object v11, v0, Lic/t;->A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    packed-switch v2, :pswitch_data_0

    goto/16 :goto_d

    :pswitch_0
    const-string v1, "ACTION_DRAG_EXITED"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v9, v0, Lic/o;->o:Z

    iput-boolean v9, v0, Lic/o;->j:Z

    iput v6, v0, Lic/o;->n:I

    iget v1, v0, Lic/o;->m:I

    invoke-virtual {v0, v1}, Lic/o;->r(I)V

    iput v6, v0, Lic/o;->m:I

    iput v6, v0, Lic/o;->l:I

    invoke-static {v11, v9, v8, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->s(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;ILcom/honeyspace/sdk/source/entity/BaseItem;I)V

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    invoke-virtual/range {p0 .. p0}, Lic/o;->e()V

    invoke-virtual {v11}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    invoke-static {v11, v8, v0}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lum/a;I)V

    :cond_0
    invoke-virtual {v5}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {v11}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    goto/16 :goto_c

    :pswitch_1
    const-string v2, "ACTION_DRAG_ENTERED"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iput-boolean v10, v0, Lic/o;->o:Z

    invoke-virtual {v7, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v1

    iput-object v1, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v1, :cond_1

    invoke-virtual {v11, v10}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->A(Z)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v11, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->g(Landroid/view/View;)V

    iget v1, v0, Lic/o;->n:I

    if-eq v1, v6, :cond_1

    new-instance v1, Landroid/graphics/Point;

    iget v2, v0, Lic/o;->n:I

    invoke-direct {v1, v2, v9}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v11, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->d(Landroid/graphics/Point;)V

    :cond_1
    invoke-virtual/range {p0 .. p0}, Lic/o;->e()V

    goto/16 :goto_c

    :pswitch_2
    const-string v2, "ACTION_DRAG_ENDED"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget v2, v0, Lic/o;->m:I

    invoke-virtual {v0, v2}, Lic/o;->r(I)V

    iput v6, v0, Lic/o;->m:I

    iput v6, v0, Lic/o;->l:I

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout;->getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_5

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    iget-boolean v1, v0, Lic/o;->o:Z

    if-nez v1, :cond_5

    iget-boolean v1, v0, Lic/o;->u:Z

    if-nez v1, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v1, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v11, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->h(Ljava/util/ArrayList;)V

    iput-boolean v10, v11, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->q:Z

    iget-object v1, v11, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X()V

    goto :goto_1

    :cond_3
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_4
    invoke-virtual/range {p1 .. p1}, Landroid/view/DragEvent;->getResult()Z

    move-result v1

    if-nez v1, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object v1

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v1, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;

    invoke-interface {v1, v3, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    :goto_1
    iget-boolean v1, v0, Lic/o;->o:Z

    if-nez v1, :cond_6

    sget v1, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->w:I

    invoke-virtual {v11, v10}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->y(Z)V

    :cond_6
    iput-boolean v9, v0, Lic/o;->o:Z

    iput-boolean v9, v0, Lic/o;->j:Z

    iput v6, v0, Lic/o;->n:I

    invoke-virtual/range {p0 .. p0}, Lic/o;->e()V

    iput-object v8, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {v11}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object v0

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    goto/16 :goto_c

    :pswitch_3
    invoke-virtual {v7, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v2

    iput-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    invoke-virtual {v0, v1, v9}, Lic/o;->q(Landroid/view/DragEvent;Z)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    instance-of v4, v4, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v4, :cond_7

    goto :goto_2

    :cond_8
    move-object v3, v8

    :goto_2
    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    if-eqz v3, :cond_9

    invoke-static {v11}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lic/s;

    invoke-direct {v15, v0, v8}, Lic/s;-><init>(Lic/t;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_9
    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_a

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDropCallback()Lum/e;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Hotseat;

    invoke-interface {v3, v4, v2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    iget-object v12, v0, Lic/t;->D:Lcom/honeyspace/common/log/SALogging;

    iget-object v13, v0, Lic/o;->e:Landroid/content/Context;

    const-string v14, "101"

    const-string v15, "1080"

    const-wide/16 v16, 0x0

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_b

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, v10, :cond_b

    move v2, v10

    goto :goto_3

    :cond_b
    move v2, v9

    :goto_3
    if-eqz v2, :cond_c

    const-string v2, "1"

    :goto_4
    move-object/from16 v18, v2

    goto :goto_6

    :cond_c
    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_d

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, v10, :cond_d

    move v2, v10

    goto :goto_5

    :cond_d
    move v2, v9

    :goto_5
    if-eqz v2, :cond_e

    const-string v2, "2"

    goto :goto_4

    :cond_e
    const-string v2, "3"

    goto :goto_4

    :goto_6
    const/16 v19, 0x0

    const/16 v20, 0x28

    const/16 v21, 0x0

    invoke-static/range {v12 .. v21}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_f

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, v10, :cond_f

    move v9, v10

    :cond_f
    if-eqz v9, :cond_12

    iget-object v12, v0, Lic/t;->D:Lcom/honeyspace/common/log/SALogging;

    iget-object v13, v0, Lic/o;->e:Landroid/content/Context;

    const-string v14, "103"

    const-string v15, "1030"

    const-wide/16 v16, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x38

    const/16 v21, 0x0

    invoke-static/range {v12 .. v21}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_7

    :cond_10
    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_11

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, v10, :cond_11

    move v9, v10

    :cond_11
    if-eqz v9, :cond_12

    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_12

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getCancelCallback()Lum/c;

    move-result-object v2

    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v2, v3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    :goto_7
    iget-object v2, v0, Lic/t;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-eqz v2, :cond_13

    invoke-interface {v2}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_13
    invoke-virtual/range {p0 .. p0}, Lic/o;->e()V

    invoke-virtual {v5}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-virtual {v11}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object v2

    if-eqz v2, :cond_14

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->resetDescription()V

    :cond_14
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ACTION_DROP handled: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v9, v1

    goto/16 :goto_d

    :pswitch_4
    iget-object v2, v11, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_1e

    iget-object v2, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v2, v2, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz v2, :cond_15

    return v10

    :cond_15
    iget-object v2, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v2, :cond_22

    iget-boolean v3, v0, Lic/o;->o:Z

    if-eqz v3, :cond_22

    invoke-virtual/range {p0 .. p1}, Lic/o;->h(Landroid/view/DragEvent;)I

    move-result v1

    invoke-virtual {v0, v1}, Lic/o;->c(I)V

    iget v3, v0, Lic/o;->m:I

    iget v4, v0, Lic/o;->l:I

    iget-object v6, v0, Lic/o;->h:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eq v3, v4, :cond_17

    invoke-virtual/range {p0 .. p0}, Lic/o;->e()V

    invoke-virtual {v11, v1, v9}, Lcom/honeyspace/ui/common/CellLayout;->getFolderChildAt(II)Lcom/honeyspace/ui/common/iconview/FolderIconView;

    move-result-object v3

    if-eqz v3, :cond_16

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    const/4 v13, 0x0

    const/4 v14, 0x0

    new-instance v15, Lic/j;

    invoke-direct {v15, v3, v0, v8}, Lic/j;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lic/o;Lkotlin/coroutines/Continuation;)V

    const/16 v16, 0x3

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v3

    goto :goto_8

    :cond_16
    move-object v3, v8

    :goto_8
    iput-object v3, v0, Lic/o;->q:Lkotlinx/coroutines/Job;

    goto :goto_9

    :cond_17
    if-eq v1, v3, :cond_18

    invoke-virtual/range {p0 .. p0}, Lic/o;->e()V

    :cond_18
    :goto_9
    if-ltz v1, :cond_1d

    iget v3, v0, Lic/o;->n:I

    if-ne v3, v1, :cond_19

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-eq v2, v10, :cond_1d

    :cond_19
    iget-boolean v2, v0, Lic/o;->j:Z

    if-eqz v2, :cond_1a

    goto :goto_a

    :cond_1a
    invoke-virtual {v5}, Lcom/honeyspace/common/utils/AccessibilityUtils;->isScreenReaderEnabled()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-virtual {v11}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object v2

    if-nez v2, :cond_1b

    new-instance v2, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    invoke-direct {v2, v11, v11, v5}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/common/utils/AccessibilityUtils;)V

    invoke-virtual {v11, v2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->setDragAnnouncer(Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;)V

    :cond_1b
    invoke-virtual {v11}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->getDragAnnouncer()Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;

    move-result-object v2

    if-eqz v2, :cond_1c

    new-instance v3, Landroid/graphics/Point;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v4

    rem-int v4, v1, v4

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v5

    div-int v5, v1, v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/accessibility/DragAnnouncer;->enterNewCell(Landroid/graphics/Point;)V

    :cond_1c
    iget-object v2, v0, Lic/o;->p:Lkotlinx/coroutines/Job;

    if-nez v2, :cond_22

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "position : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lic/k;

    invoke-direct {v14, v0, v1, v8}, Lic/k;-><init>(Lic/o;ILkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v1

    iput-object v1, v0, Lic/o;->p:Lkotlinx/coroutines/Job;

    goto/16 :goto_c

    :cond_1d
    :goto_a
    return v10

    :cond_1e
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :pswitch_5
    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7, v1, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "ACTION_DRAG_STARTED: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v7, v1, v2}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->isInterestingData(Landroid/view/DragEvent;Lcom/honeyspace/sdk/HoneyType;)Z

    move-result v4

    if-eqz v4, :cond_23

    invoke-virtual {v7, v1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->getDragInfo(Landroid/view/DragEvent;)Lcom/honeyspace/ui/common/drag/DragInfo;

    move-result-object v4

    iput-object v4, v0, Lic/o;->r:Lcom/honeyspace/ui/common/drag/DragInfo;

    if-eqz v4, :cond_22

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lic/o;->i(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v11, v0, v10}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t(Ljava/util/ArrayList;Z)V

    invoke-virtual {v4, v2}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    new-instance v0, Lcom/honeyspace/common/reflection/ViewRootImplReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/ViewRootImplReflection;-><init>()V

    new-instance v2, Lcom/honeyspace/common/reflection/ViewReflection;

    invoke-direct {v2}, Lcom/honeyspace/common/reflection/ViewReflection;-><init>()V

    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_1f

    check-cast v3, Landroid/view/View;

    goto :goto_b

    :cond_1f
    move-object v3, v8

    :goto_b
    invoke-virtual {v2, v3}, Lcom/honeyspace/common/reflection/ViewReflection;->getViewRootImpl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v11}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/View;

    if-eqz v4, :cond_20

    move-object v8, v3

    check-cast v8, Landroid/view/View;

    :cond_20
    invoke-virtual {v0, v2, v8, v1}, Lcom/honeyspace/common/reflection/ViewRootImplReflection;->setDragFocus(Ljava/lang/Object;Landroid/view/View;Landroid/view/DragEvent;)V

    goto :goto_c

    :cond_21
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v4, v0}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-virtual {v11, v9}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->A(Z)V

    invoke-static {v11, v9, v8, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->s(Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;ILcom/honeyspace/sdk/source/entity/BaseItem;I)V

    :cond_22
    :goto_c
    move v9, v10

    :cond_23
    :goto_d
    return v9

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
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    const-string v1, "view"

    invoke-static {v8, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lfc/i;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    check-cast v1, Lfc/i;

    goto :goto_0

    :cond_0
    move-object v1, v3

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    goto :goto_1

    :cond_1
    move-object v1, v3

    :goto_1
    const/4 v10, 0x0

    if-eqz v1, :cond_d

    iget-object v2, v0, Lic/t;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    if-nez v2, :cond_2

    sget-object v2, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v2, v8}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v2

    iput-object v2, v0, Lic/t;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    :cond_2
    new-instance v2, Landroid/content/ClipDescription;

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.domain.model.HotseatItem"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lfc/i;

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/content/ClipDescription;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;)V

    new-instance v4, Landroid/content/Intent;

    invoke-direct {v4}, Landroid/content/Intent;-><init>()V

    const-string v5, "android.intent.extra.USER"

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    new-instance v11, Landroid/content/ClipData;

    new-instance v5, Landroid/content/ClipData$Item;

    invoke-direct {v5, v4}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    invoke-direct {v11, v2, v5}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    iget-object v12, v0, Lic/t;->A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {v12, v9, v8, v1}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->l(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)Ljava/util/ArrayList;

    move-result-object v13

    iget-object v1, v12, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v1, :cond_c

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    iget-object v6, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v6, v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(I)Lcom/honeyspace/sdk/database/entity/ItemData;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-eq v1, v2, :cond_5

    const-string v1, "Cancel drag because there is invalid drag item"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v10

    :cond_5
    invoke-static {v8, v13}, Lic/o;->l(Landroid/view/View;Ljava/util/ArrayList;)Lic/i;

    move-result-object v3

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    invoke-virtual {v1, v8, v3, v13, v10}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;

    move-result-object v14

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object/from16 v2, p1

    move-object v4, v13

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;ZILjava/lang/Object;)Landroid/view/View$DragShadowBuilder;

    move-result-object v1

    iput v9, v0, Lic/o;->n:I

    iget-object v4, v0, Lic/t;->G:Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    const/16 v2, 0x300

    const/4 v3, 0x1

    if-eqz v4, :cond_7

    new-instance v5, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v6, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v16, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v17, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x1c

    const/16 v22, 0x0

    move-object v15, v6

    invoke-direct/range {v15 .. v22}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v7, Lic/p;

    const/4 v9, 0x2

    invoke-direct {v7, v9, v0}, Lic/p;-><init>(ILjava/lang/Object;)V

    new-instance v9, Lla/f;

    const/4 v12, 0x5

    invoke-direct {v9, v12, v4, v0}, Lla/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v5, v13, v6, v7, v9}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    invoke-virtual {v8, v11, v14, v5, v2}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v6, 0x0

    new-instance v7, Lr9/p;

    invoke-direct {v7, v8, v1, v13, v0}, Lr9/p;-><init>(Landroid/view/View;Landroid/view/View$DragShadowBuilder;Ljava/util/ArrayList;Lic/t;)V

    const/4 v8, 0x2

    const/4 v9, 0x0

    move-object v5, v13

    invoke-static/range {v4 .. v9}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$DefaultImpls;->startDrag$default(Lcom/honeyspace/ui/common/drag/DragAnimationOperator;Ljava/util/ArrayList;FLum/a;ILjava/lang/Object;)V

    move v10, v3

    goto :goto_3

    :cond_6
    iget-object v0, v0, Lic/t;->C:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->invokeSkipScroll()V

    :goto_3
    return v10

    :cond_7
    new-instance v4, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v5, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v15, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v16, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x1c

    const/16 v21, 0x0

    move-object v14, v5

    invoke-direct/range {v14 .. v21}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v6, Lic/p;

    invoke-direct {v6, v3, v0}, Lic/p;-><init>(ILjava/lang/Object;)V

    new-instance v7, Lic/m;

    invoke-direct {v7, v3, v0}, Lic/m;-><init>(ILjava/lang/Object;)V

    invoke-direct {v4, v13, v5, v6, v7}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    invoke-virtual {v8, v11, v1, v4, v2}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v2, "startDragAndDrop cancelled"

    invoke-static {v0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :cond_8
    invoke-static {v13}, Lnm/m;->Q0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_9
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-static {v4}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_5

    :cond_b
    invoke-static {v13}, Lic/o;->i(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v12, v2, v3}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->t(Ljava/util/ArrayList;Z)V

    iput v9, v0, Lic/o;->n:I

    iput-boolean v10, v0, Lic/o;->k:Z

    :goto_6
    return v1

    :cond_c
    const-string v0, "viewModel"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_d
    return v10
.end method

.method public final f()V
    .locals 9

    iget-object v0, p0, Lic/t;->A:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->n:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->n0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v1, v1, Lcom/honeyspace/sdk/PopupFolderMode;

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lic/r;

    invoke-direct {v6, p0, v2}, Lic/r;-><init>(Lic/t;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void

    :cond_1
    const-string p0, "viewModel"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lic/t;->F:Ljava/lang/String;

    return-object p0
.end method
