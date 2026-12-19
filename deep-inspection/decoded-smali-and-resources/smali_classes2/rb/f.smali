.class public final Lrb/f;
.super Lrb/e;
.source "SourceFile"


# instance fields
.field public final j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

.field public final k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

.field public final l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

.field public final m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

.field public n:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, v0, v2

    check-cast v2, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    invoke-direct {p0, p1, p2, v2}, Lrb/e;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lrb/f;->n:J

    const/4 p1, 0x1

    aget-object p1, v0, p1

    check-cast p1, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    iput-object p1, p0, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x2

    aget-object p1, v0, p1

    check-cast p1, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    iput-object p1, p0, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x3

    aget-object p1, v0, p1

    check-cast p1, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    iput-object p1, p0, Lrb/f;->l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x4

    aget-object p1, v0, p1

    check-cast p1, Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    iput-object p1, p0, Lrb/f;->m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lrb/f;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V
    .locals 4

    iput-object p1, p0, Lrb/e;->h:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x80

    or-long/2addr v0, v2

    iput-wide v0, p0, Lrb/f;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x41

    invoke-virtual {p0, p1}, Landroidx/databinding/BaseObservable;->notifyPropertyChanged(I)V

    invoke-super {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final executeBindings()V
    .locals 40

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lrb/f;->n:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lrb/f;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lrb/e;->h:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    const-wide/16 v6, 0x1bf

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v13, 0x181

    const-wide/16 v15, 0x184

    const/16 v17, 0x0

    const/4 v7, 0x0

    const-wide/16 v20, 0x182

    if-eqz v6, :cond_12

    and-long v22, v2, v13

    cmp-long v6, v22, v4

    if-eqz v6, :cond_2

    if-eqz v0, :cond_0

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->B:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object/from16 v6, v17

    :goto_0
    invoke-virtual {v1, v7, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    goto :goto_1

    :cond_1
    move-object/from16 v6, v17

    :goto_1
    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v6

    goto :goto_2

    :cond_2
    move v6, v7

    :goto_2
    and-long v22, v2, v20

    cmp-long v22, v22, v4

    if-eqz v22, :cond_5

    if-eqz v0, :cond_3

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->n:Lmm/j;

    invoke-virtual {v7}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_3

    :cond_3
    move-object/from16 v7, v17

    :goto_3
    const/4 v8, 0x1

    invoke-static {v1, v8, v7}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v7, :cond_4

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lsb/f;

    goto :goto_4

    :cond_4
    move-object/from16 v7, v17

    :goto_4
    if-eqz v7, :cond_5

    invoke-virtual {v7}, Lsb/f;->i()I

    move-result v8

    iget-object v13, v7, Lsb/f;->v:Lmm/j;

    invoke-virtual {v13}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7}, Lsb/f;->g()I

    move-result v14

    iget-object v11, v7, Lsb/f;->l:Lmm/j;

    invoke-virtual {v11}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v11

    invoke-virtual {v7}, Lsb/f;->h()I

    move-result v12

    iget-object v9, v7, Lsb/f;->h:Lmm/j;

    invoke-virtual {v9}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    iget-object v10, v7, Lsb/f;->m:Lmm/j;

    invoke-virtual {v10}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v7}, Lsb/f;->j()I

    move-result v28

    iget-object v4, v7, Lsb/f;->t:Lmm/j;

    invoke-virtual {v4}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/drawable/Drawable;

    iget-object v5, v7, Lsb/f;->s:Lmm/j;

    invoke-virtual {v5}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v7}, Lsb/f;->f()I

    move-result v31

    invoke-virtual {v7}, Lsb/f;->d()I

    move-result v32

    iget-object v7, v7, Lsb/f;->u:Lmm/j;

    invoke-virtual {v7}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/drawable/Drawable;

    goto :goto_5

    :cond_5
    move-object/from16 v4, v17

    move-object v5, v4

    move-object v7, v5

    move-object v13, v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v28, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    :goto_5
    and-long v33, v2, v15

    const-wide/16 v29, 0x0

    cmp-long v33, v33, v29

    if-eqz v33, :cond_8

    if-eqz v0, :cond_6

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->M:Lkotlinx/coroutines/flow/StateFlow;

    move-object/from16 v16, v4

    goto :goto_6

    :cond_6
    move-object/from16 v16, v4

    move-object/from16 v15, v17

    :goto_6
    const/4 v4, 0x2

    invoke-static {v1, v4, v15}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v15, :cond_7

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_7

    :cond_7
    move-object/from16 v4, v17

    :goto_7
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_8

    :cond_8
    move-object/from16 v16, v4

    const/4 v4, 0x0

    :goto_8
    const-wide/16 v26, 0x188

    and-long v35, v2, v26

    const-wide/16 v29, 0x0

    cmp-long v15, v35, v29

    if-eqz v15, :cond_b

    if-eqz v0, :cond_9

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->z:Landroidx/lifecycle/MutableLiveData;

    move/from16 v35, v4

    goto :goto_9

    :cond_9
    move/from16 v35, v4

    move-object/from16 v15, v17

    :goto_9
    const/4 v4, 0x3

    invoke-virtual {v1, v4, v15}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v15, :cond_a

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    goto :goto_a

    :cond_a
    move-object/from16 v4, v17

    :goto_a
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_b

    :cond_b
    move/from16 v35, v4

    const/4 v4, 0x0

    :goto_b
    const-wide/16 v24, 0x190

    and-long v36, v2, v24

    const-wide/16 v29, 0x0

    cmp-long v15, v36, v29

    if-eqz v15, :cond_e

    if-eqz v0, :cond_c

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->K:Lkotlinx/coroutines/flow/StateFlow;

    move/from16 v36, v4

    goto :goto_c

    :cond_c
    move/from16 v36, v4

    move-object/from16 v15, v17

    :goto_c
    const/4 v4, 0x4

    invoke-static {v1, v4, v15}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v15, :cond_d

    invoke-interface {v15}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    goto :goto_d

    :cond_d
    move-object/from16 v4, v17

    :goto_d
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v4

    goto :goto_e

    :cond_e
    move/from16 v36, v4

    const/4 v4, 0x0

    :goto_e
    const-wide/16 v18, 0x1a0

    and-long v37, v2, v18

    const-wide/16 v29, 0x0

    cmp-long v15, v37, v29

    if-eqz v15, :cond_11

    if-eqz v0, :cond_f

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_f

    :cond_f
    move-object/from16 v0, v17

    :goto_f
    const/4 v15, 0x5

    invoke-static {v1, v15, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_10

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v17, v0

    check-cast v17, Ljava/lang/Float;

    :cond_10
    invoke-static/range {v17 .. v17}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v0

    goto :goto_10

    :cond_11
    const/4 v0, 0x0

    :goto_10
    move/from16 v39, v0

    move/from16 v23, v4

    move-object/from16 v15, v16

    move/from16 v0, v31

    move/from16 v4, v32

    move/from16 v22, v35

    move/from16 v17, v36

    move/from16 v16, v6

    move-object v6, v13

    move-object v13, v7

    move v7, v14

    move-object v14, v5

    move/from16 v5, v28

    goto :goto_11

    :cond_12
    move-object/from16 v6, v17

    move-object v13, v6

    move-object v14, v13

    move-object v15, v14

    const/4 v0, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v39, 0x0

    :goto_11
    and-long v20, v2, v20

    const-wide/16 v28, 0x0

    cmp-long v20, v20, v28

    if-eqz v20, :cond_13

    move-wide/from16 v20, v2

    iget-object v2, v1, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    int-to-float v3, v7

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v2, v1, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    iget-object v2, v1, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    int-to-float v7, v12

    invoke-static {v2, v7}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v2, v1, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    invoke-static {v2, v14}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setDrawableTop(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v1, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    invoke-static {v2, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v2, v1, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    invoke-static {v2, v9}, Luh/a;->a0(Lwb/c;I)V

    iget-object v2, v1, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v2, v1, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    iget-object v2, v1, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    invoke-static {v2, v7}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v2, v1, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    invoke-static {v2, v15}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setDrawableTop(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v1, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    invoke-static {v2, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v2, v1, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    invoke-static {v2, v9}, Luh/a;->a0(Lwb/c;I)V

    iget-object v2, v1, Lrb/f;->l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v2, v1, Lrb/f;->l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    iget-object v2, v1, Lrb/f;->l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    invoke-static {v2, v7}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v2, v1, Lrb/f;->l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    invoke-static {v2, v13}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setDrawableTop(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v1, Lrb/f;->l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    invoke-static {v2, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v2, v1, Lrb/f;->l:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WidgetButton;

    invoke-static {v2, v9}, Luh/a;->a0(Lwb/c;I)V

    iget-object v2, v1, Lrb/f;->m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v2, v1, Lrb/f;->m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    iget-object v0, v1, Lrb/f;->m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-static {v0, v7}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v0, v1, Lrb/f;->m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-static {v0, v6}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setDrawableTop(Landroid/widget/TextView;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v1, Lrb/f;->m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v0, v1, Lrb/f;->m:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/HomeSettingButton;

    invoke-static {v0, v9}, Luh/a;->a0(Lwb/c;I)V

    iget-object v0, v1, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    const-string v2, "view"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iput v5, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, v1, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    invoke-static {v0, v8}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginBottom(Landroid/view/View;I)V

    iget-object v0, v1, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    invoke-static {v0, v11}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginLeft(Landroid/view/View;I)V

    iget-object v0, v1, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    invoke-static {v0, v10}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginRight(Landroid/view/View;I)V

    goto :goto_12

    :cond_13
    move-wide/from16 v20, v2

    :goto_12
    const-wide/16 v2, 0x190

    and-long v2, v20, v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_14

    iget-object v0, v1, Lrb/f;->j:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/WallpaperButton;

    move/from16 v2, v23

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_14
    const-wide/16 v2, 0x184

    and-long v2, v20, v2

    cmp-long v0, v2, v4

    if-eqz v0, :cond_15

    iget-object v0, v1, Lrb/f;->k:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/ThemeButton;

    move/from16 v2, v22

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_15
    const-wide/16 v2, 0x188

    and-long v2, v20, v2

    cmp-long v0, v2, v4

    const/16 v2, 0xb

    if-eqz v0, :cond_16

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v2, :cond_16

    iget-object v0, v1, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    move/from16 v3, v17

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_16
    const-wide/16 v6, 0x181

    and-long v6, v20, v6

    cmp-long v0, v6, v4

    if-eqz v0, :cond_17

    iget-object v0, v1, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    move/from16 v6, v16

    invoke-virtual {v0, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_17
    const-wide/16 v6, 0x1a0

    and-long v6, v20, v6

    cmp-long v0, v6, v4

    if-eqz v0, :cond_18

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v2, :cond_18

    iget-object v0, v1, Lrb/e;->e:Lcom/honeyspace/ui/honeypots/homescreen/pageedit/PageEditPanel;

    move/from16 v1, v39

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    :cond_18
    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_0

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :cond_0
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final invalidateAll()V
    .locals 2

    monitor-enter p0

    const-wide/16 v0, 0x100

    :try_start_0
    iput-wide v0, p0, Lrb/f;->n:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->requestRebind()V

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final onFieldChange(ILjava/lang/Object;I)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_a

    if-eq p1, v1, :cond_8

    const/4 v2, 0x2

    if-eq p1, v2, :cond_6

    const/4 v2, 0x3

    if-eq p1, v2, :cond_4

    const/4 v2, 0x4

    if-eq p1, v2, :cond_2

    const/4 v2, 0x5

    if-eq p1, v2, :cond_0

    return v0

    :cond_0
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x20

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/f;->n:J

    monitor-exit p0

    move v0, v1

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_1
    :goto_0
    return v0

    :cond_2
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x10

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/f;->n:J

    monitor-exit p0

    move v0, v1

    goto :goto_1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :cond_3
    :goto_1
    return v0

    :cond_4
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x8

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/f;->n:J

    monitor-exit p0

    move v0, v1

    goto :goto_2

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p1

    :cond_5
    :goto_2
    return v0

    :cond_6
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/f;->n:J

    monitor-exit p0

    move v0, v1

    goto :goto_3

    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw p1

    :cond_7
    :goto_3
    return v0

    :cond_8
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/f;->n:J

    monitor-exit p0

    move v0, v1

    goto :goto_4

    :catchall_4
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    throw p1

    :cond_9
    :goto_4
    return v0

    :cond_a
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_b

    monitor-enter p0

    :try_start_5
    iget-wide p1, p0, Lrb/f;->n:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/f;->n:J

    monitor-exit p0

    move v0, v1

    goto :goto_5

    :catchall_5
    move-exception p1

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    throw p1

    :cond_b
    :goto_5
    return v0
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x30

    if-ne v0, p1, :cond_0

    check-cast p2, Lwb/d;

    iput-object p2, p0, Lrb/e;->i:Lwb/d;

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    invoke-virtual {p0, p2}, Lrb/f;->c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
