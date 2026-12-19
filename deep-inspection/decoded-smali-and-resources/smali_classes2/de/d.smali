.class public final Lde/d;
.super Lde/c;
.source "SourceFile"


# instance fields
.field public l:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    check-cast v0, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    invoke-direct {p0, p1, p2, v0}, Lde/c;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lde/d;->l:J

    iget-object p1, p0, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lde/d;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/time/Duration;)V
    .locals 4

    iput-object p1, p0, Lde/c;->h:Ljava/time/Duration;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/d;->l:J

    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/d;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x13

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

.method public final d(Ljava/lang/String;)V
    .locals 4

    iput-object p1, p0, Lde/c;->i:Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/d;->l:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/d;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x2f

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

.method public final e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V
    .locals 4

    iput-object p1, p0, Lde/c;->j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/d;->l:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/d;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x39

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
    .locals 23

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lde/d;->l:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lde/d;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lde/c;->j:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    iget-object v6, v1, Lde/c;->h:Ljava/time/Duration;

    iget-object v7, v1, Lde/c;->k:Ljava/lang/Integer;

    iget-object v8, v1, Lde/c;->i:Ljava/lang/String;

    const-wide/16 v9, 0x47

    and-long/2addr v9, v2

    cmp-long v9, v9, v4

    const-wide/16 v10, 0x45

    const-wide/16 v13, 0x46

    const/4 v15, 0x1

    const/4 v12, 0x0

    const/16 v17, 0x0

    if-eqz v9, :cond_5

    and-long v18, v2, v10

    cmp-long v9, v18, v4

    if-eqz v9, :cond_2

    if-eqz v0, :cond_0

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->E:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object/from16 v9, v17

    :goto_0
    invoke-virtual {v1, v12, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_1

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Float;

    goto :goto_1

    :cond_1
    move-object/from16 v9, v17

    :goto_1
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v9

    goto :goto_2

    :cond_2
    const/4 v9, 0x0

    :goto_2
    and-long v18, v2, v13

    cmp-long v18, v18, v4

    if-eqz v18, :cond_6

    if-eqz v0, :cond_3

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->C:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_3
    move-object/from16 v0, v17

    :goto_3
    invoke-virtual {v1, v15, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    goto :goto_4

    :cond_4
    move-object/from16 v0, v17

    :goto_4
    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v0

    move/from16 v16, v0

    goto :goto_5

    :cond_5
    const/4 v9, 0x0

    :cond_6
    const/16 v16, 0x0

    :goto_5
    const-wide/16 v18, 0x48

    and-long v20, v2, v18

    cmp-long v0, v20, v4

    if-eqz v0, :cond_9

    if-nez v6, :cond_7

    move/from16 v20, v15

    goto :goto_6

    :cond_7
    move/from16 v20, v12

    :goto_6
    if-eqz v0, :cond_a

    if-eqz v20, :cond_8

    const-wide/16 v21, 0x100

    goto :goto_7

    :cond_8
    const-wide/16 v21, 0x80

    :goto_7
    or-long v2, v2, v21

    goto :goto_8

    :cond_9
    move/from16 v20, v12

    :cond_a
    :goto_8
    const-wide/16 v21, 0x70

    and-long v21, v2, v21

    cmp-long v0, v21, v4

    if-eqz v0, :cond_b

    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v7

    goto :goto_9

    :cond_b
    move v7, v12

    :goto_9
    and-long v18, v2, v18

    cmp-long v18, v18, v4

    if-eqz v18, :cond_c

    if-eqz v20, :cond_d

    sget-object v6, Ljava/time/Duration;->ZERO:Ljava/time/Duration;

    goto :goto_a

    :cond_c
    move-object/from16 v6, v17

    :cond_d
    :goto_a
    if-eqz v18, :cond_11

    iget-object v10, v1, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    invoke-static {v10, v6}, Lhi/a;->f1(Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;Ljava/time/Duration;)V

    iget-object v10, v1, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    const-string v11, "digitalWellBeing"

    invoke-static {v10, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v11, "duration"

    invoke-static {v6, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/time/Duration;->toHours()J

    move-result-wide v4

    long-to-int v11, v4

    invoke-virtual {v6, v4, v5}, Ljava/time/Duration;->minusHours(J)Ljava/time/Duration;

    move-result-object v4

    invoke-virtual {v4}, Ljava/time/Duration;->toMinutes()J

    move-result-wide v4

    long-to-int v4, v4

    invoke-virtual {v10}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    if-lez v11, :cond_f

    if-nez v4, :cond_e

    new-array v4, v15, [Ljava/lang/Object;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v12

    const v6, 0x7f110001

    invoke-virtual {v5, v6, v11, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_e
    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v6, v12

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v15

    const v4, 0x7f1300c2

    invoke-virtual {v5, v4, v6}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_f
    if-nez v4, :cond_10

    const v4, 0x7f1300c3

    invoke-virtual {v5, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_10
    new-array v6, v15, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    aput-object v11, v6, v12

    const v11, 0x7f110002

    invoke-virtual {v5, v11, v4, v6}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :goto_b
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_11
    and-long v4, v2, v13

    const-wide/16 v10, 0x0

    cmp-long v4, v4, v10

    if-eqz v4, :cond_12

    iget-object v4, v1, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    const-string v5, "digitalWellBeing"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float v5, v5, v16

    invoke-virtual {v4, v5}, Landroid/view/View;->setTranslationY(F)V

    invoke-virtual {v4}, Landroid/view/View;->invalidateOutline()V

    :cond_12
    const-wide/16 v4, 0x45

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_13

    iget-object v2, v1, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    const-string v3, "digitalWellBeing"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v3, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->getShrinkCornerRadius()F

    move-result v4

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->getFullCornerRadius()F

    move-result v5

    invoke-virtual {v3, v9, v4, v5}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;->setCornerRadius(F)V

    :cond_13
    if-eqz v0, :cond_14

    iget-object v0, v1, Lde/c;->e:Lcom/honeyspace/ui/honeypots/tasklist/presentation/DigitalWellBeing;

    const-string v1, "digitalWellBeing"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lie/g;

    invoke-direct {v1, v8, v7}, Lie/g;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_14
    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final f(Ljava/lang/Integer;)V
    .locals 4

    iput-object p1, p0, Lde/c;->k:Ljava/lang/Integer;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/d;->l:J

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    iput-wide v0, p0, Lde/d;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x3f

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

.method public final hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lde/d;->l:J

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

    const-wide/16 v0, 0x40

    :try_start_0
    iput-wide v0, p0, Lde/d;->l:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lde/d;->l:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/d;->l:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lde/d;->l:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lde/d;->l:J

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

    const/16 v0, 0x39

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    invoke-virtual {p0, p2}, Lde/d;->e(Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x13

    if-ne v0, p1, :cond_1

    check-cast p2, Ljava/time/Duration;

    invoke-virtual {p0, p2}, Lde/d;->c(Ljava/time/Duration;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x3f

    if-ne v0, p1, :cond_2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p2}, Lde/d;->f(Ljava/lang/Integer;)V

    goto :goto_0

    :cond_2
    const/16 v0, 0x2f

    if-ne v0, p1, :cond_3

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Lde/d;->d(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_3
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
