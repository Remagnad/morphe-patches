.class public final Lkf/h;
.super Lkf/g;
.source "SourceFile"


# instance fields
.field public j:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v2, v0, v2

    check-cast v2, Landroidx/appcompat/widget/SwitchCompat;

    const/4 v3, 0x0

    aget-object v0, v0, v3

    check-cast v0, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    invoke-direct {p0, p1, p2, v2, v0}, Lkf/g;-><init>(Ljava/lang/Object;Landroid/view/View;Landroidx/appcompat/widget/SwitchCompat;Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lkf/h;->j:J

    iget-object p1, p0, Lkf/g;->e:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lkf/g;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lkf/h;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V
    .locals 4

    iput-object p1, p0, Lkf/g;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lkf/h;->j:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lkf/h;->j:J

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
    .locals 18

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lkf/h;->j:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lkf/h;->j:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lkf/g;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const-wide/16 v6, 0xf

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v8, 0xe

    const/4 v10, 0x0

    if-eqz v6, :cond_8

    const/4 v11, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v12

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->X:Llf/s;

    goto :goto_0

    :cond_0
    move-object v0, v11

    move-object v12, v0

    :goto_0
    const/4 v13, 0x1

    invoke-static {v1, v13, v12}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v12, :cond_1

    invoke-interface {v12}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Llf/r;

    goto :goto_1

    :cond_1
    move-object v12, v11

    :goto_1
    if-eqz v0, :cond_2

    iget-object v0, v0, Llf/s;->o:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_2

    :cond_2
    move-object v0, v11

    :goto_2
    invoke-static {v1, v10, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    and-long v13, v2, v8

    cmp-long v13, v13, v4

    if-eqz v13, :cond_3

    if-eqz v12, :cond_3

    invoke-virtual {v12}, Llf/r;->d()I

    move-result v13

    iget-object v14, v12, Llf/r;->O:Lmm/j;

    invoke-virtual {v14}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Number;

    invoke-virtual {v14}, Ljava/lang/Number;->floatValue()F

    move-result v14

    invoke-virtual {v12}, Llf/r;->p()I

    move-result v15

    iget-object v7, v12, Llf/r;->N:Lmm/j;

    invoke-virtual {v7}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    goto :goto_3

    :cond_3
    move v7, v10

    move v13, v7

    move v15, v13

    const/4 v14, 0x0

    :goto_3
    if-eqz v12, :cond_4

    invoke-virtual {v12}, Llf/r;->R()Landroid/graphics/Point;

    move-result-object v16

    invoke-virtual {v12}, Llf/r;->t()F

    move-result v12

    move-object/from16 v17, v16

    move/from16 v16, v12

    move-object/from16 v12, v17

    goto :goto_4

    :cond_4
    move-object v12, v11

    const/16 v16, 0x0

    :goto_4
    if-eqz v0, :cond_5

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Llf/b;

    :cond_5
    if-eqz v12, :cond_6

    iget v0, v12, Landroid/graphics/Point;->x:I

    goto :goto_5

    :cond_6
    move v0, v10

    :goto_5
    if-eqz v11, :cond_7

    invoke-virtual {v11}, Llf/b;->e()I

    move-result v10

    :cond_7
    move v11, v7

    move/from16 v7, v16

    move/from16 v17, v10

    move v10, v0

    move/from16 v0, v17

    goto :goto_6

    :cond_8
    move v0, v10

    move v11, v0

    move v13, v11

    move v15, v13

    const/4 v7, 0x0

    const/4 v14, 0x0

    :goto_6
    and-long/2addr v2, v8

    cmp-long v2, v2, v4

    if-eqz v2, :cond_a

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v2

    const/16 v3, 0xb

    if-lt v2, v3, :cond_9

    iget-object v2, v1, Lkf/g;->e:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v2, v14}, Landroid/view/View;->setScaleX(F)V

    iget-object v2, v1, Lkf/g;->e:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v2, v14}, Landroid/view/View;->setScaleY(F)V

    :cond_9
    iget-object v2, v1, Lkf/g;->e:Landroidx/appcompat/widget/SwitchCompat;

    int-to-float v3, v11

    invoke-static {v2, v3}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v2, v1, Lkf/g;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    invoke-static {v2, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v2, v1, Lkf/g;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    invoke-static {v2, v15}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    :cond_a
    if-eqz v6, :cond_b

    iget-object v1, v1, Lkf/g;->e:Landroidx/appcompat/widget/SwitchCompat;

    invoke-static {v1, v10, v7, v0}, Lcom/honeyspace/ui/common/BindingAdapters;->setMinusLayoutMarginHorizontal(Landroid/view/View;IFI)V

    :cond_b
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
    iget-wide v0, p0, Lkf/h;->j:J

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

    const-wide/16 v0, 0x8

    :try_start_0
    iput-wide v0, p0, Lkf/h;->j:J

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

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_0

    return v0

    :cond_0
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lkf/h;->j:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lkf/h;->j:J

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
    iget-wide p1, p0, Lkf/h;->j:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lkf/h;->j:J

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
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x41

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    invoke-virtual {p0, p2}, Lkf/h;->c(Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
