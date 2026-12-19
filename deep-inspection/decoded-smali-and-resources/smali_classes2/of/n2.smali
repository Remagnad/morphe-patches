.class public final Lof/n2;
.super Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
.source "SourceFile"

# interfaces
.implements Lpf/n;
.implements Lcom/honeyspace/sdk/quickoption/DragListener;


# instance fields
.field public final A:Ljava/util/ArrayList;

.field public final B:Ljava/util/ArrayList;

.field public final C:Lcom/honeyspace/ui/common/touch/HomeKeyListener;

.field public final D:Lof/z1;

.field public final E:Lmm/j;

.field public final F:Lof/z1;

.field public final G:Lof/z1;

.field public final H:Lof/z1;

.field public I:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

.field public final e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

.field public final h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

.field public final i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

.field public final j:Landroidx/lifecycle/LifecycleOwner;

.field public final k:Lcom/honeyspace/sdk/HoneyActionController;

.field public final l:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final m:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

.field public final n:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

.field public final o:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

.field public final p:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final q:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final r:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

.field public final s:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public final t:Lcom/honeyspace/ui/common/LocatedAppBouncing;

.field public final u:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final v:Lcom/honeyspace/sdk/HoneySharedData;

.field public final w:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field public final x:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;

.field public final y:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Landroidx/lifecycle/LifecycleOwner;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/pagereorder/PageReorder;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/ui/common/LocatedAppBouncing;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;Lcom/honeyspace/common/utils/CoverSyncHelper;)V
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

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p13

    move-object/from16 v13, p15

    move-object/from16 v14, p16

    move-object/from16 v15, p17

    move-object/from16 v0, p18

    const-string v0, "viewModel"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "frvModel"

    invoke-static {v2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appWidgetHost"

    invoke-static {v3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "workspacePotLifeCycle"

    invoke-static {v4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyActionController"

    invoke-static {v5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetSizeUtil"

    invoke-static {v7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "resizableFrameHolder"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetFocusOutlineHolder"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentHoney"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibratorUtil"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sharedViewModel"

    move-object/from16 v15, p18

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    move-object/from16 v15, p19

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;-><init>()V

    move-object/from16 v0, p0

    move-object/from16 v15, p18

    iput-object v1, v0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iput-object v2, v0, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    iput-object v3, v0, Lof/n2;->i:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    iput-object v4, v0, Lof/n2;->j:Landroidx/lifecycle/LifecycleOwner;

    iput-object v5, v0, Lof/n2;->k:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object v6, v0, Lof/n2;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object v7, v0, Lof/n2;->m:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iput-object v8, v0, Lof/n2;->n:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    iput-object v9, v0, Lof/n2;->o:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    iput-object v10, v0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object v11, v0, Lof/n2;->q:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    move-object/from16 v2, p12

    iput-object v2, v0, Lof/n2;->r:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iput-object v12, v0, Lof/n2;->s:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    move-object/from16 v2, p14

    iput-object v2, v0, Lof/n2;->t:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    iput-object v13, v0, Lof/n2;->u:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object v14, v0, Lof/n2;->v:Lcom/honeyspace/sdk/HoneySharedData;

    move-object/from16 v2, p17

    iput-object v2, v0, Lof/n2;->w:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    iput-object v15, v0, Lof/n2;->x:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;

    move-object/from16 v2, p19

    iput-object v2, v0, Lof/n2;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const-string v2, "WorkspaceFastRecyclerViewAdapter"

    iput-object v2, v0, Lof/n2;->z:Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lof/n2;->A:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lof/n2;->B:Ljava/util/ArrayList;

    new-instance v3, Lcom/honeyspace/ui/common/touch/HomeKeyListener;

    invoke-direct {v3}, Lcom/honeyspace/ui/common/touch/HomeKeyListener;-><init>()V

    iput-object v3, v0, Lof/n2;->C:Lcom/honeyspace/ui/common/touch/HomeKeyListener;

    new-instance v3, Lof/z1;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lof/z1;-><init>(Lof/n2;I)V

    iput-object v3, v0, Lof/n2;->D:Lof/z1;

    new-instance v5, Lof/e2;

    invoke-direct {v5, v0, v4}, Lof/e2;-><init>(Lof/n2;I)V

    invoke-static {v5}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v4

    iput-object v4, v0, Lof/n2;->E:Lmm/j;

    new-instance v4, Lof/z1;

    const/4 v5, 0x2

    invoke-direct {v4, v0, v5}, Lof/z1;-><init>(Lof/n2;I)V

    iput-object v4, v0, Lof/n2;->F:Lof/z1;

    new-instance v5, Lof/z1;

    const/4 v6, 0x1

    invoke-direct {v5, v0, v6}, Lof/z1;-><init>(Lof/n2;I)V

    iput-object v5, v0, Lof/n2;->G:Lof/z1;

    new-instance v6, Lof/z1;

    const/4 v7, 0x3

    invoke-direct {v6, v0, v7}, Lof/z1;-><init>(Lof/n2;I)V

    iput-object v6, v0, Lof/n2;->H:Lof/z1;

    new-instance v7, Lof/d2;

    invoke-direct {v7, v0}, Lof/d2;-><init>(Lof/n2;)V

    new-instance v8, Lof/m2;

    invoke-direct {v8, v0}, Lof/m2;-><init>(Lof/n2;)V

    iput-object v8, v0, Lof/n2;->I:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iput-object v0, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->T1:Lpf/n;

    iget-object v0, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v0, v3}, Landroidx/databinding/ObservableList;->addOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v3, v4}, Landroidx/databinding/ObservableList;->addOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a1:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v3, v5}, Landroidx/databinding/ObservableList;->addOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v3, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c1:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v3, v6}, Landroidx/databinding/ObservableList;->addOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v1, v1, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->g1:Landroidx/databinding/ObservableInt;

    invoke-virtual {v1, v7}, Landroidx/databinding/BaseObservable;->addOnPropertyChangedCallback(Landroidx/databinding/Observable$OnPropertyChangedCallback;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static final a(Lof/n2;Landroid/content/Context;ILandroid/graphics/Point;Llf/h0;Landroid/view/View;)Z
    .locals 7

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;

    invoke-direct {v0, p1}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2, p3}, Lcom/honeyspace/ui/common/widget/WidgetManagerHelper;->getLauncherAppWidgetInfo(ILandroid/graphics/Point;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p2

    const/4 p3, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/appwidget/AppWidgetProviderInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/String;

    move-result-object p1

    move-object v4, p1

    goto :goto_0

    :cond_0
    move-object v4, p3

    :goto_0
    if-eqz v4, :cond_1

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v4, p4, Llf/h0;->x:Ljava/lang/String;

    :cond_1
    iget-object p1, p0, Lof/n2;->u:Lcom/honeyspace/ui/common/util/VibratorUtil;

    const/4 p2, 0x0

    const/4 v0, 0x2

    invoke-static {p1, p5, p2, v0, p3}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V

    const/4 v5, 0x0

    const/16 v6, 0x10

    move-object v0, p0

    move-object v1, p5

    move-object v2, p4

    move-object v3, p4

    invoke-static/range {v0 .. v6}, Lof/n2;->t(Lof/n2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;ZI)Z

    move-result p0

    return p0
.end method

.method public static f(Lof/n2;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Llf/h0;Ljava/lang/Boolean;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;I)V
    .locals 7

    and-int/lit8 v0, p5, 0x4

    if-eqz v0, :cond_0

    sget-object p3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    :cond_0
    move-object v4, p3

    and-int/lit8 p3, p5, 0x8

    if-eqz p3, :cond_1

    const/4 p4, 0x0

    :cond_1
    move-object v5, p4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p3, "item"

    invoke-static {p2, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p3, Lcom/honeyspace/ui/common/trace/TraceUtils;->INSTANCE:Lcom/honeyspace/ui/common/trace/TraceUtils;

    new-instance p4, Leb/k2;

    const/4 v6, 0x2

    move-object v0, p4

    move-object v1, p1

    move-object v2, p2

    move-object v3, p0

    invoke-direct/range {v0 .. v6}, Leb/k2;-><init>(Landroid/view/KeyEvent$Callback;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const-string p0, "addWidget"

    invoke-virtual {p3, p0, p4}, Lcom/honeyspace/ui/common/trace/TraceUtils;->setTag(Ljava/lang/String;Lum/a;)Ljava/lang/Object;

    return-void
.end method

.method public static t(Lof/n2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;ZI)Z
    .locals 10

    move-object v7, p0

    move-object v2, p2

    and-int/lit8 v0, p6, 0x8

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move-object v8, v0

    goto :goto_0

    :cond_0
    move-object v8, p4

    :goto_0
    and-int/lit8 v0, p6, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    move v0, p5

    :goto_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v3, v2, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v3, :cond_3

    instance-of v3, v2, Llf/i0;

    if-eqz v3, :cond_3

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v4

    invoke-virtual {p0, v4}, Lof/n2;->q(I)Lkf/k;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "startQuickOption failed pageId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const-string v3, "page.wsCellLayout"

    iget-object v4, v4, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-static {v4, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p2}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    sget v5, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->I:I

    invoke-virtual {v4, v3, v1}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->I(IZ)V

    :cond_3
    if-nez v0, :cond_4

    iget-object v0, v7, Lof/n2;->q:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p2

    move-object v3, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->setDragListener$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;IILjava/lang/Object;)V

    :cond_4
    iget-object v1, v7, Lof/n2;->q:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v4, v7, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v0, 0x30

    const/4 v9, 0x0

    move-object v2, p3

    move-object v3, p1

    move-object v5, v8

    move v8, v0

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    const/4 v1, 0x1

    :goto_2
    return v1
.end method


# virtual methods
.method public final addPage(Landroidx/recyclerview/widget/t2;I)V
    .locals 2

    check-cast p1, Lof/n1;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lof/r1;

    iget-object v1, p0, Lof/n2;->B:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    invoke-virtual {v1, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p2, p1}, Lof/n2;->v(II)V

    return-void
.end method

.method public final b(Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 1

    const-string v0, "dropTarget"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lof/n2;->s(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V

    return-void
.end method

.method public final bindEmptyViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 2

    check-cast p1, Lof/n1;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lof/r1;

    if-eqz v0, :cond_0

    check-cast p1, Lof/r1;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    iget-object p1, p1, Lof/r1;->h:Lkf/k;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p1, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v0, "holder.binding.wsCellLayout"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setPageInfo position="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->setPageIndex(I)V

    :cond_0
    return-void
.end method

.method public final bindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 8

    check-cast p1, Lof/n1;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lof/r1;

    if-eqz v0, :cond_9

    check-cast p1, Lof/r1;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    iget-object p1, p1, Lof/r1;->h:Lkf/k;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p1, Lkf/k;->m:Ljava/lang/Integer;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v3, p1

    check-cast v3, Lkf/l;

    iput-object v2, v3, Lkf/k;->m:Ljava/lang/Integer;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bindViewHolder position="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", pageId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    :goto_0
    iget-object v0, p1, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v2, "holder.binding.wsCellLayout"

    invoke-static {v0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lkf/k;->m:Ljava/lang/Integer;

    if-nez p1, :cond_2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :cond_2
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setPageInfo position="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->setPageIndex(I)V

    iget-object p2, p0, Lof/n2;->A:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->c()I

    move-result v3

    if-ne v3, p1, :cond_4

    const/4 v3, 0x1

    goto :goto_2

    :cond_4
    const/4 v3, 0x0

    :goto_2
    if-eqz v3, :cond_3

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Llf/i0;

    instance-of v1, p2, Llf/h0;

    if-eqz v1, :cond_6

    move-object v4, p2

    check-cast v4, Llf/h0;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xc

    move-object v2, p0

    move-object v3, v0

    invoke-static/range {v2 .. v7}, Lof/n2;->f(Lof/n2;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Llf/h0;Ljava/lang/Boolean;Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;I)V

    goto :goto_3

    :cond_6
    instance-of v1, p2, Llf/g0;

    if-eqz v1, :cond_7

    check-cast p2, Llf/g0;

    invoke-virtual {p0, p2, v0}, Lof/n2;->d(Llf/g0;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V

    goto :goto_3

    :cond_7
    invoke-virtual {p0, v0, p2}, Lof/n2;->r(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Llf/i0;)V

    goto :goto_3

    :cond_8
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_9
    return-void
.end method

.method public final c(Llf/i0;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 2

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

    instance-of v0, p1, Llf/b0;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lof/n2;->h(Llf/i0;)Lcom/honeyspace/sdk/Honey;

    move-result-object p1

    if-eqz p1, :cond_1

    check-cast p1, Lcom/honeyspace/sdk/ItemSearchable;

    invoke-interface {p1, p2}, Lcom/honeyspace/sdk/ItemSearchable;->locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    iget-object p0, p0, Lof/n2;->t:Lcom/honeyspace/ui/common/LocatedAppBouncing;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/LocatedAppBouncing;->setLocatedApp(Lcom/honeyspace/sdk/ItemSearchable;)V

    goto :goto_0

    :cond_0
    instance-of v0, p1, Llf/d0;

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lof/n2;->h(Llf/i0;)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    if-eqz p0, :cond_1

    check-cast p0, Lcom/honeyspace/sdk/ItemSearchable;

    invoke-interface {p0, p2}, Lcom/honeyspace/sdk/ItemSearchable;->locateApp(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final changePage(II)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    if-ne p2, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changePage - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-static {p1, p2}, Ljava/lang/Integer;->min(II)I

    move-result v0

    invoke-static {p1, p2}, Ljava/lang/Integer;->max(II)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lof/n2;->v(II)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final clearPages()V
    .locals 1

    iget-object v0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object p0, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V

    return-void
.end method

.method public final createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 6

    const-string v0, "parent"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lof/n2;->j:Landroidx/lifecycle/LifecycleOwner;

    iget-object v1, p0, Lof/n2;->h:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    const/4 v2, 0x0

    iget-object v3, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    if-nez p2, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v4, Lkf/k;->o:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v4

    const v5, 0x7f0d0242

    invoke-static {p2, v5, p1, v2, v4}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lkf/k;

    move-object p2, p1

    check-cast p2, Lkf/l;

    iget-object v2, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object v2, p2, Lkf/k;->n:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p1, v3}, Lkf/k;->e(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    invoke-virtual {p1, v1}, Lkf/k;->d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V

    move-object p2, p1

    check-cast p2, Lkf/l;

    iget-object v1, p0, Lof/n2;->r:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iput-object v1, p2, Lkf/k;->k:Lcom/honeyspace/ui/common/pagereorder/PageReorder;

    iget-object p2, p0, Lof/n2;->m:Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;

    iget-object v1, p1, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v1, p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->setWidgetSizeUtil(Lcom/honeyspace/ui/common/widget/WidgetSizeUtil;)V

    iget-object p2, p0, Lof/n2;->n:Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    invoke-virtual {v1, p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->setResizableFrameHolder(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;)V

    iget-object p2, p0, Lof/n2;->o:Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;

    invoke-virtual {v1, p2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->setWidgetFocusOutlineHolder(Lcom/honeyspace/ui/common/widget/WidgetFocusOutlineHolder;)V

    iget-object p2, v3, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/Point;

    if-eqz p2, :cond_0

    iget v2, p2, Landroid/graphics/Point;->x:I

    iget p2, p2, Landroid/graphics/Point;->y:I

    invoke-virtual {v1, v2, p2}, Lcom/honeyspace/ui/common/CellLayout;->setGridSize(II)V

    :cond_0
    sget-object p2, Lof/a;->e:Lof/a;

    invoke-virtual {p1, p2}, Lkf/k;->c(Lof/a;)V

    invoke-virtual {p1, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p2, Lof/r1;

    invoke-direct {p2, p0, p1}, Lof/r1;-><init>(Lof/n2;Lkf/k;)V

    goto :goto_0

    :cond_1
    const/4 v4, 0x1

    if-ne p2, v4, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v4, Lkf/i;->l:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v4

    const v5, 0x7f0d0130

    invoke-static {p2, v5, p1, v2, v4}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lkf/i;

    invoke-virtual {p1, v3}, Lkf/i;->f(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    invoke-virtual {p1, v1}, Lkf/i;->d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V

    sget-object p2, Lof/a;->h:Lof/a;

    invoke-virtual {p1, p2}, Lkf/i;->c(Lof/a;)V

    invoke-virtual {p1, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p2, Lof/q1;

    invoke-direct {p2, p0, p1}, Lof/q1;-><init>(Lof/n2;Lkf/i;)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    sget p2, Lkf/c;->l:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object p2

    const v4, 0x7f0d00b7

    invoke-static {p0, v4, p1, v2, p2}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lkf/c;

    invoke-virtual {p0, v3}, Lkf/c;->e(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    invoke-virtual {p0, v1}, Lkf/c;->d(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;)V

    sget-object p1, Lof/a;->i:Lof/a;

    invoke-virtual {p0, p1}, Lkf/c;->c(Lof/a;)V

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p2, Lof/p1;

    invoke-direct {p2, p0}, Lof/p1;-><init>(Lkf/c;)V

    :goto_0
    return-object p2
.end method

.method public final d(Llf/g0;Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;

    new-instance v3, Ln8/b;

    const/16 v4, 0xa

    invoke-direct {v3, v4, v0}, Ln8/b;-><init>(ILjava/lang/Object;)V

    invoke-direct {v2, v3}, Lcom/honeyspace/sdk/source/entity/StackedWidgetCallback;-><init>(Lum/e;)V

    invoke-static {v2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v9

    iget-object v5, v0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v6, 0x0

    sget-object v2, Lcom/honeyspace/sdk/HoneyType;->STACKEDWIDGET:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v7

    iget-object v2, v1, Llf/g0;->w:Llf/g0;

    iget v8, v2, Llf/g0;->m:I

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v9

    iget v3, v1, Llf/g0;->n:I

    iget-object v4, v0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v5, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v5, Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->x:I

    iget v6, v1, Llf/g0;->q:I

    sub-int/2addr v5, v6

    invoke-static {v3, v5}, Ljava/lang/Integer;->min(II)I

    move-result v3

    iput v3, v1, Llf/g0;->n:I

    iget v3, v1, Llf/g0;->o:I

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->D1:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v4, Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    iget v5, v1, Llf/g0;->r:I

    sub-int/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Integer;->min(II)I

    move-result v8

    iput v8, v1, Llf/g0;->o:I

    iget v5, v1, Llf/g0;->q:I

    iget v6, v1, Llf/g0;->r:I

    iget v7, v1, Llf/g0;->n:I

    move-object/from16 v3, p2

    move-object v4, v9

    invoke-virtual/range {v3 .. v8}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;->addItem(Landroid/view/View;IIII)V

    instance-of v3, v9, Lcom/honeyspace/ui/common/widget/SpannableView;

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    move-object v3, v9

    check-cast v3, Lcom/honeyspace/ui/common/widget/SpannableView;

    goto :goto_0

    :cond_0
    move-object v3, v4

    :goto_0
    if-eqz v3, :cond_1

    iget v5, v1, Llf/g0;->n:I

    iget v6, v1, Llf/g0;->o:I

    new-instance v7, Lr8/g;

    const/4 v8, 0x2

    invoke-direct {v7, v0, v9, v8}, Lr8/g;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;I)V

    invoke-interface {v3, v5, v6, v7}, Lcom/honeyspace/ui/common/widget/SpannableView;->updateWidgetSize(IILum/g;)V

    :cond_1
    invoke-static {v9}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v10

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lof/s1;

    invoke-direct {v13, v0, v1, v4}, Lof/s1;-><init>(Lof/n2;Llf/g0;Lkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v3, Lof/m1;

    invoke-direct {v3, v0, v2, v1, v9}, Lof/m1;-><init>(Lof/n2;Lcom/honeyspace/sdk/Honey;Llf/g0;Landroid/view/View;)V

    invoke-virtual {v9, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v3, Lka/b;

    const/4 v4, 0x3

    invoke-direct {v3, v0, v2, v4, v1}, Lka/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v9, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_2
    return-void
.end method

.method public final findCloseTarget(Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;Lan/c;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 10

    const-string v0, "targetItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageList"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Llf/b0;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Llf/b0;

    iget-object v0, v0, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {p2, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v4, p2

    check-cast v4, Lnm/t;

    invoke-virtual {v4}, Lnm/t;->a()I

    move-result v4

    iget-object v5, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v5, v4}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    new-instance p2, Ljava/util/ArrayList;

    invoke-static {v2, v3}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {p2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {p0, v3}, Lof/n2;->q(I)Lkf/k;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move-object v2, v1

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkf/k;

    if-eqz v3, :cond_3

    iget-object v3, v3, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const/4 v5, 0x0

    :goto_3
    if-ge v5, v4, :cond_3

    invoke-virtual {v3, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const-string v7, "getChildAt(index)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v7, v6, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v7, :cond_4

    move-object v7, v6

    check-cast v7, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v7}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v8

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v9

    invoke-interface {v9}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v9

    if-ne v8, v9, :cond_4

    invoke-interface {v7}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v2

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "findCloseTarget : "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v2, v6

    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_5
    if-eqz v2, :cond_6

    new-instance v1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    instance-of p0, p1, Llf/f0;

    invoke-direct {v1, v2, v0, p0}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;-><init>(Landroid/view/View;Landroid/content/ComponentName;Z)V

    :cond_6
    return-object v1
.end method

.method public final g(I)Lcom/honeyspace/sdk/Honey;
    .locals 4

    iget-object p0, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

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
    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v1

    if-ne v1, p1, :cond_2

    const/4 v2, 0x1

    :cond_2
    if-eqz v2, :cond_0

    move-object v1, v0

    :cond_3
    check-cast v1, Lcom/honeyspace/sdk/Honey;

    return-object v1
.end method

.method public final getItemCount()I
    .locals 2

    iget-object p0, p0, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-static {p0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Llf/i0;

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final getSharedData()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lof/n2;->v:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lof/n2;->z:Ljava/lang/String;

    return-object p0
.end method

.method public final getUniversalSwitchAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;
    .locals 0

    iget-object p0, p0, Lof/n2;->I:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-object p0
.end method

.method public final getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 1

    if-ltz p1, :cond_1

    iget-object p0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lof/n1;

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method public final h(Llf/i0;)Lcom/honeyspace/sdk/Honey;
    .locals 4

    iget-object p0, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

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

    invoke-virtual {p1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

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

.method public final i(Ljava/util/ArrayList;)V
    .locals 5

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Llf/i0;

    invoke-virtual {p0, v0}, Lof/n2;->h(Llf/i0;)Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    const/4 v2, 0x0

    iget-object v3, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v4, 0x2

    invoke-static {v3, v0, v1, v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-void
.end method

.method public final isPlusCelllayoutHolderView(I)Z
    .locals 0

    iget-object p0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    if-ne p1, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final l(Llf/i0;Lum/a;)V
    .locals 0

    invoke-virtual {p1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p1

    invoke-virtual {p0, p1}, Lof/n2;->g(I)Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0, p2}, Lcom/honeyspace/sdk/Honey;->onDataChanged(Lum/a;)V

    :cond_0
    return-void
.end method

.method public final n()Lcom/honeyspace/ui/common/MultiSelectPanel;
    .locals 2

    iget-object p0, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getParent()Lcom/honeyspace/sdk/Honey;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_0

    const v1, 0x7f0a035b

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/FrameLayout;

    if-eqz p0, :cond_0

    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object p0

    move-object v0, p0

    :cond_0
    return-object v0
.end method

.method public final onChangeTargetScreen(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/quickoption/DragListener$DefaultImpls;->onChangeTargetScreen(Lcom/honeyspace/sdk/quickoption/DragListener;Landroid/view/View;)V

    return-void
.end method

.method public final q(I)Lkf/k;
    .locals 3

    iget-object p0, p0, Lof/n2;->B:Ljava/util/ArrayList;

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

    check-cast v2, Lof/r1;

    iget-object v2, v2, Lof/r1;->h:Lkf/k;

    iget-object v2, v2, Lkf/k;->m:Ljava/lang/Integer;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-ne v2, p1, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_0

    goto :goto_2

    :cond_3
    move-object v0, v1

    :goto_2
    check-cast v0, Lof/r1;

    if-eqz v0, :cond_4

    iget-object v1, v0, Lof/r1;->h:Lkf/k;

    :cond_4
    return-object v1
.end method

.method public final r(Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;Llf/i0;)V
    .locals 33

    move-object/from16 v6, p0

    move-object/from16 v14, p2

    invoke-virtual/range {p2 .. p2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    const-string v7, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v0, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v8, v6, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v1, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->d0:Landroidx/lifecycle/MutableLiveData;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->setMultiSelectMode(Landroidx/lifecycle/MutableLiveData;)V

    invoke-virtual/range {p2 .. p2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    iget-object v2, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    const/4 v9, 0x0

    if-eqz v2, :cond_0

    iget-object v15, v2, Llf/s;->p:Lcom/honeyspace/sdk/source/entity/IconStyle;

    if-eqz v15, :cond_0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x7fff

    const/16 v32, 0x0

    invoke-static/range {v15 .. v32}, Lcom/honeyspace/sdk/source/entity/IconStyle;->copy$default(Lcom/honeyspace/sdk/source/entity/IconStyle;IZIIIIFZFFFILandroid/graphics/Point;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v9

    :goto_0
    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    instance-of v10, v14, Llf/b0;

    const/4 v11, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eqz v10, :cond_1

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v11

    move-object v2, v14

    check-cast v2, Llf/b0;

    iget-object v2, v2, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    aput-object v2, v1, v0

    invoke-static {v1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_1
    move-object/from16 v19, v0

    goto/16 :goto_3

    :cond_1
    instance-of v2, v14, Llf/d0;

    if-eqz v2, :cond_3

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->FOLDER:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v11

    new-instance v2, Lcom/honeyspace/sdk/source/entity/FolderOption;

    move-object v3, v14

    check-cast v3, Llf/d0;

    iget-object v3, v3, Llf/d0;->m:Lcom/honeyspace/sdk/source/entity/FolderItem;

    sget-object v17, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    new-instance v4, Lof/a2;

    invoke-direct {v4, v6, v3}, Lof/a2;-><init>(Lof/n2;Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    const/16 v19, 0x0

    iget-object v5, v6, Lof/n2;->x:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;

    iget-object v12, v5, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;->o:Lcom/honeyspace/sdk/database/field/DisplayType;

    sget-object v13, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v12, v13, :cond_2

    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;->r:Ljava/util/LinkedHashSet;

    goto :goto_2

    :cond_2
    iget-object v5, v5, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceSharedViewModel;->q:Ljava/util/LinkedHashSet;

    :goto_2
    move-object/from16 v20, v5

    iget-object v5, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->h0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Boolean;

    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v21

    iget-boolean v5, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X1:Z

    move-object v15, v2

    move-object/from16 v16, v3

    move-object/from16 v18, v4

    move/from16 v22, v5

    invoke-direct/range {v15 .. v22}, Lcom/honeyspace/sdk/source/entity/FolderOption;-><init>(Lcom/honeyspace/sdk/source/entity/FolderItem;Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/source/action/FolderPreClickListener;ILjava/util/Set;ZZ)V

    aput-object v2, v1, v0

    invoke-static {v1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_1

    :cond_3
    instance-of v2, v14, Llf/c0;

    if-eqz v2, :cond_4

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v11

    move-object v2, v14

    check-cast v2, Llf/c0;

    iget-object v2, v2, Llf/c0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    aput-object v2, v1, v0

    invoke-static {v1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto :goto_1

    :cond_4
    instance-of v2, v14, Llf/e0;

    if-eqz v2, :cond_5

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->PAIR_APPS:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v11

    move-object v2, v14

    check-cast v2, Llf/e0;

    iget-object v2, v2, Llf/e0;->m:Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    aput-object v2, v1, v0

    invoke-static {v1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_1

    :cond_5
    instance-of v2, v14, Llf/f0;

    if-eqz v2, :cond_6

    new-array v1, v1, [Ljava/lang/Object;

    sget-object v2, Lcom/honeyspace/sdk/database/field/ItemType;->SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v11

    move-object v2, v14

    check-cast v2, Llf/f0;

    iget-object v2, v2, Llf/f0;->m:Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    aput-object v2, v1, v0

    invoke-static {v1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    goto/16 :goto_1

    :cond_6
    sget-object v0, Lnm/o;->e:Lnm/o;

    goto/16 :goto_1

    :goto_3
    instance-of v12, v14, Llf/d0;

    if-eqz v12, :cond_7

    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    goto :goto_4

    :cond_7
    sget-object v0, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    :goto_4
    if-eqz v12, :cond_8

    invoke-virtual/range {p2 .. p2}, Llf/i0;->getId()I

    move-result v1

    goto :goto_5

    :cond_8
    invoke-virtual/range {p2 .. p2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    :goto_5
    move/from16 v18, v1

    iget-object v15, v6, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/16 v16, 0x0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v17

    const/16 v20, 0x1

    const/16 v21, 0x0

    invoke-static/range {v15 .. v21}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v13

    if-eqz v13, :cond_f

    invoke-static {v13}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v17, 0x0

    new-instance v18, Lof/g2;

    const/4 v5, 0x0

    move-object/from16 v0, v18

    move-object/from16 v1, p2

    move-object v2, v13

    move-object/from16 v3, p0

    move-object/from16 v4, p1

    invoke-direct/range {v0 .. v5}, Lof/g2;-><init>(Llf/i0;Landroid/view/View;Lof/n2;Lcom/honeyspace/ui/common/CellLayout;Lkotlin/coroutines/Continuation;)V

    const/16 v19, 0x3

    const/16 v20, 0x0

    invoke-static/range {v15 .. v20}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual/range {p2 .. p2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    instance-of v0, v0, Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-nez v0, :cond_9

    move-object v0, v13

    goto :goto_6

    :cond_9
    move-object v0, v9

    :goto_6
    if-eqz v0, :cond_a

    new-instance v1, Lv1/d;

    const/16 v2, 0x18

    invoke-direct {v1, v2, v6, v14}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_a
    new-instance v0, Lt9/i;

    const/4 v1, 0x6

    invoke-direct {v0, v1, v6, v14}, Lt9/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v13, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v0, Landroidx/picker/widget/f;

    const/4 v1, 0x3

    invoke-direct {v0, v1, v6, v14}, Landroidx/picker/widget/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v13, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object v0, v6, Lof/n2;->C:Lcom/honeyspace/ui/common/touch/HomeKeyListener;

    invoke-virtual {v13, v0}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-boolean v0, v14, Llf/i0;->h:Z

    if-eqz v0, :cond_b

    iget v0, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I1:F

    iget v1, v8, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J1:F

    invoke-virtual/range {p2 .. p2}, Llf/i0;->d()I

    move-result v19

    invoke-virtual/range {p2 .. p2}, Llf/i0;->e()I

    move-result v20

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0xe0

    const/16 v25, 0x0

    const/16 v22, 0x0

    move-object/from16 v15, p1

    move-object/from16 v16, v13

    move/from16 v17, v0

    move/from16 v18, v1

    invoke-static/range {v15 .. v25}, Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;FFIIIIZILjava/lang/Object;)V

    iput-boolean v11, v14, Llf/i0;->h:Z

    invoke-virtual/range {p2 .. p2}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    invoke-static {v0, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getDrag()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    goto :goto_7

    :cond_b
    invoke-virtual/range {p2 .. p2}, Llf/i0;->d()I

    move-result v17

    invoke-virtual/range {p2 .. p2}, Llf/i0;->e()I

    move-result v18

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x18

    const/16 v22, 0x0

    move-object/from16 v15, p1

    move-object/from16 v16, v13

    invoke-static/range {v15 .. v22}, Lcom/honeyspace/ui/common/CellLayout;->addItem$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;IIIIILjava/lang/Object;)V

    :goto_7
    instance-of v0, v13, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz v0, :cond_10

    move-object v0, v13

    check-cast v0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    iget-object v1, v6, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v12, :cond_c

    const-string v1, "Home_Folder"

    goto :goto_8

    :cond_c
    if-eqz v1, :cond_d

    const-string v1, "Shortcut_HomeOnly"

    goto :goto_8

    :cond_d
    const-string v1, "Shortcut"

    :goto_8
    if-eqz v10, :cond_e

    move-object v2, v14

    check-cast v2, Llf/b0;

    iget-object v2, v2, Llf/b0;->m:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    move-object v9, v2

    :cond_e
    new-instance v2, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    sget-object v11, Lof/h2;->e:Lof/h2;

    iget-object v12, v6, Lof/n2;->I:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object v13, v6, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object v7, v2

    move-object/from16 v8, p2

    move-object v10, v1

    invoke-direct/range {v7 .. v13}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-interface {v0, v2}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    goto :goto_9

    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " is null"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_10
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "inflateAndAddIcon, item="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method public final release()V
    .locals 3

    iget-object v0, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0:Landroidx/databinding/ObservableArrayList;

    iget-object v2, p0, Lof/n2;->D:Lof/z1;

    invoke-interface {v1, v2}, Landroidx/databinding/ObservableList;->removeOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->Y0:Landroidx/databinding/ObservableArrayList;

    iget-object v2, p0, Lof/n2;->F:Lof/z1;

    invoke-interface {v1, v2}, Landroidx/databinding/ObservableList;->removeOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->a1:Landroidx/databinding/ObservableArrayList;

    iget-object v2, p0, Lof/n2;->G:Lof/z1;

    invoke-interface {v1, v2}, Landroidx/databinding/ObservableList;->removeOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->c1:Landroidx/databinding/ObservableArrayList;

    iget-object p0, p0, Lof/n2;->H:Lof/z1;

    invoke-interface {v0, p0}, Landroidx/databinding/ObservableList;->removeOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    return-void
.end method

.method public final removePage(I)V
    .locals 3

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removePage - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, p0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, p1, v1}, Lof/n2;->v(II)V

    return-void
.end method

.method public final s(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V
    .locals 12

    sget-object v0, Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;->INSTANCE:Lcom/honeyspace/ui/common/drag/DropTarget$Workspace;

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    sget-object p1, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/drag/DragInfo;->from(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragInfo;->getDragItems()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/ui/common/drag/DragItem;

    iget-object v0, p0, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Llf/i0;

    invoke-virtual {v3}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v3, v4, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_2

    goto :goto_2

    :cond_4
    move-object v1, v2

    :goto_2
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result p2

    invoke-virtual {p0, p2}, Lof/n2;->q(I)Lkf/k;

    move-result-object p2

    if-nez p2, :cond_5

    invoke-virtual {v1}, Llf/i0;->c()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onDrop failed by invalid pageId ="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    instance-of v0, v4, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v0, :cond_6

    move-object v0, v4

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 v3, -0x1

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setContainerItemId(I)V

    :cond_6
    sget-object v0, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v0, v4}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->finish()V

    :cond_7
    iget-object v3, p2, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    iget-object p2, p0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    iget v5, p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->I1:F

    iget v6, p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->J1:F

    invoke-virtual {v1}, Llf/i0;->d()I

    move-result v7

    invoke-virtual {v1}, Llf/i0;->e()I

    move-result v8

    invoke-virtual {v1}, Llf/i0;->getSpanX()I

    move-result v9

    invoke-virtual {v1}, Llf/i0;->getSpanY()I

    move-result v10

    instance-of v0, v1, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v0, :cond_8

    iget-object v2, p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->K1:Landroid/graphics/Point;

    :cond_8
    move-object v11, v2

    invoke-virtual/range {v3 .. v11}, Lcom/honeyspace/ui/common/CellLayout;->dropViewToCell(Landroid/view/View;FFIIIILandroid/graphics/Point;)V

    goto/16 :goto_0

    :cond_9
    :goto_3
    return-void
.end method

.method public final setUniversalSwitchAction(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lof/n2;->I:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-void
.end method

.method public final startDrag(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v1, p4

    const-string v2, "iconItem"

    invoke-static {v9, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "view"

    invoke-static {v10, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/ui/common/util/VibratorUtil;->Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;->getVIBRATION_DRAG_AND_DROP()I

    move-result v2

    iget-object v3, v0, Lof/n2;->u:Lcom/honeyspace/ui/common/util/VibratorUtil;

    invoke-virtual {v3, v10, v2}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback(Landroid/view/View;I)V

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    instance-of v3, v9, Lcom/honeyspace/sdk/source/entity/SpannableItem;

    if-eqz v3, :cond_0

    goto :goto_0

    :cond_0
    move-object v3, v10

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result v3

    const-string v4, "iconsize"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    const-string v4, "id"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    instance-of v3, v9, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz v3, :cond_1

    move-object v3, v9

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "className"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v4

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "packageName"

    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v3

    const-string v4, "user"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_1
    :goto_0
    new-instance v3, Landroid/content/ClipData$Item;

    invoke-direct {v3, v2}, Landroid/content/ClipData$Item;-><init>(Landroid/content/Intent;)V

    const-string v4, "text/plain"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    new-instance v11, Landroid/content/ClipData;

    const/4 v12, 0x1

    invoke-virtual {v2, v12}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v2, v4, v3}, Landroid/content/ClipData;-><init>(Ljava/lang/CharSequence;[Ljava/lang/String;Landroid/content/ClipData$Item;)V

    const/4 v14, 0x2

    const/4 v15, 0x0

    if-eqz v1, :cond_3

    instance-of v2, v10, Lcom/honeyspace/ui/common/widget/SpannableView;

    if-eqz v2, :cond_2

    new-array v2, v14, [I

    invoke-virtual {v10, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v3, Landroid/graphics/Point;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    aget v5, v2, v15

    int-to-float v5, v5

    sub-float/2addr v4, v5

    float-to-int v4, v4

    iget v1, v1, Landroid/graphics/PointF;->y:F

    aget v2, v2, v12

    int-to-float v2, v2

    sub-float/2addr v1, v2

    float-to-int v1, v1

    invoke-direct {v3, v4, v1}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    move-object v8, v3

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    :goto_2
    new-array v7, v12, [Lcom/honeyspace/ui/common/drag/DragItem;

    new-instance v16, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v17, 0x18

    const/16 v18, 0x0

    move-object/from16 v1, v16

    move-object/from16 v2, p2

    move-object/from16 v3, p1

    move-object v4, v8

    move-object/from16 v19, v7

    move/from16 v7, v17

    move-object v13, v8

    move-object/from16 v8, v18

    invoke-direct/range {v1 .. v8}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    aput-object v16, v19, v15

    invoke-static/range {v19 .. v19}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v8

    iget-object v7, v0, Lof/n2;->e:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {v7}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->o0()Landroidx/lifecycle/MutableLiveData;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v1

    if-ne v1, v12, :cond_4

    move v1, v12

    goto :goto_3

    :cond_4
    move v1, v15

    :goto_3
    if-eqz v1, :cond_a

    invoke-virtual/range {p0 .. p0}, Lof/n2;->n()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v8, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItemsFromType()Ljava/util/HashMap;

    move-result-object v1

    invoke-virtual {v8, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragItem;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v3

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/drag/DragType;

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/drag/DragItem;->setFromType(Lcom/honeyspace/ui/common/drag/DragType;)V

    :cond_5
    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lof/n2;->n()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v3

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    if-eq v6, v1, :cond_7

    move v6, v12

    goto :goto_5

    :cond_7
    move v6, v15

    :goto_5
    if-eqz v6, :cond_6

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getItemView(Lcom/honeyspace/sdk/source/entity/BaseItem;)Lcom/honeyspace/ui/common/iconview/IconView;

    move-result-object v17

    if-eqz v17, :cond_9

    new-instance v4, Lcom/honeyspace/ui/common/drag/DragItem;

    const/16 v19, 0x0

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItemsFromType()Ljava/util/HashMap;

    move-result-object v5

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v20, v5

    check-cast v20, Lcom/honeyspace/ui/common/drag/DragType;

    const/16 v21, 0x0

    const/16 v22, 0x14

    const/16 v23, 0x0

    move-object/from16 v16, v4

    move-object/from16 v18, v3

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_9
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "selected view is null"

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    invoke-virtual {v7, v8}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->f0(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eq v2, v1, :cond_b

    const-string v1, "Cancel drag because there is invalid drag item."

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v15

    :cond_b
    new-instance v3, Lof/b2;

    invoke-direct {v3, v13, v10, v8}, Lof/b2;-><init>(Landroid/graphics/Point;Landroid/view/View;Ljava/util/ArrayList;)V

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    invoke-virtual {v1, v10, v3, v8, v15}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;

    move-result-object v9

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v13, 0x0

    move-object/from16 v2, p2

    move-object v4, v8

    move-object/from16 v16, v7

    move-object v7, v13

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;ZILjava/lang/Object;)Landroid/view/View$DragShadowBuilder;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v2, v10}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v4, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v18, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v19, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x1c

    const/16 v24, 0x0

    move-object/from16 v17, v4

    invoke-direct/range {v17 .. v24}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v5, Lof/z;

    invoke-direct {v5, v12, v0}, Lof/z;-><init>(ILjava/lang/Object;)V

    new-instance v6, Lla/f;

    const/4 v7, 0x7

    invoke-direct {v6, v7, v2, v0}, Lla/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v3, v8, v4, v5, v6}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->p0()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->O()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setDragInfo(Lcom/honeyspace/ui/common/drag/DragInfo;)V

    :cond_c
    const v4, 0x100300

    if-eqz v2, :cond_10

    invoke-virtual {v10, v11, v9, v3, v4}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_d

    const/16 v22, 0x0

    new-instance v0, Lla/g;

    invoke-direct {v0, v10, v1, v14}, Lla/g;-><init>(Landroid/view/View;Landroid/view/View$DragShadowBuilder;I)V

    const/16 v24, 0x2

    const/16 v25, 0x0

    move-object/from16 v20, v2

    move-object/from16 v21, v8

    move-object/from16 v23, v0

    invoke-static/range {v20 .. v25}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$DefaultImpls;->startDrag$default(Lcom/honeyspace/ui/common/drag/DragAnimationOperator;Ljava/util/ArrayList;FLum/a;ILjava/lang/Object;)V

    goto :goto_8

    :cond_d
    iget-object v0, v0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    instance-of v1, v0, Lcom/honeyspace/ui/common/Scrollable;

    if-eqz v1, :cond_e

    move-object v13, v0

    check-cast v13, Lcom/honeyspace/ui/common/Scrollable;

    goto :goto_7

    :cond_e
    const/4 v13, 0x0

    :goto_7
    if-eqz v13, :cond_f

    invoke-interface {v13}, Lcom/honeyspace/ui/common/Scrollable;->skipScroll()V

    :cond_f
    move v12, v15

    goto :goto_8

    :cond_10
    invoke-virtual {v10, v11, v1, v3, v4}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v12

    if-eqz v12, :cond_11

    const/4 v0, 0x4

    invoke-virtual {v10, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_11
    :goto_8
    return v12
.end method

.method public final u(Lcom/honeyspace/sdk/Honey;Llf/g0;Landroid/view/View;)Z
    .locals 10

    invoke-interface {p1}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/HoneyData;->getBundleData()Landroid/os/Bundle;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, v0

    :goto_0
    const-string v1, ""

    if-eqz p1, :cond_2

    const-string v2, "label"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v7, v2

    goto :goto_2

    :cond_2
    :goto_1
    move-object v7, v1

    :goto_2
    if-eqz p1, :cond_3

    const-string v2, "component"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_3
    move-object v2, v0

    :goto_3
    if-nez v2, :cond_4

    goto :goto_4

    :cond_4
    move-object v1, v2

    :goto_4
    iput-object v1, p2, Llf/g0;->s:Ljava/lang/String;

    if-eqz p1, :cond_5

    const-string v1, "widgetId"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    move-result p1

    goto :goto_5

    :cond_5
    const/4 p1, -0x1

    :goto_5
    iput p1, p2, Llf/g0;->t:I

    const/4 p1, 0x2

    iget-object v1, p0, Lof/n2;->u:Lcom/honeyspace/ui/common/util/VibratorUtil;

    const/4 v2, 0x0

    invoke-static {v1, p3, v2, p1, v0}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback$default(Lcom/honeyspace/ui/common/util/VibratorUtil;Landroid/view/View;IILjava/lang/Object;)V

    iget-object v5, p2, Llf/g0;->w:Llf/g0;

    const/4 v8, 0x0

    const/16 v9, 0x10

    move-object v3, p0

    move-object v4, p3

    move-object v6, p2

    invoke-static/range {v3 .. v9}, Lof/n2;->t(Lof/n2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Ljava/lang/String;ZI)Z

    move-result p0

    return p0
.end method

.method public final updateItemAccessibility(I)V
    .locals 5

    iget-object p0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lof/r1;

    iget-object v1, v1, Lof/r1;->h:Lkf/k;

    iget-object v1, v1, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v1, "cellLayout"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "getChildAt(index)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final updateItemForKeyboard(I)V
    .locals 5

    iget-object p0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lof/r1;

    iget-object v1, v1, Lof/r1;->h:Lkf/k;

    iget-object v1, v1, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v1, "cellLayout"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    :goto_1
    if-ge v2, v1, :cond_1

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    const-string v4, "getChildAt(index)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Landroid/view/View;->setFocusable(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final updatePageAccessibility(I)V
    .locals 2

    iget-object p0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lof/r1;

    iget-object v1, v1, Lof/n1;->e:Landroid/view/View;

    invoke-virtual {v1, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final v(II)V
    .locals 11

    iget-object v0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "updateContentDescription, pageHolders size="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Integer;->max(II)I

    move-result p1

    add-int/lit8 v3, v1, -0x1

    invoke-static {p2, v3}, Ljava/lang/Integer;->min(II)I

    move-result p2

    if-gt p1, p2, :cond_0

    :goto_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    const-string v4, "pageHolders[index]"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lof/r1;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "updateContentDescription, "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, p0, Lof/n2;->p:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    add-int/lit8 v8, p1, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v7, v2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v7, v10

    const v9, 0x7f1300a9

    invoke-virtual {v6, v9, v7}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "parentHoney.context.getS\u2026       size\n            )"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v7, v3, Lof/n1;->e:Landroid/view/View;

    invoke-virtual {v7, v6}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v7

    const v9, 0x7f130228

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v9, "parentHoney.context.getS\u2026tring.remove_page_button)"

    invoke-static {v7, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    const v9, 0x7f130025

    invoke-virtual {v4, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v9, "parentHoney.context.getS\u2026ing.accessibility_button)"

    invoke-static {v4, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v3, Lof/r1;->h:Lkf/k;

    iget-object v3, v3, Lkf/k;->e:Lkf/a;

    invoke-virtual {v3}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v3

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    if-eq p1, p2, :cond_0

    move p1, v8

    goto/16 :goto_0

    :cond_0
    return-void
.end method

.method public final w(IZ)V
    .locals 12

    iget-object v0, p0, Lof/n2;->A:Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Llf/i0;

    invoke-virtual {v4}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v4

    if-ne v4, p1, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    move v4, v2

    :goto_0
    if-eqz v4, :cond_0

    goto :goto_1

    :cond_2
    move-object v1, v3

    :goto_1
    check-cast v1, Llf/i0;

    if-eqz v1, :cond_8

    invoke-virtual {p0}, Lof/n2;->n()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object p1

    if-eqz p1, :cond_8

    if-eqz p2, :cond_7

    invoke-virtual {v1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p2

    invoke-virtual {v1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v0

    iget-object p0, p0, Lof/n2;->B:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p0, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lof/r1;

    iget-object v4, v4, Lof/r1;->h:Lkf/k;

    iget-object v4, v4, Lkf/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayout;

    const-string v4, "cellLayout"

    invoke-static {v1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    move v5, v2

    :goto_3
    if-ge v5, v4, :cond_4

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const-string v7, "getChildAt(index)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v7, v6, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v7, :cond_5

    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v7

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    if-ne v7, v8, :cond_5

    move-object v3, v6

    goto :goto_4

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_6
    :goto_4
    new-instance p0, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v5, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    sget-object v6, Lcom/honeyspace/sdk/HoneyType;->WORKSPACE:Lcom/honeyspace/sdk/HoneyType;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x1c

    const/4 v11, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v11}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    invoke-virtual {p1, p2, v3, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->addItem(Lcom/honeyspace/sdk/source/entity/BaseItem;Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/ui/common/drag/DragType;)V

    goto :goto_5

    :cond_7
    invoke-virtual {v1}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->removeItem(Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    :cond_8
    :goto_5
    return-void
.end method
