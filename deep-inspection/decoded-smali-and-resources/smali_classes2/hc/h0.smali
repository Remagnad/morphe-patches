.class public final Lhc/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;
.implements Lcom/honeyspace/sdk/quickoption/DragListener;
.implements Ljc/a;


# instance fields
.field public A:Lic/a;

.field public B:Lhc/b;

.field public final C:Lmm/j;

.field public final D:Lmm/j;

.field public E:Landroid/graphics/PointF;

.field public final F:Lhc/d0;

.field public final G:Lic/w;

.field public final e:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final j:Lcom/honeyspace/sdk/HoneySharedData;

.field public final k:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final l:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final m:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final n:Lcom/honeyspace/sdk/HoneyActionController;

.field public final o:Lcom/honeyspace/ui/common/LocatedAppBouncing;

.field public final p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

.field public final q:Lcom/honeyspace/ui/common/tips/TaskbarTips;

.field public final r:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final s:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public final t:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final u:Lcc/f;

.field public final v:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;

.field public final w:Lcom/honeyspace/ui/common/util/TaskbarUtil;

.field public final x:Ljava/lang/String;

.field public final y:Ljava/util/ArrayList;

.field public final z:Lcom/honeyspace/ui/common/touch/HomeKeyListener;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/ui/common/LocatedAppBouncing;Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;Lcom/honeyspace/ui/common/tips/TaskbarTips;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcc/f;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p12

    move-object/from16 v10, p13

    move-object/from16 v11, p14

    move-object/from16 v12, p15

    move-object/from16 v13, p16

    move-object/from16 v14, p17

    const-string v15, "parentHoney"

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "viewModel"

    invoke-static {v2, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "quickOptionUtil"

    invoke-static {v3, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "honeySharedData"

    invoke-static {v4, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "honeySystemSource"

    invoke-static {v5, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "shortcutDataSource"

    invoke-static {v6, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "honeyScreenManager"

    invoke-static {v7, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "honeyActionController"

    invoke-static {v8, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "combinedDexInfo"

    invoke-static {v9, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "deviceStatusSource"

    invoke-static {v10, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "vibratorUtil"

    invoke-static {v11, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "taskUtil"

    invoke-static {v12, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "sharedViewModel"

    invoke-static {v13, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "taskbarUtil"

    invoke-static {v14, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object v2, v0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-object v3, v0, Lhc/h0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v4, v0, Lhc/h0;->j:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v5, v0, Lhc/h0;->k:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v6, v0, Lhc/h0;->l:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    iput-object v7, v0, Lhc/h0;->m:Lcom/honeyspace/sdk/HoneyScreenManager;

    iput-object v8, v0, Lhc/h0;->n:Lcom/honeyspace/sdk/HoneyActionController;

    move-object/from16 v3, p9

    iput-object v3, v0, Lhc/h0;->o:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    move-object/from16 v3, p10

    iput-object v3, v0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    move-object/from16 v3, p11

    iput-object v3, v0, Lhc/h0;->q:Lcom/honeyspace/ui/common/tips/TaskbarTips;

    iput-object v9, v0, Lhc/h0;->r:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v10, v0, Lhc/h0;->s:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object v11, v0, Lhc/h0;->t:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object v12, v0, Lhc/h0;->u:Lcc/f;

    iput-object v13, v0, Lhc/h0;->v:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;

    iput-object v14, v0, Lhc/h0;->w:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    const-string v3, "HotseatAdapter"

    iput-object v3, v0, Lhc/h0;->x:Ljava/lang/String;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lhc/h0;->y:Ljava/util/ArrayList;

    new-instance v3, Lcom/honeyspace/ui/common/touch/HomeKeyListener;

    invoke-direct {v3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;-><init>()V

    iput-object v3, v0, Lhc/h0;->z:Lcom/honeyspace/ui/common/touch/HomeKeyListener;

    new-instance v3, Lhc/p;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lhc/p;-><init>(Lhc/h0;I)V

    invoke-static {v3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v3

    iput-object v3, v0, Lhc/h0;->C:Lmm/j;

    new-instance v3, Lhc/p;

    const/4 v4, 0x1

    invoke-direct {v3, v0, v4}, Lhc/p;-><init>(Lhc/h0;I)V

    invoke-static {v3}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v3

    iput-object v3, v0, Lhc/h0;->D:Lmm/j;

    new-instance v3, Lhc/d0;

    invoke-direct {v3, v0}, Lhc/d0;-><init>(Lhc/h0;)V

    iput-object v3, v0, Lhc/h0;->F:Lhc/d0;

    iput-object v0, v2, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->A0:Ljc/a;

    new-instance v2, Lic/w;

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->app_widget_start_drag_threshold_docked_taskbar:I

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-direct {v2, v1}, Lic/w;-><init>(I)V

    iput-object v2, v0, Lhc/h0;->G:Lic/w;

    return-void
.end method

.method public static t(Lhc/h0;Landroid/view/ViewGroup;I)V
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "viewGroup"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-nez p2, :cond_0

    iget-boolean p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz p0, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_2

    const/4 p2, 0x1

    iput p2, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Z:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Z:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    mul-int/2addr p0, p2

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    :cond_2
    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lfc/i;)V
    .locals 3

    instance-of v0, p2, Lfc/f;

    if-nez v0, :cond_0

    new-instance v0, Landroidx/picker/widget/o;

    const/4 v1, 0x5

    invoke-direct {v0, p0, p1, v1, p2}, Landroidx/picker/widget/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    iget-object v0, p0, Lhc/h0;->r:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget-object v1, p0, Lhc/h0;->z:Lcom/honeyspace/ui/common/touch/HomeKeyListener;

    if-eqz v0, :cond_1

    new-instance v0, Lhc/l;

    const/4 v2, 0x0

    invoke-direct {v0, p0, p2, v2}, Lhc/l;-><init>(Lhc/h0;Lfc/i;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Lhc/m;

    invoke-direct {v0, p0, p2, v2}, Lhc/m;-><init>(Lhc/h0;Lfc/i;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_0

    :cond_1
    new-instance v0, Lhc/l;

    const/4 v2, 0x1

    invoke-direct {v0, p0, p2, v2}, Lhc/l;-><init>(Lhc/h0;Lfc/i;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v0, Lhc/m;

    invoke-direct {v0, p0, p2, v2}, Lhc/m;-><init>(Lhc/h0;Lfc/i;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {p1, v1}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    :goto_0
    iget-object p0, p0, Lhc/h0;->B:Lhc/b;

    invoke-virtual {p1, p0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    return-void
.end method

.method public final b(Lfc/f;Lfc/i;)V
    .locals 10

    iget v0, p1, Lfc/f;->k:I

    iget-object v1, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    if-eqz p2, :cond_1

    invoke-virtual {v1, p2}, Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;->m(Lfc/i;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v3, v2, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "TargetPosition changed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v0

    :cond_1
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/4 v7, 0x0

    move v3, v0

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    invoke-virtual {p0, p1}, Lhc/h0;->c(Lfc/i;)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_2

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "onFolderItemAdded: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v2, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x18

    const/4 v9, 0x0

    move v4, v0

    invoke-static/range {v2 .. v9}, Lcom/honeyspace/ui/common/CellLayout;->addItem$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;IIIIILjava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public final c(Lfc/i;)Landroid/view/View;
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lfc/c;

    iget-object v4, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v5, v0, Lhc/h0;->r:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    const-string v6, "HoneyIcon is null..."

    const/4 v7, 0x2

    const/4 v8, 0x1

    const/4 v9, 0x0

    iget-object v10, v0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_7

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    const-string v12, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v11, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v11, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget-object v13, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v11, v13}, Lcom/honeyspace/sdk/source/entity/AppItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    new-array v7, v7, [Ljava/lang/Object;

    sget-object v13, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v7, v9

    new-instance v13, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v14

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lfc/m;

    if-eqz v14, :cond_0

    iget-object v14, v14, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_0

    :cond_0
    const/4 v14, 0x0

    :goto_0
    invoke-direct {v13, v14}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v11, v13}, Lcom/honeyspace/sdk/source/entity/AppItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v11, v7, v8

    invoke-static {v7}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v19

    iget-object v15, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v16, 0x0

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v17

    invoke-virtual {v11}, Lcom/honeyspace/sdk/source/entity/AppItem;->getId()I

    move-result v18

    const/16 v20, 0x1

    const/16 v21, 0x0

    invoke-static/range {v15 .. v21}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v7

    if-nez v7, :cond_1

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_1
    invoke-interface {v7}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v6

    iget-boolean v7, v1, Lfc/i;->i:Z

    const-string v13, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    if-eqz v7, :cond_6

    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object v7

    const v14, 0x7fffffff

    const/4 v15, -0x1

    invoke-virtual {v7, v14, v9, v15}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getRunningTasks(IZI)[Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v7

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v14

    instance-of v14, v14, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v14, :cond_4

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v14

    invoke-static {v14, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v14, v15}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskId(I)V

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v14

    invoke-static {v14, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v14}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v14

    invoke-virtual {v14}, Ljava/util/ArrayList;->clear()V

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v14

    invoke-static {v14, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v14, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v15

    invoke-static {v15, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v15, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v15

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v15

    iget-object v3, v0, Lhc/h0;->u:Lcc/f;

    invoke-virtual {v3, v15}, Lcc/f;->c(Landroid/content/ComponentName;)Z

    move-result v3

    invoke-virtual {v14, v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->setMultiInstance(Z)V

    const-string v3, "tasks"

    invoke-static {v7, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v3, v7

    move v14, v9

    :goto_1
    if-ge v14, v3, :cond_4

    aget-object v15, v7, v14

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-static {v8, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v15, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v9}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v9

    if-eqz v9, :cond_2

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    const/4 v9, 0x0

    :goto_2
    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-static {v8, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v8

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v8

    invoke-static {v15}, Lcom/honeyspace/common/reflection/RunningTaskInfoExtensionKt;->getUserId(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v9

    if-ne v8, v9, :cond_3

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-static {v8, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget v9, v15, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-virtual {v8, v9}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskId(I)V

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-static {v8, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Lcom/honeyspace/sdk/source/entity/AppItem;

    iget v9, v15, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-virtual {v8, v9}, Lcom/honeyspace/sdk/source/entity/AppItem;->addTaskId(I)Z

    :cond_3
    add-int/lit8 v14, v14, 0x1

    const/4 v8, 0x1

    const/4 v9, 0x0

    goto :goto_1

    :cond_4
    invoke-static {v6, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v6

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-static {v7, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-lez v7, :cond_5

    const/4 v8, 0x1

    goto :goto_3

    :cond_5
    const/4 v8, 0x0

    :goto_3
    invoke-virtual {v3, v8}, Lcom/honeyspace/ui/common/iconview/IconView;->updateRunningCueVisibility(Z)V

    :cond_6
    sget-object v3, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->Companion:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;

    invoke-virtual {v3, v11, v6}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion;->attach(Lcom/honeyspace/sdk/source/entity/AppItem;Landroid/view/View;)V

    invoke-static {v6, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v6

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v7

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v7

    invoke-virtual {v3, v7}, Lcom/honeyspace/ui/common/iconview/IconView;->setDockedTaskbarChild(Z)V

    goto/16 :goto_9

    :cond_7
    instance-of v3, v1, Lfc/f;

    if-eqz v3, :cond_c

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.FolderItem"

    invoke-static {v3, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v8, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3, v8}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    new-array v8, v7, [Ljava/lang/Object;

    sget-object v9, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x0

    aput-object v9, v8, v11

    new-instance v9, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v11

    invoke-interface {v11}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lfc/m;

    if-eqz v11, :cond_8

    iget-object v11, v11, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_4

    :cond_8
    const/4 v11, 0x0

    :goto_4
    invoke-direct {v9, v11}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v9}, Lcom/honeyspace/sdk/source/entity/FolderItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "folder style : "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v21, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    new-instance v9, Lhc/r;

    invoke-direct {v9, v0, v3}, Lhc/r;-><init>(Lhc/h0;Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    iget-boolean v11, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v11, :cond_9

    const/4 v7, 0x5

    :cond_9
    move/from16 v23, v7

    iget-object v7, v0, Lhc/h0;->v:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;

    iget-object v11, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;->i:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v12, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v11, v12, :cond_a

    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;->k:Ljava/util/LinkedHashSet;

    goto :goto_5

    :cond_a
    iget-object v7, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatSharedViewModel;->j:Ljava/util/LinkedHashSet;

    :goto_5
    move-object/from16 v24, v7

    const/16 v25, 0x0

    iget-boolean v7, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p0:Z

    const/16 v27, 0x20

    const/16 v28, 0x0

    new-instance v11, Lcom/honeyspace/sdk/source/entity/FolderOption;

    move-object/from16 v19, v11

    move-object/from16 v20, v3

    move-object/from16 v22, v9

    move/from16 v26, v7

    invoke-direct/range {v19 .. v28}, Lcom/honeyspace/sdk/source/entity/FolderOption;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZILkotlin/jvm/internal/f;)V

    const/4 v7, 0x1

    aput-object v11, v8, v7

    invoke-static {v8}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v23

    iget-object v7, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v20, 0x0

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v21

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v22

    const/16 v24, 0x1

    const/16 v25, 0x0

    move-object/from16 v19, v7

    invoke-static/range {v19 .. v25}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-nez v3, :cond_b

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_7

    :cond_b
    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    goto/16 :goto_8

    :cond_c
    instance-of v3, v1, Lfc/h;

    if-eqz v3, :cond_d

    invoke-virtual/range {p0 .. p1}, Lhc/h0;->j(Lfc/i;)Landroid/view/View;

    move-result-object v6

    goto/16 :goto_9

    :cond_d
    instance-of v3, v1, Lfc/e;

    if-eqz v3, :cond_e

    invoke-virtual/range {p0 .. p1}, Lhc/h0;->j(Lfc/i;)Landroid/view/View;

    move-result-object v6

    goto :goto_9

    :cond_e
    instance-of v3, v1, Lfc/d;

    if-eqz v3, :cond_11

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppsButtonItem"

    invoke-static {v3, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;

    new-array v7, v7, [Ljava/lang/Object;

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v9

    invoke-interface {v9}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lfc/m;

    if-eqz v9, :cond_f

    iget-object v9, v9, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_6

    :cond_f
    const/4 v9, 0x0

    :goto_6
    invoke-direct {v8, v9}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v8}, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    new-instance v9, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Lcom/honeyspace/ui/common/iconview/AllAppsIconSupplier;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v9}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    const/4 v8, 0x1

    aput-object v3, v7, v8

    invoke-static {v7}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v23

    iget-object v3, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v20, 0x0

    sget-object v7, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v24, 0x5

    const/16 v25, 0x0

    move-object/from16 v19, v3

    invoke-static/range {v19 .. v25}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v3

    if-nez v3, :cond_10

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_7
    const/4 v6, 0x0

    goto :goto_9

    :cond_10
    invoke-interface {v3}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v3

    const-string v6, "apps Button created"

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_8
    move-object v6, v3

    :goto_9
    move-object v7, v6

    const/4 v8, 0x0

    goto/16 :goto_c

    :cond_11
    instance-of v3, v1, Lfc/g;

    if-eqz v3, :cond_21

    invoke-virtual/range {p1 .. p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.PairAppsItem"

    invoke-static {v3, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    iget-object v8, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v3, v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    new-array v7, v7, [Ljava/lang/Object;

    sget-object v8, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x0

    aput-object v8, v7, v9

    new-instance v8, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v9

    invoke-interface {v9}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lfc/m;

    if-eqz v9, :cond_12

    iget-object v9, v9, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_a

    :cond_12
    const/4 v9, 0x0

    :goto_a
    invoke-direct {v8, v9}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v3, v8}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v8, 0x1

    aput-object v3, v7, v8

    invoke-static {v7}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v23

    iget-object v7, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v20, 0x0

    sget-object v8, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v21

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getId()I

    move-result v22

    const/16 v24, 0x1

    const/16 v25, 0x0

    move-object/from16 v19, v7

    invoke-static/range {v19 .. v25}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v7

    if-nez v7, :cond_13

    invoke-static {v0, v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v6, 0x0

    const/4 v8, 0x0

    goto :goto_b

    :cond_13
    invoke-interface {v7}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v6

    invoke-static {v6}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x0

    new-instance v7, Lhc/t;

    const/4 v8, 0x0

    invoke-direct {v7, v0, v3, v6, v8}, Lhc/t;-><init>(Lhc/h0;Lcom/honeyspace/sdk/source/entity/PairAppsItem;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/16 v23, 0x3

    const/16 v24, 0x0

    move-object/from16 v22, v7

    invoke-static/range {v19 .. v24}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_b
    move-object v7, v6

    :goto_c
    if-eqz v7, :cond_20

    instance-of v3, v7, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v3, :cond_14

    move-object v6, v7

    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    iget-boolean v9, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    invoke-virtual {v6, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->setTaskbarIcon(Z)V

    :cond_14
    invoke-virtual {v7, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, v7, v1}, Lhc/h0;->a(Landroid/view/View;Lfc/i;)V

    if-eqz v3, :cond_15

    move-object v6, v7

    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_d

    :cond_15
    move-object v6, v8

    :goto_d
    if-eqz v6, :cond_16

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v6

    goto :goto_e

    :cond_16
    move-object v6, v8

    :goto_e
    if-nez v6, :cond_17

    goto :goto_f

    :cond_17
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setAdjustIconSize(Z)V

    :goto_f
    if-eqz v3, :cond_18

    move-object v3, v7

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_10

    :cond_18
    move-object v3, v8

    :goto_10
    if-nez v3, :cond_19

    goto :goto_11

    :cond_19
    invoke-virtual {v5}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    invoke-virtual {v3, v5}, Lcom/honeyspace/ui/common/iconview/IconView;->setDockedTaskbarChild(Z)V

    :goto_11
    instance-of v3, v7, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz v3, :cond_1a

    move-object v3, v7

    check-cast v3, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    move-object v9, v3

    goto :goto_12

    :cond_1a
    move-object v9, v8

    :goto_12
    if-eqz v9, :cond_1f

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v3

    instance-of v4, v1, Lfc/f;

    if-eqz v4, :cond_1b

    const-string v3, "Home_Folder"

    goto :goto_13

    :cond_1b
    instance-of v4, v1, Lfc/d;

    if-eqz v4, :cond_1c

    move-object v3, v8

    goto :goto_13

    :cond_1c
    if-eqz v3, :cond_1d

    const-string v3, "Shortcut_HomeOnly"

    goto :goto_13

    :cond_1d
    const-string v3, "Shortcut"

    :goto_13
    if-eqz v2, :cond_1e

    move-object v2, v1

    check-cast v2, Lfc/c;

    iget-object v2, v2, Lfc/c;->j:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    goto :goto_14

    :cond_1e
    move-object v2, v8

    :goto_14
    new-instance v8, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    sget-object v4, Lhc/s;->e:Lhc/s;

    iget-object v5, v0, Lhc/h0;->F:Lhc/d0;

    iget-object v6, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object v0, v8

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-interface {v9, v8}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    :cond_1f
    move-object v3, v7

    goto :goto_15

    :cond_20
    move-object v3, v8

    :goto_15
    return-object v3

    :cond_21
    new-instance v0, Landroidx/fragment/app/y;

    invoke-direct {v0}, Landroidx/fragment/app/y;-><init>()V

    throw v0
.end method

.method public final d(Lfc/i;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 2

    const-string v0, "item"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "notifyLocateApp() item: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", itemInFolder: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of v0, p1, Lfc/c;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lhc/h0;->e(Lfc/i;)Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Lcom/honeyspace/sdk/ItemSearchable;

    invoke-interface {p1, p2}, Lcom/honeyspace/sdk/ItemSearchable;->locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    iget-object p0, p0, Lhc/h0;->o:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/LocatedAppBouncing;->setLocatedApp(Lcom/honeyspace/sdk/ItemSearchable;)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Lfc/f;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lhc/h0;->e(Lfc/i;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    if-eqz p0, :cond_1

    check-cast p0, Lcom/honeyspace/sdk/ItemSearchable;

    invoke-interface {p0, p2}, Lcom/honeyspace/sdk/ItemSearchable;->locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final e(Lfc/i;)Lcom/honeyspace/sdk/Honey;
    .locals 4

    iget-object p0, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    if-ne v1, v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    if-eqz v2, :cond_0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    check-cast v0, Lcom/honeyspace/sdk/Honey;

    return-object v0
.end method

.method public final f(Ljava/util/ArrayList;Ljc/c;)V
    .locals 4

    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {p0, v1}, Lhc/h0;->g(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getRemoveAnimation$default(Lcom/honeyspace/ui/common/iconview/IconView;Lum/a;ILjava/lang/Object;)Landroid/animation/AnimatorSet;

    move-result-object v2

    :cond_0
    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    goto :goto_0

    :cond_1
    new-instance p0, Lm6/s;

    const/16 p1, 0x8

    invoke-direct {p0, p1, p2}, Lm6/s;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, p0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->start()V

    return-void
.end method

.method public final g(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 5

    iget-object p0, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "getChildAt(index)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v3, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v3, :cond_0

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v3

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v3, v4, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/h0;->x:Ljava/lang/String;

    return-object p0
.end method

.method public final h()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lhc/h0;->D:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/log/SALogging;

    return-object p0
.end method

.method public final i()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final j(Lfc/i;)Landroid/view/View;
    .locals 12

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.ShortcutItem"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    iget-object v0, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Q:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4, v1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-instance v2, Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->K()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfc/m;

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lfc/m;->i:Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    invoke-direct {v2, v0}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v4, v2}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    const/4 v0, 0x1

    aput-object v4, v1, v0

    invoke-static {v1}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v9

    iget-object v5, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v6, 0x0

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getId()I

    move-result v8

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-nez v0, :cond_1

    const-string p1, "HoneyIcon is null..."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3

    :cond_1
    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lhc/u;

    const/4 v7, 0x0

    move-object v2, v10

    move-object v3, p0

    move-object v5, v0

    move-object v6, p1

    invoke-direct/range {v2 .. v7}, Lhc/u;-><init>(Lhc/h0;Lcom/honeyspace/sdk/source/entity/ShortcutItem;Landroid/view/View;Lfc/i;Lkotlin/coroutines/Continuation;)V

    const/4 p0, 0x3

    const/4 p1, 0x0

    move-object v5, v1

    move-object v6, v8

    move-object v7, v9

    move-object v8, v10

    move v9, p0

    move-object v10, p1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_2
    return-object v0
.end method

.method public final k(Ljava/util/ArrayList;Z)V
    .locals 2

    const-string v0, "newItems"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance v1, Landroidx/compose/ui/platform/j;

    invoke-direct {v1, p0, p1, p2}, Landroidx/compose/ui/platform/j;-><init>(Lhc/h0;Ljava/util/ArrayList;Z)V

    const-string p0, "hotseat setItems"

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public final l(Lfc/i;Lum/a;)V
    .locals 4

    iget-object p0, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/honeyspace/sdk/Honey;

    instance-of v3, v2, Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v3, :cond_1

    move-object v1, v2

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyPot;

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    invoke-virtual {p1}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v2

    if-ne v1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    move-object v1, v0

    :cond_3
    check-cast v1, Lcom/honeyspace/sdk/Honey;

    if-eqz v1, :cond_4

    invoke-interface {v1, p2}, Lcom/honeyspace/sdk/Honey;->onDataChanged(Lum/a;)V

    :cond_4
    return-void
.end method

.method public final m(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;I)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-virtual {v3}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->v()V

    invoke-virtual {v3, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->w(Landroid/view/View;)V

    iget-object v3, v0, Lhc/h0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v3}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    iget-object v3, v0, Lhc/h0;->m:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->isOpenFolderMode()Z

    move-result v4

    if-eqz v4, :cond_1

    instance-of v4, v2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz v4, :cond_1

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v3, v4, :cond_0

    sget-object v3, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    goto :goto_0

    :cond_0
    sget-object v3, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    :goto_0
    move-object v5, v3

    iget-object v4, v0, Lhc/h0;->m:Lcom/honeyspace/sdk/HoneyScreenManager;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/16 v15, 0x1fe

    const/16 v16, 0x0

    invoke-static/range {v4 .. v16}, Lcom/honeyspace/sdk/HoneyScreenManager$DefaultImpls;->gotoScreenWithAnimation$default(Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/sdk/HoneyState;FZZZZZJFILjava/lang/Object;)V

    :cond_1
    iget-object v3, v0, Lhc/h0;->G:Lic/w;

    invoke-virtual {v3}, Lic/w;->b()V

    new-instance v4, Landroid/graphics/PointF;

    iget v5, v3, Lic/w;->h:F

    iget v3, v3, Lic/w;->i:F

    invoke-direct {v4, v5, v3}, Landroid/graphics/PointF;-><init>(FF)V

    move/from16 v3, p3

    invoke-virtual {v0, v2, v1, v3, v4}, Lhc/h0;->startDrag(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z

    return-void
.end method

.method public final n(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lfc/i;IZ)Z
    .locals 15

    move-object v0, p0

    move-object/from16 v2, p1

    move/from16 v1, p4

    iget-object v3, v0, Lhc/h0;->r:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v0, Lhc/h0;->m:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->isAddWidgetState()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v4, v5, :cond_0

    sget-object v4, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    goto :goto_0

    :cond_0
    sget-object v4, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    :goto_0
    invoke-interface {v3, v4}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    invoke-virtual {p0}, Lhc/h0;->h()Lcom/honeyspace/common/log/SALogging;

    move-result-object v5

    iget-object v3, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "900"

    const-string v8, "D072"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v13, 0x38

    const/4 v14, 0x0

    invoke-static/range {v5 .. v14}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_2
    instance-of v3, v2, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v3, :cond_5

    if-eqz p5, :cond_4

    iget-object v3, v0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-boolean v3, v3, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-eqz v3, :cond_3

    iget-object v0, v0, Lhc/h0;->A:Lic/a;

    if-eqz v0, :cond_5

    const/4 v3, 0x0

    invoke-interface {v0, v2, v1, v3}, Lic/a;->b(Landroid/view/View;ILandroid/graphics/PointF;)Z

    move-result v0

    goto :goto_2

    :cond_3
    iget-object v3, v0, Lhc/h0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    move-object/from16 v4, p2

    invoke-interface {v3, p0, v4, v2, v1}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->setDragListener(Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;I)V

    iget-object v1, v0, Lhc/h0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v3, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x38

    const/4 v8, 0x0

    move-object v0, v1

    move-object/from16 v1, p3

    move-object/from16 v2, p1

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    goto :goto_1

    :cond_4
    iget-object v1, v0, Lhc/h0;->i:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v3, v0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x38

    const/4 v8, 0x0

    move-object v0, v1

    move-object/from16 v1, p3

    move-object/from16 v2, p1

    invoke-static/range {v0 .. v8}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_5
    :goto_1
    const/4 v0, 0x1

    :goto_2
    return v0
.end method

.method public final o(I)V
    .locals 12

    iget-object v0, p0, Lhc/h0;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Lfc/i;

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->INSTANCE:Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;

    iget-object v2, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    const-string v5, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadgeCreator;->create(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {p0, v4}, Lhc/h0;->e(Lfc/i;)Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    instance-of v2, v1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v2, :cond_0

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lhc/e0;

    const/4 v7, 0x0

    move-object v2, v10

    move-object v3, p0

    move v6, p1

    invoke-direct/range {v2 .. v7}, Lhc/e0;-><init>(Lhc/h0;Lfc/i;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;ILkotlin/coroutines/Continuation;)V

    const/4 v2, 0x3

    const/4 v11, 0x0

    move-object v6, v1

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move v10, v2

    invoke-static/range {v6 .. v11}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final onChangeTargetScreen(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/quickoption/DragListener$DefaultImpls;->onChangeTargetScreen(Lcom/honeyspace/sdk/quickoption/DragListener;Landroid/view/View;)V

    return-void
.end method

.method public final p(I)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v2, p1

    iget-object v1, v0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-static {v1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v1

    sget-object v3, Lfa/d;->x:Lfa/d;

    invoke-static {v1, v3}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object v1

    new-instance v15, Lcn/f;

    invoke-direct {v15, v1}, Lcn/f;-><init>(Lcn/g;)V

    :goto_0
    invoke-virtual {v15}, Lcn/f;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v15}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v14, v1

    check-cast v14, Lcom/honeyspace/ui/common/iconview/IconView;

    iget-object v1, v0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lfc/i;

    invoke-virtual {v4}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v5

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    if-eqz v4, :cond_0

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    :goto_2
    check-cast v3, Lfc/i;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-nez v1, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setIconSize(I)V

    :cond_4
    :goto_3
    invoke-virtual {v14}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x0

    move-object/from16 v19, v14

    move-object/from16 v14, v16

    const/16 v17, 0x0

    move/from16 v16, v17

    move-object/from16 v20, v15

    move/from16 v15, v17

    const/16 v17, 0x7ffe

    const/16 v18, 0x0

    move v0, v2

    move/from16 v2, p1

    invoke-static/range {v1 .. v18}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v1

    move-object/from16 v2, v19

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v1

    instance-of v1, v1, Lcom/honeyspace/ui/common/iconview/IconSupplier;

    if-eqz v1, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconSupplier()Lx0/h;

    move-result-object v1

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconSupplier"

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconSupplier;

    invoke-interface {v1, v0}, Lcom/honeyspace/ui/common/iconview/IconSupplier;->updateIconSize(I)V

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    :cond_5
    move v2, v0

    move-object/from16 v15, v20

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public final q(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 22

    const-string v0, "iconStyle"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v0, v0, Lhc/h0;->y:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfc/i;

    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    invoke-virtual {v2}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v4, :cond_0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getDrawablePadding()I

    move-result v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x7fde

    const/16 v21, 0x0

    invoke-static/range {v4 .. v21}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v3, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final r()V
    .locals 4

    iget-object v0, p0, Lhc/h0;->y:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Lhc/h0;->p:Lcom/honeyspace/ui/honeypots/hotseat/presentation/HotseatCellLayout;

    invoke-static {p0, v1, v0}, Lhc/h0;->t(Lhc/h0;Landroid/view/ViewGroup;I)V

    invoke-static {v1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object v0

    invoke-virtual {v0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget-object v3, p0, Lhc/h0;->h:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v3, v3, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->Z:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setScaleY(F)V

    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final s(Lcom/honeyspace/sdk/source/entity/IconItem;Z)Lmm/n;
    .locals 9

    iget-object v0, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const v1, 0x7f0a035b

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    invoke-static {v0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v0

    if-eqz v0, :cond_1

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lhc/h0;->g(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object p0

    new-instance p2, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v2, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v3, Lcom/honeyspace/sdk/HoneyType;->HOTSEAT:Lcom/honeyspace/sdk/HoneyType;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1c

    const/4 v8, 0x0

    move-object v1, p2

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    invoke-virtual {v0, p1, p0, p2}, Lcom/honeyspace/ui/common/MultiSelectPanel;->addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragType;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    :goto_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final startDrag(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 2

    const-string v0, "iconItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hotseatdnd - override startDrag called "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;

    if-eqz p1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    sget-object p1, Lcom/honeyspace/ui/common/util/VibratorUtil;->Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;->getVIBRATION_DRAG_AND_DROP()I

    move-result p1

    iget-object v0, p0, Lhc/h0;->t:Lcom/honeyspace/ui/common/util/VibratorUtil;

    invoke-virtual {v0, p2, p1}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback(Landroid/view/View;I)V

    iget-object p1, p0, Lhc/h0;->A:Lic/a;

    instance-of v0, p1, Lic/t;

    if-eqz v0, :cond_1

    check-cast p1, Lic/t;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    iget v0, p1, Lic/o;->m:I

    invoke-virtual {p1, v0}, Lic/o;->r(I)V

    :cond_2
    iget-object p1, p0, Lhc/h0;->e:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.hotseat.presentation.DragOperationHoneyPot"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lhc/e;

    invoke-virtual {p1}, Lhc/e;->b()V

    iget-object p0, p0, Lhc/h0;->A:Lic/a;

    if-eqz p0, :cond_3

    invoke-interface {p0, p2, p3, p4}, Lic/a;->b(Landroid/view/View;ILandroid/graphics/PointF;)Z

    :cond_3
    const/4 p0, 0x1

    return p0
.end method
