.class public final Leb/m2;
.super Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/quickoption/DragListener;


# instance fields
.field public final A:Leb/i2;

.field public final B:Leb/j;

.field public C:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

.field public final e:Lhb/i0;

.field public final h:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

.field public final i:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field public final j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final k:Lcom/honeyspace/sdk/HoneySharedData;

.field public final l:Landroid/content/Context;

.field public final m:Landroid/view/View;

.field public final n:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final o:Ljava/lang/String;

.field public final p:Ljava/util/ArrayList;

.field public final q:Ljava/util/ArrayList;

.field public final r:Ljava/util/ArrayList;

.field public final s:Leb/r2;

.field public t:Landroid/animation/AnimatorSet;

.field public u:Landroid/animation/AnimatorSet;

.field public final v:I

.field public final w:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

.field public final x:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

.field public final y:Lmm/j;

.field public final z:Lmm/j;


# direct methods
.method public constructor <init>(Lhb/i0;Lcom/honeyspace/ui/common/FastRecyclerViewModel;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lcom/honeyspace/sdk/HoneySharedData;Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/ui/common/util/VibratorUtil;)V
    .locals 12

    move-object v0, p0

    move-object v3, p1

    move-object v4, p3

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    const-string v5, "viewModel"

    invoke-static {p1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "parentHoney"

    invoke-static {p3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "honeySharedData"

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "context"

    invoke-static {v2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;-><init>()V

    iput-object v3, v0, Leb/m2;->e:Lhb/i0;

    move-object v5, p2

    iput-object v5, v0, Leb/m2;->h:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iput-object v4, v0, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object/from16 v5, p4

    iput-object v5, v0, Leb/m2;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v1, v0, Leb/m2;->k:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v2, v0, Leb/m2;->l:Landroid/content/Context;

    move-object/from16 v9, p9

    iput-object v9, v0, Leb/m2;->m:Landroid/view/View;

    move-object/from16 v1, p10

    iput-object v1, v0, Leb/m2;->n:Lcom/honeyspace/ui/common/util/VibratorUtil;

    const-string v1, "OpenFolderFRViewAdapter"

    iput-object v1, v0, Leb/m2;->o:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Leb/m2;->p:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Leb/m2;->q:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Leb/m2;->r:Ljava/util/ArrayList;

    iget v1, v3, Lhb/i0;->E:I

    iget v5, v3, Lhb/i0;->F:I

    mul-int/2addr v1, v5

    iput v1, v0, Leb/m2;->v:I

    invoke-static/range {p8 .. p8}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v1

    const-class v5, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {v1, v5}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object v1

    iput-object v1, v0, Leb/m2;->w:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    invoke-virtual/range {p8 .. p8}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    invoke-virtual {v5}, Landroid/view/Display;->getDisplayId()I

    move-result v5

    goto :goto_0

    :cond_0
    move v5, v6

    :goto_0
    invoke-interface {v1, v5}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object v1

    const-class v5, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {v1, v5}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    const-string v5, "get(\n        generatedCo\u2026ryPoint::class.java\n    )"

    invoke-static {v1, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    iput-object v1, v0, Leb/m2;->x:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    new-instance v1, Leb/f2;

    const/4 v5, 0x2

    invoke-direct {v1, p0, v5}, Leb/f2;-><init>(Leb/m2;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Leb/m2;->y:Lmm/j;

    new-instance v1, Leb/f2;

    invoke-direct {v1, p0, v6}, Leb/f2;-><init>(Leb/m2;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Leb/m2;->z:Lmm/j;

    new-instance v1, Leb/i2;

    invoke-direct {v1, p0}, Leb/i2;-><init>(Leb/m2;)V

    iput-object v1, v0, Leb/m2;->A:Leb/i2;

    new-instance v6, Leb/j;

    const/4 v7, 0x1

    invoke-direct {v6, p0, v7}, Leb/j;-><init>(Lcom/honeyspace/common/log/LogTag;I)V

    iput-object v6, v0, Leb/m2;->B:Leb/j;

    new-instance v7, Leb/g2;

    invoke-direct {v7, p0}, Leb/g2;-><init>(Leb/m2;)V

    new-instance v8, Leb/l2;

    invoke-direct {v8, p0}, Leb/l2;-><init>(Leb/m2;)V

    iput-object v8, v0, Leb/m2;->C:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    invoke-virtual {p0}, Leb/m2;->t()V

    iget-object v8, v3, Lhb/i0;->R:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v8, v1}, Landroidx/databinding/ObservableList;->addOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object v1, v3, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iput-object v7, v3, Lhb/i0;->S:Leb/g2;

    new-instance v11, Leb/r2;

    new-instance v7, Lz4/a;

    invoke-direct {v7, v5, p0}, Lz4/a;-><init>(ILjava/lang/Object;)V

    new-instance v8, Leb/a2;

    invoke-direct {v8, p0}, Leb/a2;-><init>(Leb/m2;)V

    instance-of v1, v3, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    if-eqz v1, :cond_1

    new-instance v1, Leb/c2;

    invoke-direct {v1, p0}, Leb/c2;-><init>(Leb/m2;)V

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    move-object v10, v1

    move-object v1, v11

    move-object/from16 v2, p8

    move-object v3, p1

    move-object v4, p3

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v9, p9

    invoke-direct/range {v1 .. v10}, Leb/r2;-><init>(Landroid/content/Context;Lhb/i0;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/source/ShortcutDataSource;Lcom/honeyspace/sdk/HoneySystemSource;Lz4/a;Leb/a2;Landroid/view/View;Leb/c2;)V

    iput-object v11, v0, Leb/m2;->s:Leb/r2;

    return-void
.end method

.method public static final a(Leb/m2;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Leb/m2;)V
    .locals 11

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.domain.model.OpenFolderItem"

    invoke-static {p3, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p3

    check-cast v0, Lcb/n;

    invoke-virtual {v0}, Lcb/n;->e()I

    move-result v0

    iget-object v1, p0, Leb/m2;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {v1, p4, p2, p1, v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->setDragListener(Lcom/honeyspace/sdk/quickoption/DragListener;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;I)V

    iget-object v2, p0, Leb/m2;->j:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v5, p0, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/16 v9, 0x18

    const/4 v10, 0x0

    move-object v3, p3

    move-object v4, p1

    invoke-static/range {v2 .. v10}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public static synthetic g(Leb/m2;IILandroid/view/View;)V
    .locals 7

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v6}, Leb/m2;->f(IILandroid/view/View;FFZ)V

    return-void
.end method


# virtual methods
.method public final addPage(Landroidx/recyclerview/widget/t2;I)V
    .locals 3

    check-cast p1, Leb/e2;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addPage "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    iget-object v1, p1, Leb/e2;->e:Lbb/i;

    invoke-virtual {v0, p2, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    iget-object p0, p0, Leb/m2;->r:Ljava/util/ArrayList;

    invoke-virtual {p0, p2, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    return-void
.end method

.method public final addRemainHolderItems(Landroidx/recyclerview/widget/t2;I)V
    .locals 1

    check-cast p1, Leb/e2;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Leb/e2;->e:Lbb/i;

    iget-object p1, p1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const-string v0, "holder.binding.openFolderCellLayout"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Leb/m2;->d(Lcom/honeyspace/ui/common/CellLayout;I)V

    return-void
.end method

.method public final bindEmptyViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 0

    check-cast p1, Leb/e2;

    const-string p2, "holder"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Leb/e2;->e:Lbb/i;

    iget-object p1, p1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const-string p2, "this"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Leb/m2;->e:Lhb/i0;

    iget p2, p0, Lhb/i0;->E:I

    iget p0, p0, Lhb/i0;->F:I

    invoke-virtual {p1, p2, p0}, Lcom/honeyspace/ui/common/CellLayout;->setGridSize(II)V

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public final bindViewHolder(Landroidx/recyclerview/widget/t2;IZ)V
    .locals 2

    check-cast p1, Leb/e2;

    const-string v0, "holder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object p1, p1, Leb/e2;->e:Lbb/i;

    move-object v1, p1

    check-cast v1, Lbb/j;

    iput-object v0, v1, Lbb/i;->j:Ljava/lang/Integer;

    iget-object p1, p1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const-string v0, "this"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Leb/m2;->e:Lhb/i0;

    iget v1, v0, Lhb/i0;->E:I

    iget v0, v0, Lhb/i0;->F:I

    invoke-virtual {p1, v1, v0}, Lcom/honeyspace/ui/common/CellLayout;->setGridSize(II)V

    if-eqz p3, :cond_0

    invoke-virtual {p0, p1, p2}, Leb/m2;->d(Lcom/honeyspace/ui/common/CellLayout;I)V

    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public final createViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p2, "parent"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lbb/i;->k:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v1, 0x7f0d00f2

    const/4 v2, 0x0

    invoke-static {p2, v1, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lbb/i;

    move-object p2, p1

    check-cast p2, Lbb/j;

    iget-object v0, p0, Leb/m2;->e:Lhb/i0;

    iput-object v0, p2, Lbb/i;->h:Lhb/i0;

    iget-object p0, p0, Leb/m2;->h:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    iput-object p0, p2, Lbb/i;->i:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    new-instance p0, Leb/e2;

    invoke-direct {p0, p1}, Leb/e2;-><init>(Lbb/i;)V

    return-object p0
.end method

.method public final d(Lcom/honeyspace/ui/common/CellLayout;I)V
    .locals 5

    iget-object v0, p0, Leb/m2;->q:Ljava/util/ArrayList;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    iget v3, p0, Leb/m2;->v:I

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->e()I

    move-result v4

    div-int/2addr v4, v3

    if-ne v4, p2, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcb/n;

    iget-object v1, p0, Leb/m2;->s:Leb/r2;

    if-eqz v1, :cond_7

    const-string v2, "appItem"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v2, v0, Lcb/k;

    if-eqz v2, :cond_4

    move-object v2, v0

    check-cast v2, Lcb/k;

    invoke-virtual {v1, v2}, Leb/r2;->c(Lcb/k;)Landroid/view/View;

    move-result-object v1

    goto :goto_3

    :cond_4
    instance-of v2, v0, Lcb/j;

    if-eqz v2, :cond_5

    move-object v2, v0

    check-cast v2, Lcb/j;

    invoke-virtual {v1, v2}, Leb/r2;->b(Lcb/j;)Landroid/view/View;

    move-result-object v1

    goto :goto_3

    :cond_5
    instance-of v2, v0, Lcb/l;

    if-eqz v2, :cond_6

    move-object v2, v0

    check-cast v2, Lcb/l;

    invoke-virtual {v1, v2}, Leb/r2;->d(Lcb/l;)Landroid/view/View;

    move-result-object v1

    goto :goto_3

    :cond_6
    invoke-virtual {v1, v0}, Leb/r2;->a(Lcb/n;)Landroid/view/View;

    move-result-object v1

    :goto_3
    invoke-virtual {v0}, Lcb/n;->e()I

    move-result v2

    rem-int/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    iget-object v2, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v2}, Lhb/i0;->r0()Z

    move-result v2

    if-nez v2, :cond_3

    instance-of v2, v1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    if-eqz v2, :cond_3

    check-cast v1, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;

    invoke-virtual {p0, v1, v0}, Leb/m2;->s(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Lcb/n;)V

    goto :goto_2

    :cond_7
    const-string p0, "iconInflater"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_8
    return-void
.end method

.method public final f(IILandroid/view/View;FFZ)V
    .locals 6

    iget-object v0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-static {v0}, Luh/a;->F(Ljava/util/List;)I

    move-result v1

    if-ge v1, p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyAddEmptyViewHolder(I)V

    :cond_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lbb/i;

    iget-object p1, p1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    iget p0, p0, Leb/m2;->v:I

    rem-int/2addr p2, p0

    const-string p0, "clearMarkAndAddItem$lambda$36"

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of p0, p3, Landroid/widget/TextView;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    move-object p0, p3

    check-cast p0, Landroid/widget/TextView;

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "clearMarkAndAddItem "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    rem-int v1, p2, p0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result p0

    div-int v2, p2, p0

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    if-eqz p6, :cond_3

    invoke-virtual {p1, p3, p4, p5, p2}, Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation(Landroid/view/View;FFI)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1, p3, p2}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;I)V

    :goto_1
    return-void
.end method

.method public final findCloseTarget(Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;Lan/c;)Lcom/honeyspace/sdk/transition/CloseTarget$Value;
    .locals 9

    const-string v0, "targetItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pageList"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v0, p1, Lcb/j;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcb/j;

    iget-object v0, v0, Lcb/j;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    iget-object v2, p0, Leb/m2;->r:Ljava/util/ArrayList;

    iget p2, p2, Lan/a;->e:I

    invoke-virtual {v2, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Leb/e2;

    iget-object p2, p2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p2, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/view/ViewGroup;

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v3, 0x0

    move-object v4, v1

    :goto_1
    if-ge v3, v2, :cond_2

    invoke-virtual {p2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    const-string v6, "getChildAt(index)"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v7

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/entity/ModelItemSupplier;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    if-ne v7, v8, :cond_1

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "findCloseTarget : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object v4, v5

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    if-eqz v4, :cond_3

    new-instance v1, Lcom/honeyspace/sdk/transition/CloseTarget$Value;

    instance-of p0, p1, Lcb/m;

    invoke-direct {v1, v4, v0, p0}, Lcom/honeyspace/sdk/transition/CloseTarget$Value;-><init>(Landroid/view/View;Landroid/content/ComponentName;Z)V

    :cond_3
    return-object v1
.end method

.method public final findViewById(II)Landroid/view/View;
    .locals 4

    iget-object p0, p0, Leb/m2;->r:Ljava/util/ArrayList;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Leb/e2;

    iget-object p0, p0, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string p2, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p0, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p2, :cond_1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "getChildAt(index)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/iconview/IconView;->getItemId()I

    move-result v3

    if-ne v3, p1, :cond_0

    move-object v0, v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public final getItemCount()I
    .locals 1

    iget-object v0, p0, Leb/m2;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iget p0, p0, Leb/m2;->v:I

    div-int/2addr v0, p0

    add-int/lit8 v0, v0, 0x1

    const/4 p0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Integer;->max(II)I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Leb/m2;->o:Ljava/lang/String;

    return-object p0
.end method

.method public final getUniversalSwitchAction()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;
    .locals 0

    iget-object p0, p0, Leb/m2;->C:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-object p0
.end method

.method public final getViewHolder(I)Landroidx/recyclerview/widget/t2;
    .locals 1

    iget-object p0, p0, Leb/m2;->r:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Leb/e2;

    :goto_0
    return-object p0
.end method

.method public final h(Landroid/view/View;)Lcom/honeyspace/sdk/Honey;
    .locals 4

    iget-object p0, p0, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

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

    instance-of v3, v2, Lcom/honeyspace/sdk/Honey;

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_2

    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    :cond_2
    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object v1, v0

    :cond_3
    check-cast v1, Lcom/honeyspace/sdk/Honey;

    return-object v1
.end method

.method public final n(Lcb/n;)Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 2

    invoke-virtual {p1}, Lcb/n;->e()I

    move-result v0

    iget v1, p0, Leb/m2;->v:I

    div-int/2addr v0, v1

    invoke-virtual {p1}, Lcb/n;->e()I

    move-result p1

    rem-int/2addr p1, v1

    iget-object p0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lbb/i;

    iget-object p0, p0, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->getChildWithRank(I)Landroid/view/View;

    move-result-object p0

    instance-of p1, p0, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final onChangeTargetScreen(Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/sdk/quickoption/DragListener$DefaultImpls;->onChangeTargetScreen(Lcom/honeyspace/sdk/quickoption/DragListener;Landroid/view/View;)V

    return-void
.end method

.method public final q(Lcom/honeyspace/ui/common/iconview/IconView;III)V
    .locals 1

    iget-object v0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lbb/i;

    iget-object p2, p2, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    invoke-static {p0, p3, p4, p1}, Leb/m2;->g(Leb/m2;IILandroid/view/View;)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method public final r()V
    .locals 11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Leb/m2;->q:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    iget-object v4, p0, Leb/m2;->e:Lhb/i0;

    const/4 v5, 0x0

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, Lcb/n;

    iget-object v4, v4, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    instance-of v7, v4, Ljava/util/Collection;

    if-eqz v7, :cond_1

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcb/n;

    invoke-virtual {v6}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    invoke-virtual {v7}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    if-ne v8, v7, :cond_3

    move v7, v3

    goto :goto_1

    :cond_3
    move v7, v5

    :goto_1
    if-eqz v7, :cond_2

    goto :goto_3

    :cond_4
    :goto_2
    move v3, v5

    :goto_3
    if-nez v3, :cond_0

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v1, v5

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v6, 0x2

    const-string v7, "  "

    if-eqz v2, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcb/n;

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v2

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "removeItem "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    iget-object v2, p0, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x0

    if-eqz v8, :cond_8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v10, v8

    check-cast v10, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v10}, Lcom/honeyspace/sdk/Honey;->getData()Lcom/honeyspace/sdk/HoneyData;

    move-result-object v10

    if-eqz v10, :cond_7

    invoke-virtual {v10}, Lcom/honeyspace/sdk/HoneyData;->getId()I

    move-result v10

    if-ne v1, v10, :cond_7

    move v10, v3

    goto :goto_5

    :cond_7
    move v10, v5

    :goto_5
    if-eqz v10, :cond_6

    goto :goto_6

    :cond_8
    move-object v8, v9

    :goto_6
    check-cast v8, Lcom/honeyspace/sdk/Honey;

    if-eqz v8, :cond_9

    invoke-interface {v8}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    invoke-static {v2, v8, v5, v6, v9}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    :cond_9
    move v1, v3

    goto :goto_4

    :cond_a
    if-eqz v1, :cond_d

    iget-object v0, v4, Lhb/i0;->k:Landroidx/databinding/ObservableArrayList;

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "removeEmptyPages "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v1, v6, :cond_b

    goto :goto_8

    :cond_b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, -0x1

    add-int/2addr v0, v1

    iget v2, p0, Leb/m2;->v:I

    div-int/2addr v0, v2

    iget-object v2, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/2addr v2, v1

    :goto_7
    if-ge v1, v2, :cond_d

    if-le v2, v0, :cond_c

    invoke-virtual {v4}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "notifyRemoveViewHolder index: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/FastRecyclerView$FastRecyclerViewAdapter;->notifyRemoveViewHolder(I)V

    :cond_c
    add-int/lit8 v2, v2, -0x1

    goto :goto_7

    :cond_d
    :goto_8
    return-void
.end method

.method public final release()V
    .locals 3

    iget-object v0, p0, Leb/m2;->e:Lhb/i0;

    iget-object v1, v0, Lhb/i0;->R:Landroidx/databinding/ObservableArrayList;

    iget-object v2, p0, Leb/m2;->A:Leb/i2;

    invoke-interface {v1, v2}, Landroidx/databinding/ObservableList;->removeOnListChangedCallback(Landroidx/databinding/ObservableList$OnListChangedCallback;)V

    iget-object p0, p0, Leb/m2;->B:Leb/j;

    const-string v1, "observer"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v0, Lhb/i0;->Y:Ljava/util/ArrayList;

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 p0, 0x0

    iput-object p0, v0, Lhb/i0;->S:Leb/g2;

    return-void
.end method

.method public final removePage(I)V
    .locals 3

    iget-object v0, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removePage "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Leb/m2;->r:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object p0, p0, Leb/m2;->p:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public final s(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;Lcb/n;)V
    .locals 8

    iget-object v0, p0, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v0}, Lhb/i0;->P0()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v1

    if-eqz v0, :cond_0

    const-string v0, "App"

    :goto_0
    move-object v4, v0

    goto :goto_1

    :cond_0
    if-eqz v1, :cond_1

    const-string v0, "Shortcut_HomeOnly"

    goto :goto_0

    :cond_1
    const-string v0, "Shortcut"

    goto :goto_0

    :goto_1
    instance-of v0, p2, Lcb/j;

    if-eqz v0, :cond_2

    move-object v0, p2

    check-cast v0, Lcb/j;

    iget-object v0, v0, Lcb/j;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    move-object v3, v0

    new-instance v0, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    new-instance v5, Leb/f2;

    const/4 v1, 0x3

    invoke-direct {v5, p0, v1}, Leb/f2;-><init>(Leb/m2;I)V

    iget-object v6, p0, Leb/m2;->C:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    iget-object v7, p0, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-object v1, v0

    move-object v2, p2

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/ComponentName;Ljava/lang/String;Lum/a;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-interface {p1, v0}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchOperable;->setUniversalSwitchInfo(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    return-void
.end method

.method public final setUniversalSwitchAction(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Leb/m2;->C:Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchAction;

    return-void
.end method

.method public final startDrag(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;ILandroid/graphics/PointF;)Z
    .locals 24

    move-object/from16 v4, p0

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move/from16 v2, p3

    const-string v3, "iconItem"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "view"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v4, Leb/m2;->e:Lhb/i0;

    invoke-virtual {v3}, Lhb/i0;->d0()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "startDrag item: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "  position: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v5, Lcom/honeyspace/ui/common/util/VibratorUtil;->Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;->getVIBRATION_DRAG_AND_DROP()I

    move-result v5

    iget-object v6, v4, Leb/m2;->n:Lcom/honeyspace/ui/common/util/VibratorUtil;

    invoke-virtual {v6, v1, v5}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback(Landroid/view/View;I)V

    invoke-virtual {v3, v0, v1}, Lhb/i0;->I(Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/view/View;)Landroid/content/ClipData;

    move-result-object v13

    const/4 v14, 0x1

    new-array v15, v14, [Lcom/honeyspace/ui/common/drag/DragItem;

    new-instance v16, Lcom/honeyspace/ui/common/drag/DragItem;

    const/4 v8, 0x0

    const/4 v9, 0x0

    iget v5, v4, Leb/m2;->v:I

    div-int v10, v2, v5

    const/16 v11, 0xc

    const/4 v12, 0x0

    move-object/from16 v5, v16

    move-object/from16 v6, p2

    move-object/from16 v7, p1

    invoke-direct/range {v5 .. v12}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    const/4 v2, 0x0

    aput-object v16, v15, v2

    invoke-static {v15}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v12

    iget-object v5, v3, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v6

    if-ne v6, v14, :cond_0

    move v6, v14

    goto :goto_0

    :cond_0
    move v6, v2

    :goto_0
    iput-boolean v6, v3, Lhb/i0;->o0:Z

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v5

    if-ne v5, v14, :cond_1

    move v5, v14

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    iget-object v15, v4, Leb/m2;->i:Lcom/honeyspace/ui/common/entity/HoneyPot;

    if-eqz v5, :cond_a

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v0

    invoke-virtual {v15}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v5

    const v6, 0x7f0a035b

    invoke-virtual {v5, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/FrameLayout;

    if-eqz v5, :cond_2

    invoke-static {v5}, Landroidx/databinding/DataBindingUtil;->getBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->getVm()Lcom/honeyspace/ui/common/MultiSelectPanel;

    move-result-object v5

    goto :goto_2

    :cond_2
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_a

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getSelectedItems()Ljava/util/ArrayList;

    move-result-object v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    if-eq v8, v0, :cond_4

    move v8, v14

    goto :goto_4

    :cond_4
    move v8, v2

    :goto_4
    if-eqz v8, :cond_3

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_5
    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v6, v4, Leb/m2;->p:Ljava/util/ArrayList;

    new-instance v7, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v6, v8}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lbb/i;

    iget-object v8, v8, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_7
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const-string v8, "cellLayout"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    move v9, v2

    :goto_6
    if-ge v9, v8, :cond_8

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    const-string v11, "getChildAt(index)"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v11, v10, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v11, :cond_9

    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v11}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v11

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v14

    if-ne v11, v14, :cond_9

    new-instance v11, Lcom/honeyspace/ui/common/drag/DragItem;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x1c

    const/16 v23, 0x0

    move-object/from16 v16, v11

    move-object/from16 v17, v10

    move-object/from16 v18, v5

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/ui/common/drag/DragItem;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/BaseItem;Landroid/graphics/Point;Lcom/honeyspace/ui/common/drag/DragType;IILkotlin/jvm/internal/f;)V

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v9, v9, 0x1

    const/4 v14, 0x1

    goto :goto_6

    :cond_a
    new-instance v7, Leb/h2;

    invoke-direct {v7, v1, v12}, Leb/h2;-><init>(Landroid/view/View;Ljava/util/ArrayList;)V

    sget-object v5, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    invoke-virtual {v5, v1, v7, v12, v2}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;

    move-result-object v0

    const/4 v9, 0x0

    const/16 v10, 0x8

    const/4 v11, 0x0

    move-object/from16 v6, p2

    move-object v8, v12

    invoke-static/range {v5 .. v11}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;ZILjava/lang/Object;)Landroid/view/View$DragShadowBuilder;

    move-result-object v5

    iget-object v6, v3, Lhb/i0;->O:Lcom/honeyspace/sdk/HoneyState;

    sget-object v7, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    sget-object v6, Lcom/honeyspace/sdk/AppScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$OpenFolder;

    goto :goto_7

    :cond_b
    sget-object v6, Lcom/honeyspace/sdk/HomeScreen$OpenFolder;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$OpenFolder;

    :goto_7
    new-instance v7, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v8, Lcom/honeyspace/ui/common/drag/DragType;

    sget-object v9, Lcom/honeyspace/sdk/HoneyType;->FOLDER:Lcom/honeyspace/sdk/HoneyType;

    const/16 v19, 0x0

    iget v10, v3, Lhb/i0;->i:I

    const/16 v21, 0x0

    const/16 v22, 0x14

    const/16 v23, 0x0

    move-object/from16 v16, v8

    move-object/from16 v17, v6

    move-object/from16 v18, v9

    move/from16 v20, v10

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v10, Leb/j2;

    invoke-direct {v10, v4, v2}, Leb/j2;-><init>(Leb/m2;I)V

    new-instance v11, Ln8/b;

    const/4 v14, 0x2

    invoke-direct {v11, v14, v4}, Ln8/b;-><init>(ILjava/lang/Object;)V

    invoke-direct {v7, v12, v8, v10, v11}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    iget-object v8, v4, Leb/m2;->k:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v10, "IsNewDex"

    invoke-static {v8, v10}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v8

    if-eqz v8, :cond_c

    invoke-interface {v8}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    const/4 v10, 0x1

    if-ne v8, v10, :cond_c

    const/4 v8, 0x1

    goto :goto_8

    :cond_c
    move v8, v2

    :goto_8
    if-eqz v8, :cond_d

    invoke-virtual {v3}, Lhb/i0;->J()Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->setDragInfo(Lcom/honeyspace/ui/common/drag/DragInfo;)V

    :cond_d
    sget-object v8, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->Companion:Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;

    invoke-virtual {v8, v1}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator$Companion;->getDragAnimationOperator(Landroid/view/View;)Lcom/honeyspace/ui/common/drag/DragAnimationOperator;

    move-result-object v8

    const/16 v10, 0x300

    if-eqz v8, :cond_10

    new-instance v7, Lcom/honeyspace/ui/common/drag/DragInfo;

    new-instance v11, Lcom/honeyspace/ui/common/drag/DragType;

    const/16 v19, 0x0

    iget v14, v3, Lhb/i0;->i:I

    const/16 v21, 0x0

    const/16 v22, 0x14

    const/16 v23, 0x0

    move-object/from16 v16, v11

    move-object/from16 v17, v6

    move-object/from16 v18, v9

    move/from16 v20, v14

    invoke-direct/range {v16 .. v23}, Lcom/honeyspace/ui/common/drag/DragType;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/HoneyType;Lcom/honeyspace/ui/common/drag/OtherType;ILcom/honeyspace/ui/common/drag/DragTriggerType;ILkotlin/jvm/internal/f;)V

    new-instance v6, Leb/j2;

    const/4 v9, 0x1

    invoke-direct {v6, v4, v9}, Leb/j2;-><init>(Leb/m2;I)V

    new-instance v14, Lla/f;

    invoke-direct {v14, v9, v8, v4}, Lla/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v7, v12, v11, v6, v14}, Lcom/honeyspace/ui/common/drag/DragInfo;-><init>(Ljava/util/List;Lcom/honeyspace/ui/common/drag/DragType;Lum/c;Lum/e;)V

    invoke-virtual {v1, v13, v0, v7, v10}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_f

    iput-object v7, v3, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    iget-object v0, v4, Leb/m2;->m:Landroid/view/View;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/view/View;->getElevation()F

    move-result v0

    goto :goto_9

    :cond_e
    const/4 v0, 0x0

    :goto_9
    move v7, v0

    new-instance v9, Leb/k2;

    const/4 v6, 0x0

    move-object v0, v9

    move-object/from16 v1, p2

    move-object v2, v5

    move-object v3, v12

    move-object/from16 v4, p0

    move-object v5, v8

    invoke-direct/range {v0 .. v6}, Leb/k2;-><init>(Landroid/view/KeyEvent$Callback;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface {v8, v12, v7, v9}, Lcom/honeyspace/ui/common/drag/DragAnimationOperator;->startDrag(Ljava/util/ArrayList;FLum/a;)V

    const/4 v14, 0x1

    goto :goto_c

    :cond_f
    move v14, v2

    goto :goto_c

    :cond_10
    invoke-virtual {v1, v13, v5, v7, v10}, Landroid/view/View;->startDragAndDrop(Landroid/content/ClipData;Landroid/view/View$DragShadowBuilder;Ljava/lang/Object;I)Z

    move-result v0

    if-eqz v0, :cond_14

    iput-object v7, v3, Lhb/i0;->X:Lcom/honeyspace/ui/common/drag/DragInfo;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v12}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_11
    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/drag/DragItem;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/drag/DragItem;->getView()Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_11

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_12
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v4, v2}, Leb/m2;->h(Landroid/view/View;)Lcom/honeyspace/sdk/Honey;

    move-result-object v2

    if-eqz v2, :cond_13

    const/4 v3, 0x1

    invoke-virtual {v15, v2, v3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney(Lcom/honeyspace/sdk/Honey;Z)Z

    goto :goto_b

    :cond_14
    move v14, v0

    :goto_c
    return v14
.end method

.method public final t()V
    .locals 8

    invoke-virtual {p0}, Leb/m2;->r()V

    iget-object v0, p0, Leb/m2;->q:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Leb/m2;->e:Lhb/i0;

    invoke-static {v1}, Lhb/i0;->j0(Lhb/i0;)Ljava/util/List;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcb/n;

    invoke-virtual {v4}, Lcb/n;->d()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v5

    invoke-virtual {v4}, Lcb/n;->e()I

    move-result v6

    invoke-virtual {v4}, Lcb/n;->g()Z

    move-result v4

    const/4 v7, 0x0

    invoke-virtual {v1, v6, v5, v4, v7}, Lhb/i0;->l(ILcom/honeyspace/sdk/source/entity/BaseItem;ZZ)Lcb/n;

    move-result-object v4

    if-eqz v4, :cond_0

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcb/n;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "updateAppItems "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    return-void
.end method

.method public final updateItemAccessibility(I)V
    .locals 5

    iget-object p0, p0, Leb/m2;->r:Ljava/util/ArrayList;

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

    check-cast v1, Leb/e2;

    iget-object v1, v1, Leb/e2;->e:Lbb/i;

    iget-object v1, v1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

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

    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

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

    iget-object p0, p0, Leb/m2;->r:Ljava/util/ArrayList;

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

    check-cast v1, Leb/e2;

    iget-object v1, v1, Leb/e2;->e:Lbb/i;

    iget-object v1, v1, Lbb/i;->e:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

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

    check-cast v0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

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

    iget-object p0, p0, Leb/m2;->r:Ljava/util/ArrayList;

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

    check-cast v1, Leb/e2;

    iget-object v1, v1, Leb/e2;->e:Lbb/i;

    invoke-virtual {v1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/view/View;->setImportantForAccessibility(I)V

    sget-object v1, Lmm/n;->a:Lmm/n;

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method
