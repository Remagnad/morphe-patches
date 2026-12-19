.class public final Lhc/v2;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

.field public final h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final i:Lhc/k3;

.field public final j:Lcom/honeyspace/ui/common/util/VibratorUtil;

.field public final k:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final l:Ljava/lang/String;

.field public final m:Ljava/util/ArrayList;

.field public n:Landroidx/recyclerview/widget/RecyclerView;

.field public o:Lhc/b;

.field public p:Lic/a;

.field public final q:Lmm/j;

.field public final r:Lic/w;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lhc/k3;Lcom/honeyspace/ui/common/util/VibratorUtil;Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentHoney"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "vibratorUtil"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput-object p1, p0, Lhc/v2;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iput-object p2, p0, Lhc/v2;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p3, p0, Lhc/v2;->i:Lhc/k3;

    iput-object p4, p0, Lhc/v2;->j:Lcom/honeyspace/ui/common/util/VibratorUtil;

    iput-object p5, p0, Lhc/v2;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "RunningTaskListAdapter"

    iput-object p1, p0, Lhc/v2;->l:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lhc/v2;->m:Ljava/util/ArrayList;

    new-instance p1, Lhc/c;

    const/4 p2, 0x5

    invoke-direct {p1, p2, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lhc/v2;->q:Lmm/j;

    new-instance p1, Lic/w;

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    sget p3, Lcom/honeyspace/ui/common/R$dimen;->app_widget_start_drag_threshold_docked_taskbar:I

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    div-int/lit8 p2, p2, 0x3

    invoke-direct {p1, p2}, Lic/w;-><init>(I)V

    iput-object p1, p0, Lhc/v2;->r:Lic/w;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lyc/g;)V
    .locals 3

    iget-object v0, p0, Lhc/v2;->i:Lhc/k3;

    invoke-virtual {v0}, Lhc/e;->b()V

    sget-object v0, Lcom/honeyspace/ui/common/util/VibratorUtil;->Companion:Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/VibratorUtil$Companion;->getVIBRATION_DRAG_AND_DROP()I

    move-result v0

    iget-object v1, p0, Lhc/v2;->j:Lcom/honeyspace/ui/common/util/VibratorUtil;

    invoke-virtual {v1, p1, v0}, Lcom/honeyspace/ui/common/util/VibratorUtil;->performHapticFeedback(Landroid/view/View;I)V

    iget-object v0, p0, Lhc/v2;->p:Lic/a;

    if-eqz v0, :cond_0

    iget p2, p2, Lyc/g;->o:I

    iget-object p0, p0, Lhc/v2;->r:Lic/w;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroid/graphics/PointF;

    iget v2, p0, Lic/w;->h:F

    iget p0, p0, Lic/w;->i:F

    invoke-direct {v1, v2, p0}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-interface {v0, p1, p2, v1}, Lic/a;->b(Landroid/view/View;ILandroid/graphics/PointF;)Z

    :cond_0
    return-void
.end method

