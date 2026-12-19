.class public final Lla/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lla/b;
.implements Lcom/honeyspace/sdk/quickoption/DragListener;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final h:Ljava/util/ArrayList;

.field public final i:Ljava/util/ArrayList;

.field public final j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final k:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final l:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final m:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/ArrayList;Ljava/util/ArrayList;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/util/VibratorUtil;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItems"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageItems"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentHoney"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibratorUtil"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lla/h;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object p2, p0, Lla/h;->h:Ljava/util/ArrayList;

    iput-object p3, p0, Lla/h;->i:Ljava/util/ArrayList;

    iput-object p4, p0, Lla/h;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p5, p0, Lla/h;->k:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p6, p0, Lla/h;->l:Lcom/honeyspace/ui/common/util/VibratorUtil;

    const-string p1, "AppScreenLongClickAction"

    iput-object p1, p0, Lla/h;->m:Ljava/lang/String;

    return-void
.end method

.method public static b(Lla/h;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;Lcom/honeyspace/sdk/AppScreen$Select;Landroid/graphics/PointF;I)Z
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v9, p2

    and-int/lit8 v1, p5, 0x4

    if-eqz v1, :cond_0

    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    move-object v11, v1

    goto :goto_0

    :cond_0
    move-object/from16 v11, p3

    :goto_0
    and-int/lit8 v1, p5, 0x8

    const/16 v18, 0x0

    if-eqz v1, :cond_1

    move-object/from16 v15, v18

    goto :goto_1

    :cond_1
    move-object/from16 v15, p4

    :goto_1
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lcom/honeyspace/ui/common/util/VibratorUtil;->Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;->getVIBRATION_DRAG_AND_DROP()I

    move-result v1

    iget-object v2, v0, Lla/h;->l:Lcom/honeyspace/ui/common/util/VibratorUtil;

    invoke-virtual {v2, v9, v1}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback(Landroid/view/View;I)V

    new-instance v14, Landroid/content/ClipData;

    const-string v1, ""

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/content/ClipData$Item;

    invoke-direct {v3, v1}, Landroid/content/ClipData$Item;-><init>(Ljava/lang/CharSequence;)V

    invoke-direct {v14, v1, v2, v3}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    const/4 v13, 0x1

    new-array v10, v13, [Lcom/honeyspace/ui/common/drag/DragItem;

    new-instance v12, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1c

    const/4 v8, 0x0

    move-object v1, v12

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    const/4 v8, 0x0

    aput-object v12, v10, v8

    invoke-static {v10}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v12

    iget-object v10, v0, Lla/h;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v1, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->f0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v1

    if-ne v1, v13, :cond_2

    move v1, v13

    goto :goto_2

    :cond_2
    move v1, v8

    :goto_2
    iget-object v7, v0, Lla/h;->k:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v1, :cond_c

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_3

    const v3, 0x7f0a035b

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout;

    if-eqz v2, :cond_3

    invoke-static {v2}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v2

    goto :goto_3

    :cond_3
    move-object/from16 v2, v18

    :goto_3
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_4
    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v5, v4

    check-cast v5, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    if-eq v5, v1, :cond_5

    move v5, v13

    goto :goto_5

    :cond_5
    move v5, v8

    :goto_5
    if-eqz v5, :cond_4

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_6
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/source/entity/BaseItem;

    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, v0, Lla/h;->i:Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v4, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lga/a;

    iget-object v5, v5, Lga/a;->e:Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_8
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/honeypots/applist/presentation/ApplistCellLayout;

    const-string v5, "cellLayout"

    invoke-static {v4, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    move v6, v8

    :goto_7
    if-ge v6, v5, :cond_9

    invoke-virtual {v4, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v13

    const-string v8, "getChildAt(index)"

    invoke-static {v13, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v8, v13, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v8, :cond_a

    move-object v8, v13

    check-cast v8, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v8}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v8

    move-object/from16 p1, v1

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    if-ne v8, v1, :cond_b

    new-instance v1, Lcom/honeyspace/ui/common/drag/DragItem;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x1c

    const/16 v26, 0x0

    move-object/from16 v19, v1

    move-object/from16 v20, v13

    move-object/from16 v21, v2

    invoke-direct/range {v19 .. v26}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_a
    move-object/from16 p1, v1

    :cond_b
    :goto_8
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p1

    const/4 v8, 0x0

    const/4 v13, 0x1

    goto :goto_7

    :cond_c
    new-instance v3, Lla/e;

    invoke-direct {v3, v9, v12}, Lla/e;-><init>(Landroid/view/View;Ljava/util/ArrayList;)V

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    const/4 v2, 0x0

    invoke-virtual {v1, v9, v3, v12, v2}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;

    move-result-object v8

    const/16 v16, 0x0

    const/16 v6, 0x8

    const/4 v13, 0x0

    const/4 v5, 0x0

    const/16 v17, 0x0

    move-object/from16 v2, p2

    move-object v4, v12

    move-object/from16 v27, v7

    move-object/from16 v7, v17

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;ZILjava/lang/Object;)Landroid/view/View$DragShadowBuilder;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v2, v9}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v4, Lcom/honeyspace/sdk/HoneyType;->APPLIST:Lcom/honeyspace/sdk/HoneyType;

    const/4 v5, 0x0

    const/16 v6, 0x1c

    move-object v7, v10

    move-object v10, v3

    move-object/from16 v28, v12

    move-object v12, v4

    const/4 v4, 0x1

    move-object v4, v14

    move/from16 v14, v16

    move-object/from16 v29, v15

    move-object v15, v5

    move/from16 v16, v6

    invoke-direct/range {v10 .. v17}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    sget-object v5, Lcom/honeyspace/ui/common/drag/DragTriggerType;->HOLD:Lcom/honeyspace/ui/common/drag/DragTriggerType;

    invoke-virtual {v3, v5}, Lcom/honeyspace/ui/common/drag/DragType;->setDragTriggerType(Lcom/honeyspace/ui/common/drag/DragTriggerType;)V

    new-instance v5, Landroidx/compose/ui/platform/e;

    const/16 v6, 0x1b

    invoke-direct {v5, v6, v0}, Landroidx/compose/ui/platform/e;-><init>(ILjava/lang/Object;)V

    new-instance v6, Lla/f;

    const/4 v10, 0x0

    invoke-direct {v6, v10, v2, v0}, Lla/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragInfo;

    move-object/from16 v10, v28

    invoke-direct {v0, v10, v3, v5, v6}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->V()Z

    move-result v3

    if-eqz v3, :cond_e

    iget-object v3, v7, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->clipDataHelper:Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    if-eqz v3, :cond_d

    invoke-virtual {v3, v0}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setDragInfo(Lcom/honeyspace/ui/common/drag/DragInfo;)V

    goto :goto_9

    :cond_d
    const-string v0, "clipDataHelper"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v18

    :cond_e
    :goto_9
    const/16 v3, 0x300

    if-eqz v2, :cond_13

    invoke-virtual {v9, v4, v8, v0, v3}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_10

    move-object/from16 v0, v29

    if-eqz v0, :cond_f

    invoke-interface {v2}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->getDownTouchRawPos()Landroid/graphics/PointF;

    move-result-object v3

    if-eqz v3, :cond_f

    invoke-virtual {v3, v0}, Landroid/graphics/PointF;->set(Landroid/graphics/PointF;)V

    :cond_f
    const/4 v0, 0x0

    new-instance v3, Lla/g;

    const/4 v4, 0x0

    invoke-direct {v3, v9, v1, v4}, Lla/g;-><init>(Landroid/view/View;Landroid/view/View$DragShadowBuilder;I)V

    const/4 v1, 0x2

    const/4 v4, 0x0

    move-object/from16 p0, v2

    move-object/from16 p1, v10

    move/from16 p2, v0

    move-object/from16 p3, v3

    move/from16 p4, v1

    move-object/from16 p5, v4

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$DefaultImpls;->startDrag$default(Lcom/honeyspace/ui/common/drag/DragAnimationOperator;Ljava/util/ArrayList;FLum/a;ILjava/lang/Object;)V

    const/4 v13, 0x1

    goto :goto_a

    :cond_10
    move-object/from16 v0, v27

    const/4 v4, 0x0

    instance-of v1, v0, Lcom/honeyspace/ui/common/Scrollable;

    if-eqz v1, :cond_11

    move-object/from16 v18, v0

    check-cast v18, Lcom/honeyspace/ui/common/Scrollable;

    :cond_11
    if-eqz v18, :cond_12

    invoke-interface/range {v18 .. v18}, Lcom/honeyspace/ui/common/Scrollable;->skipScroll()V

    :cond_12
    move v13, v4

    goto :goto_a

    :cond_13
    invoke-virtual {v9, v4, v1, v0, v3}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v13

    if-eqz v13, :cond_14

    const/4 v0, 0x4

    invoke-virtual {v9, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_14
    :goto_a
    return v13
.end method


# virtual methods
.method public final a(Landroid/view/View;Lha/e;)Z
    .locals 10

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lla/h;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Select;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Select;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    const/4 v4, 0x0

    const/16 v5, 0x8

    move-object v0, p0

    move-object v2, p1

    invoke-static/range {v0 .. v5}, Lla/h;->b(Lla/h;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;Lcom/honeyspace/sdk/AppScreen$Select;Landroid/graphics/PointF;I)Z

    goto :goto_1

    :cond_0
    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    sget-object v2, Lcom/honeyspace/sdk/AppScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Drag;

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->v0:Lcom/honeyspace/sdk/HoneyState;

    instance-of v0, v0, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lla/h;->k:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "skip long click item state is in transition"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "skip long click item quickoption is showing"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lla/h;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->setDragListener$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;IILjava/lang/Object;)V

    iget-object v0, p0, Lla/h;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v3, p0, Lla/h;->k:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x38

    const/4 v9, 0x0

    move-object v1, p2

    move-object v2, p1

    move-object v8, v9

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_4
    :goto_1
    const/4 v0, 0x1

    :goto_2
    return v0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lla/h;->m:Ljava/lang/String;

    return-object p0
.end method

.method public final onChangeTargetScreen(Landroid/view/View;)V
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_0
    return-void
.end method

.method public final startDrag(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 6

    const-string p3, "iconItem"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "view"

    invoke-static {p2, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v5, 0x4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lla/h;->b(Lla/h;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;Lcom/honeyspace/sdk/AppScreen$Select;Landroid/graphics/PointF;I)Z

    move-result p0

    return p0
.end method
