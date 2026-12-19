.class public final Lhc/u1;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

.field public final h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final i:Lhc/x1;

.field public final j:Lcom/honeyspace/sdk/HoneySharedData;

.field public final k:Lcom/honeyspace/sdk/HoneyScreenManager;

.field public final l:Ljava/lang/String;

.field public final m:Landroidx/recyclerview/widget/g;

.field public n:Landroidx/recyclerview/widget/RecyclerView;

.field public o:Lhc/b;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lhc/x1;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/HoneyScreenManager;)V
    .locals 1

    const-string v0, "viewModel"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionUtil"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "parentHoney"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyScreenManager"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    iput-object p1, p0, Lhc/u1;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    iput-object p2, p0, Lhc/u1;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object p3, p0, Lhc/u1;->i:Lhc/x1;

    iput-object p4, p0, Lhc/u1;->j:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p5, p0, Lhc/u1;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

    const-string p1, "MoreTaskListAdapter"

    iput-object p1, p0, Lhc/u1;->l:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    new-instance p1, Landroidx/recyclerview/widget/g;

    new-instance p2, Lnb/a;

    const/4 p3, 0x1

    invoke-direct {p2, p3}, Lnb/a;-><init>(I)V

    invoke-direct {p1, p0, p2}, Landroidx/recyclerview/widget/g;-><init>(Landroidx/recyclerview/widget/k1;Lnb/a;)V

    iput-object p1, p0, Lhc/u1;->m:Landroidx/recyclerview/widget/g;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View;Lyc/g;)V
    .locals 10

    iget-object v0, p0, Lhc/u1;->k:Lcom/honeyspace/sdk/HoneyScreenManager;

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
    check-cast p1, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_2

    return-void

    :cond_2
    instance-of p1, v3, Lcom/honeyspace/ui/common/iconview/IconView;

    if-eqz p1, :cond_3

    iget-object v1, p0, Lhc/u1;->h:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iget-object v4, p0, Lhc/u1;->i:Lhc/x1;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    move-object v2, p2

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$DefaultImpls;->showForIcon$default(Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Lcom/honeyspace/sdk/Honey;Ljava/lang/String;ZZILjava/lang/Object;)V

    :cond_3
    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Lhc/u1;->m:Landroidx/recyclerview/widget/g;

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final getItemId(I)J
    .locals 0

    iget-object p0, p0, Lhc/u1;->m:Landroidx/recyclerview/widget/g;

    iget-object p0, p0, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lyc/g;

    iget p0, p0, Lyc/g;->e:I

    int-to-long p0, p0

    return-wide p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lhc/u1;->l:Ljava/lang/String;

    return-object p0
.end method

.method public final onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    const-string v0, "recyclerView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lhc/u1;->n:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lhc/s1;

    const-string v2, "holder"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, v0, Lhc/u1;->m:Landroidx/recyclerview/widget/g;

    iget-object v2, v2, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    move/from16 v3, p2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lyc/g;

    iget-object v3, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v3, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v3, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v3, v2, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v4, v1, Lhc/s1;->e:Lec/c;

    move-object v5, v4

    check-cast v5, Lec/d;

    iput-object v3, v5, Lec/c;->i:Lcom/honeyspace/sdk/source/entity/IconItem;

    iget-object v5, v4, Lec/c;->h:Landroid/widget/TextView;

    const/4 v6, 0x0

    if-eqz v3, :cond_1

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    goto :goto_0

    :cond_1
    move-object v3, v6

    :goto_0
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v7, v2, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v8, 0x2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz v7, :cond_4

    new-array v11, v8, [Ljava/lang/Object;

    sget-object v12, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v12}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v12

    aput-object v12, v11, v10

    iget-object v12, v0, Lhc/u1;->i:Lhc/x1;

    iget-object v12, v12, Lhc/x1;->l:Landroidx/lifecycle/MutableLiveData;

    invoke-interface {v7, v12}, Lcom/honeyspace/sdk/source/entity/IconItem;->setStyle(Landroidx/lifecycle/MutableLiveData;)V

    aput-object v7, v11, v9

    invoke-static {v11}, Luh/a;->Q([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v17

    iget-object v13, v0, Lhc/u1;->i:Lhc/x1;

    const/4 v14, 0x0

    sget-object v11, Lcom/honeyspace/sdk/HoneyType;->APPICON:Lcom/honeyspace/sdk/HoneyType;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/HoneyType;->getType()Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x0

    const/16 v18, 0x5

    const/16 v19, 0x0

    invoke-static/range {v13 .. v19}, Lcom/honeyspace/ui/common/entity/HoneyPot;->createHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Ljava/lang/String;Ljava/lang/String;ILjava/util/List;ILjava/lang/Object;)Lcom/honeyspace/sdk/Honey;

    move-result-object v11

    if-nez v11, :cond_2

    goto :goto_2

    :cond_2
    invoke-interface {v11}, Lcom/honeyspace/sdk/Honey;->getView()Landroid/view/View;

    move-result-object v6

    const-string v11, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView"

    invoke-static {v6, v11}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v11, v6

    check-cast v11, Lcom/honeyspace/ui/common/iconview/IconView;

    check-cast v7, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v7

    if-eq v7, v5, :cond_3

    move v5, v9

    goto :goto_1

    :cond_3
    move v5, v10

    :goto_1
    invoke-virtual {v11, v5}, Lcom/honeyspace/ui/common/iconview/IconView;->updateRunningCueVisibility(Z)V

    :cond_4
    :goto_2
    if-eqz v6, :cond_5

    invoke-virtual {v6, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v5, v6

    check-cast v5, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v5, v10}, Lcom/honeyspace/ui/common/iconview/IconView;->setDockedTaskbarChild(Z)V

    invoke-virtual {v5, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->setTaskbarIcon(Z)V

    const-string v5, "null cannot be cast to non-null type android.view.ViewGroup"

    iget-object v4, v4, Lec/c;->e:Landroid/widget/FrameLayout;

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v4, v6, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    iget-object v1, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    const-string v3, "holder.itemView"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lka/b;

    invoke-direct {v3, v2, v0, v8, v1}, Lka/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v3, Lt9/i;

    const/4 v4, 0x4

    invoke-direct {v3, v4, v0, v2}, Lt9/i;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v0, v0, Lhc/u1;->o:Lhc/b;

    invoke-virtual {v1, v0}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    :goto_3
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

    sget v0, Lec/c;->j:I

    invoke-static {}, Landroidx/databinding/DataBindingUtil;->getDefaultComponent()Landroidx/databinding/DataBindingComponent;

    move-result-object v0

    const v1, 0x7f0d00c1

    const/4 v2, 0x0

    invoke-static {p2, v1, p1, v2, v0}, Landroidx/databinding/ViewDataBinding;->inflateInternal(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;ZLjava/lang/Object;)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lec/c;

    const-string p2, "inflate(\n            Lay\u2026          false\n        )"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lhc/u1;->i:Lhc/x1;

    invoke-virtual {p1, p0}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    new-instance p0, Lhc/s1;

    invoke-direct {p0, p1}, Lhc/s1;-><init>(Lec/c;)V

    return-object p0
.end method