.method public final b(Landroid/view/View;Lyc/g;)V
    .locals 11

    iget-object v0, p0, Lhc/v2;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->isAddWidgetState()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/sdk/HoneyScreen$Name;->HOME:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne v1, v2, :cond_0

    sget-object v1, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/honeyspace/sdk/AppScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/AppScreen$Normal;

    :goto_0
    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_1
    iget-object v0, p0, Lhc/v2;->q:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/common/log/SALogging;

    iget-object v0, p0, Lhc/v2;->i:Lhc/k3;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "900"

    const-string v4, "D072"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lhc/v2;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v4, p0, Lhc/v2;->i:Lhc/k3;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    move-object v2, p2

    move-object v3, p1

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lhc/v2;->m:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final getItemId(I)J
    .locals 0

    iget-object p0, p0, Lhc/v2;->m:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.runningtasks.domain.model.RunningTaskItem"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lyc/g;

    iget p0, p0, Lyc/g;->e:I

    int-to-long p0, p0

    return-wide p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/v2;->l:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lhc/v2;->n:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 21

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p1

    check-cast v2, Lhc/t2;

    const-string v3, "holder"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v0, Lhc/v2;->m:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lyc/g;

    iget-object v4, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    instance-of v5, v4, Lyc/g;

    const/4 v6, 0x0

    if-eqz v5, :cond_0

    check-cast v4, Lyc/g;

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    if-eqz v4, :cond_1

    iget-object v4, v4, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v4, :cond_1

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v4

    goto :goto_1

    :cond_1
    move-object v4, v6

    :goto_1
    iget-object v5, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    iget-object v7, v0, Lhc/v2;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    if-eqz v5, :cond_3

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_2

    :cond_2
    move-object v4, v6

    :goto_2
    iget-object v5, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->C:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto/16 :goto_5

    :cond_3
    iput v1, v3, Lyc/g;->o:I

    iget-object v1, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v1, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v1, v3, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v4, v2, Lhc/t2;->e:Lec/k;

    invoke-virtual {v4, v1}, Lec/k;->c(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    iget-object v1, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v5, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v1, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v8, 0x1

    iput v8, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iget-object v9, v3, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v10, 0x0

    const/4 v11, 0x2

    if-eqz v9, :cond_6

    new-array v12, v11, [Ljava/lang/Object;

    sget-object v13, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v13

    aput-object v13, v12, v10

    iget-object v13, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->C:Landroidx/lifecycle/MutableLiveData;

    invoke-interface {v9, v13}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v9, v12, v8

    invoke-static {v12}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v18

    iget-object v14, v0, Lhc/v2;->i:Lhc/k3;

    const/4 v15, 0x0

    sget-object v12, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v19, 0x5

    const/16 v20, 0x0

    invoke-static/range {v14 .. v20}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v12

    if-nez v12, :cond_4

    const-string v5, "HoneyIcon is null..."

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :cond_4
    invoke-interface {v12}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v6

    const-string v12, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v6, v12}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v6

    check-cast v12, Lcom/honeyspace/ui/common/iconview/IconView;

    check-cast v9, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v9

    if-eq v9, v5, :cond_5

    move v5, v8

    goto :goto_3

    :cond_5
    move v5, v10

    :goto_3
    invoke-virtual {v12, v5}, Lcom/honeyspace/ui/common/iconview/IconView;->updateRunningCueVisibility(Z)V

    :cond_6
    :goto_4
    if-eqz v6, :cond_7

    invoke-virtual {v6, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v5, v6

    check-cast v5, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v5, v8}, Lcom/honeyspace/ui/common/iconview/IconView;->setDockedTaskbarChild(Z)V

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v5

    invoke-virtual {v5, v10}, Lcom/honeyspace/sdk/source/entity/IconStyle;->setAdjustIconSize(Z)V

    iget-object v2, v2, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v5, "holder.itemView"

    invoke-static {v2, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v6, v1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->addView(Landroid/view/View;Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroidx/picker/features/composable/widget/b;

    const/4 v2, 0x7

    invoke-direct {v1, v2, v0}, Landroidx/picker/features/composable/widget/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v1, Lcom/honeyspace/ui/common/quickoption/b;

    invoke-direct {v1, v0, v3, v6, v11}, Lcom/honeyspace/ui/common/quickoption/b;-><init>(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    new-instance v1, Lv1/d;

    const/16 v2, 0x10

    invoke-direct {v1, v2, v6, v0}, Lv1/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v6, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v0, Lhc/v2;->o:Lhc/b;

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    iget v0, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->I:I

    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v6}, Landroid/view/View;->invalidate()V

    iget-object v0, v4, Lec/k;->e:Landroid/widget/FrameLayout;

    const-string v1, "holder.binding.appIconContainer"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, v7, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->I:I

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_7
    :goto_5
    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 3

    const-string p2, "parent"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    sget v0, Lec/k;->i:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v1, 0x7f0d0150

    const/4 v2, 0x0

    invoke-static {p2, v1, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lec/k;

    const-string p2, "inflate(\n            Lay\u2026          false\n        )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/v2;->i:Lhc/k3;

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p0, Lhc/t2;

    invoke-direct {p0, p1}, Lhc/t2;-><init>(Lec/k;)V

    return-object p0
.end method
