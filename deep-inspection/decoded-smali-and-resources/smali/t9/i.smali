.class public final synthetic Lt9/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lt9/i;->e:I

    iput-object p2, p0, Lt9/i;->h:Ljava/lang/Object;

    iput-object p3, p0, Lt9/i;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 28

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    iget v1, v0, Lt9/i;->e:I

    const-string v3, "$holder"

    const-string v4, "it"

    const-string v5, "binding.icon"

    const-string v6, "longClick of "

    const-string v7, "$cardItem"

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    const-string v11, "this$0"

    iget-object v12, v0, Lt9/i;->i:Ljava/lang/Object;

    iget-object v0, v0, Lt9/i;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_8

    :pswitch_0
    check-cast v0, Lni/d;

    check-cast v12, Lni/c;

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lni/d;->m:Lni/a;

    if-eqz v0, :cond_0

    check-cast v0, Lhj/h;

    iget-object v0, v0, Lhj/h;->c:Lkotlin/jvm/internal/k;

    if-eqz v0, :cond_0

    iget-object v1, v12, Lni/c;->h:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    :cond_0
    return v10

    :pswitch_1
    check-cast v0, Lof/n2;

    move-object v3, v12

    check-cast v3, Llf/i0;

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$app"

    invoke-static {v3, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOnStateTransition()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "skip long click item state is in transition"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_1
    sget-object v1, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "skip long click item quickoption is showing"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    iget-object v1, v0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v5

    sget-object v6, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    const-string v1, "skip long click item in drag state"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->N()Lcom/honeyspace/sdk/HoneyState;

    move-result-object v5

    instance-of v5, v5, Lcom/honeyspace/sdk/OpenFolderMode;

    if-eqz v5, :cond_4

    const-string v1, "skip long click item in open folder mode"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v1

    if-ne v1, v10, :cond_5

    move v9, v10

    :cond_5
    if-eqz v9, :cond_6

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/quickoption/DragListener$DefaultImpls;->startDrag$default(Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;ILjava/lang/Object;)Z

    :goto_0
    move v9, v10

    goto :goto_1

    :cond_6
    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x18

    move-object/from16 v1, p1

    move-object v2, v4

    move-object v4, v5

    move v5, v6

    move v6, v7

    invoke-static/range {v0 .. v6}, Lof/n2;->t(Lof/n2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;ZI)Z

    move-result v9

    :goto_1
    return v9

    :pswitch_2
    move-object v2, v0

    check-cast v2, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

    check-cast v12, Lcom/honeyspace/ui/common/widget/BaseData;

    sget v0, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->k:I

    invoke-static {v2, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$baseData"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v2, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->h:Lum/a;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    goto :goto_2

    :cond_7
    move v0, v9

    :goto_2
    if-eqz v0, :cond_8

    goto/16 :goto_7

    :cond_8
    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e()Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object v0, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "context"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    goto/16 :goto_7

    :cond_9
    invoke-static {v2}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lef/k;

    if-eqz v0, :cond_f

    iget-object v0, v0, Lef/k;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz v0, :cond_f

    iget-object v1, v2, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    const-string v3, "preview"

    if-eqz v1, :cond_e

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->getHostView()Lgf/j;

    move-result-object v1

    if-eqz v1, :cond_a

    :goto_3
    move-object v14, v1

    goto :goto_4

    :cond_a
    iget-object v1, v2, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    if-eqz v1, :cond_d

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;->getImage()Landroid/widget/ImageView;

    move-result-object v1

    goto :goto_3

    :goto_4
    if-eqz v14, :cond_c

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Drag;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Drag;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->b(Lcom/honeyspace/sdk/HomeScreen;)V

    new-instance v1, Landroid/view/View$DragShadowBuilder;

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    if-eqz v4, :cond_b

    invoke-direct {v1, v4}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    new-instance v3, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v4, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v2, v12}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->c(Lcom/honeyspace/ui/common/widget/BaseData;)Lcom/honeyspace/sdk/source/entity/PendingItem;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x1c

    const/16 v23, 0x0

    const/16 v20, 0x0

    move-object v13, v4

    invoke-direct/range {v13 .. v20}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-static {v4}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v16

    new-instance v17, Lcom/honeyspace/ui/common/drag/DragType;

    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    sget-object v22, Lcom/honeyspace/sdk/HoneyType;->WIDGETLIST:Lcom/honeyspace/sdk/HoneyType;

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x1c

    const/16 v27, 0x0

    move-object/from16 v20, v17

    move-object/from16 v21, v4

    invoke-direct/range {v20 .. v27}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0xc

    const/16 v21, 0x0

    move-object v15, v3

    invoke-direct/range {v15 .. v21}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;ILkotlin/jvm/internal/f;)V

    const/16 v4, 0x200

    invoke-virtual {v2, v8, v1, v3, v4}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v1

    if-nez v1, :cond_c

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->b(Lcom/honeyspace/sdk/HomeScreen;)V

    goto :goto_5

    :cond_b
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_c
    :goto_5
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->n:Lcom/honeyspace/sdk/HoneyState;

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/widget/BaseData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "baseData.componentName.packageName"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v0, v1, v9}, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;->d(Lcom/honeyspace/sdk/HoneyState;Ljava/lang/String;Z)V

    goto :goto_6

    :cond_d
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_e
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    :cond_f
    :goto_6
    move v9, v10

    :goto_7
    return v9

    :pswitch_3
    check-cast v0, Lhc/u1;

    check-cast v12, Lyc/g;

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$item"

    invoke-static {v12, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v2, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v2

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "view as ViewGroup).getChildAt(0)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1, v12}, Lhc/u1;->a(Landroid/view/View;Lyc/g;)V

    return v10

    :pswitch_4
    check-cast v0, Leb/r2;

    check-cast v12, Lcb/n;

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "$iconItem"

    invoke-static {v12, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-virtual {v12}, Lcb/n;->e()I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "long clicked "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " rank: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v0, Leb/r2;->m:Lfb/g;

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v2, v12}, Lfb/g;->a(Landroid/view/View;Lcb/n;)V

    return v10

    :pswitch_5
    check-cast v0, Lu9/a;

    check-cast v12, Lu9/c;

    sget v1, Lu9/a;->l:I

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v12, Lu9/c;->d:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v12, Lu9/c;->x:Lum/e;

    if-eqz v1, :cond_10

    iget-object v0, v0, Lu9/a;->k:Landroidx/databinding/ViewDataBinding;

    check-cast v0, Ld9/e;

    iget-object v0, v0, Ld9/e;->e:Landroid/widget/ImageView;

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v0, v12}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    return v10

    :pswitch_6
    check-cast v0, Lu9/a;

    check-cast v12, Lu9/c;

    sget v1, Lu9/a;->l:I

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v7}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v12, Lu9/c;->d:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v12, Lu9/c;->x:Lum/e;

    if-eqz v1, :cond_11

    iget-object v0, v0, Lu9/a;->k:Landroidx/databinding/ViewDataBinding;

    check-cast v0, Ld9/c;

    iget-object v0, v0, Ld9/c;->e:Landroid/widget/ImageView;

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v0, v12}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    return v10

    :pswitch_7
    check-cast v0, Lt9/a;

    check-cast v12, Lt9/l;

    const-string v1, "$card"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, v0, Lt9/a;->l:Lum/c;

    if-eqz v0, :cond_12

    iget-object v1, v12, Lt9/l;->h:Ld9/m;

    iget-object v1, v1, Ld9/m;->i:Ld9/k;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    const-string v2, "binding.headerLayout.root"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    :cond_12
    return v9

    :goto_8
    check-cast v0, Lhj/r0;

    check-cast v12, Lhj/p0;

    invoke-static {v0, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v12, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    if-eqz v2, :cond_13

    move-object v8, v1

    check-cast v8, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    :cond_13
    if-nez v8, :cond_14

    goto :goto_9

    :cond_14
    invoke-virtual {v8, v9}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setFavorite(Z)V

    :goto_9
    iget-object v0, v0, Lhj/r0;->n:Lni/a;

    if-eqz v0, :cond_15

    check-cast v0, Lhj/h;

    iget-object v0, v0, Lhj/h;->c:Lkotlin/jvm/internal/k;

    if-eqz v0, :cond_15

    iget-object v1, v12, Lhj/p0;->i:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    :cond_15
    return v10

    nop

    :pswitch_data_0
    .packed-switch 0x0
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
