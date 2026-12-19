.class public final Lrf/b;
.super Lrf/a;
.source "SourceFile"


# instance fields
.field public j:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    check-cast v0, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0, p1, p2, v0}, Lrf/a;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/common/iconview/IconView;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lrf/b;->j:J

    iget-object p1, p0, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lrf/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final d(Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 4

    iput-object p1, p0, Lrf/a;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrf/b;->j:J

    const-wide/16 v2, 0x400

    or-long/2addr v0, v2

    iput-wide v0, p0, Lrf/b;->j:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x27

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
    .locals 42

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lrf/b;->j:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lrf/b;->j:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lrf/a;->h:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-wide/16 v6, 0xfff

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v11, 0xc40

    const-wide/16 v13, 0xc10

    const-wide/16 v15, 0xc20

    const-wide/16 v17, 0xd00

    const-wide/16 v19, 0xc04

    const-wide/16 v21, 0xe00

    const-wide/16 v23, 0xc02

    const-wide/16 v25, 0xc01

    const-wide/16 v27, 0xc08

    const/4 v7, 0x0

    if-eqz v6, :cond_19

    and-long v29, v2, v25

    cmp-long v6, v29, v4

    if-eqz v6, :cond_1

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getStyle()Landroidx/lifecycle/MutableLiveData;

    move-result-object v6

    goto :goto_0

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {v1, v7, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_1

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/IconStyle;

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    and-long v29, v2, v23

    cmp-long v29, v29, v4

    if-eqz v29, :cond_4

    if-eqz v0, :cond_2

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getContrastWord()Landroidx/lifecycle/MutableLiveData;

    move-result-object v29

    move-object/from16 v7, v29

    goto :goto_2

    :cond_2
    const/4 v7, 0x0

    :goto_2
    const/4 v8, 0x1

    invoke-virtual {v1, v8, v7}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/CharSequence;

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    :goto_3
    if-eqz v7, :cond_4

    invoke-interface {v7}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_4

    :cond_4
    const/4 v7, 0x0

    :goto_4
    and-long v31, v2, v19

    cmp-long v8, v31, v4

    if-eqz v8, :cond_6

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getMultiSelectMode()Landroidx/lifecycle/MutableLiveData;

    move-result-object v8

    goto :goto_5

    :cond_5
    const/4 v8, 0x0

    :goto_5
    const/4 v9, 0x2

    invoke-virtual {v1, v9, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_6

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    goto :goto_6

    :cond_6
    const/4 v8, 0x0

    :goto_6
    and-long v9, v2, v27

    cmp-long v9, v9, v4

    if-eqz v9, :cond_9

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v9

    goto :goto_7

    :cond_7
    const/4 v9, 0x0

    :goto_7
    const/4 v10, 0x3

    invoke-virtual {v1, v10, v9}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v9, :cond_8

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    goto :goto_8

    :cond_8
    const/4 v9, 0x0

    :goto_8
    if-eqz v9, :cond_9

    invoke-interface {v9}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_9

    :cond_9
    const/4 v9, 0x0

    :goto_9
    and-long v33, v2, v13

    cmp-long v10, v33, v4

    if-eqz v10, :cond_c

    if-eqz v0, :cond_a

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getShowMinusButton()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    goto :goto_a

    :cond_a
    const/4 v10, 0x0

    :goto_a
    const/4 v13, 0x4

    invoke-virtual {v1, v13, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_b

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    goto :goto_b

    :cond_b
    const/4 v10, 0x0

    :goto_b
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v10

    goto :goto_c

    :cond_c
    const/4 v10, 0x0

    :goto_c
    and-long v13, v2, v15

    cmp-long v13, v13, v4

    if-eqz v13, :cond_e

    if-eqz v0, :cond_d

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getBadgeType()Landroidx/lifecycle/MutableLiveData;

    move-result-object v13

    goto :goto_d

    :cond_d
    const/4 v13, 0x0

    :goto_d
    const/4 v14, 0x5

    invoke-virtual {v1, v14, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_e

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/honeyspace/sdk/source/BadgeType;

    goto :goto_e

    :cond_e
    const/4 v13, 0x0

    :goto_e
    and-long v35, v2, v11

    cmp-long v14, v35, v4

    if-eqz v14, :cond_10

    if-eqz v0, :cond_f

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getSupplier()Landroidx/lifecycle/MutableLiveData;

    move-result-object v14

    goto :goto_f

    :cond_f
    const/4 v14, 0x0

    :goto_f
    const/4 v11, 0x6

    invoke-virtual {v1, v11, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_10

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lx0/h;

    goto :goto_10

    :cond_10
    const/4 v11, 0x0

    :goto_10
    const-wide/16 v31, 0xc80

    and-long v37, v2, v31

    cmp-long v12, v37, v4

    if-eqz v12, :cond_12

    if-eqz v0, :cond_11

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v12

    goto :goto_11

    :cond_11
    const/4 v12, 0x0

    :goto_11
    const/4 v14, 0x7

    invoke-virtual {v1, v14, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v12, :cond_12

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/honeyspace/sdk/source/entity/IconState;

    goto :goto_12

    :cond_12
    const/4 v12, 0x0

    :goto_12
    and-long v37, v2, v17

    cmp-long v14, v37, v4

    if-eqz v14, :cond_15

    if-eqz v0, :cond_13

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getBadgeCount()Landroidx/lifecycle/MutableLiveData;

    move-result-object v14

    goto :goto_13

    :cond_13
    const/4 v14, 0x0

    :goto_13
    const/16 v15, 0x8

    invoke-virtual {v1, v15, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_14

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    goto :goto_14

    :cond_14
    const/4 v14, 0x0

    :goto_14
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v14

    goto :goto_15

    :cond_15
    const/4 v14, 0x0

    :goto_15
    const-wide/16 v15, 0xc00

    and-long v39, v2, v15

    cmp-long v15, v39, v4

    if-eqz v15, :cond_16

    if-eqz v0, :cond_16

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v15

    move/from16 v29, v15

    goto :goto_16

    :cond_16
    const/16 v29, 0x0

    :goto_16
    and-long v15, v2, v21

    cmp-long v15, v15, v4

    if-eqz v15, :cond_18

    if-eqz v0, :cond_17

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/entity/IconItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    goto :goto_17

    :cond_17
    const/4 v0, 0x0

    :goto_17
    const/16 v15, 0x9

    invoke-virtual {v1, v15, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    move-object v15, v8

    move-object v8, v9

    move-object v9, v0

    move/from16 v0, v29

    goto :goto_18

    :cond_18
    move-object v15, v8

    move-object v8, v9

    move/from16 v0, v29

    const/4 v9, 0x0

    :goto_18
    move-object/from16 v41, v11

    move-object v11, v6

    move-object v6, v7

    move v7, v14

    move-object v14, v12

    move-object/from16 v12, v41

    goto :goto_19

    :cond_19
    const/4 v0, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_19
    and-long v27, v2, v27

    cmp-long v16, v27, v4

    if-eqz v16, :cond_1a

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v8}, Lcom/honeyspace/ui/common/iconview/IconView;->setLabel(Ljava/lang/String;)V

    :cond_1a
    and-long v4, v2, v23

    const-wide/16 v23, 0x0

    cmp-long v4, v4, v23

    if-eqz v4, :cond_1b

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v6}, Lcom/honeyspace/ui/common/iconview/IconView;->setContrastWord(Ljava/lang/CharSequence;)V

    :cond_1b
    and-long v4, v2, v21

    cmp-long v4, v4, v23

    if-eqz v4, :cond_1c

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v9}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    :cond_1c
    and-long v4, v2, v17

    cmp-long v4, v4, v23

    if-eqz v4, :cond_1d

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v7}, Lcom/honeyspace/ui/common/iconview/IconView;->setBadgeCount(I)V

    :cond_1d
    const-wide/16 v4, 0xc20

    and-long/2addr v4, v2

    cmp-long v4, v4, v23

    if-eqz v4, :cond_1e

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v13}, Lcom/honeyspace/ui/common/iconview/IconView;->setBadgeType(Lcom/honeyspace/sdk/source/BadgeType;)V

    :cond_1e
    and-long v4, v2, v25

    cmp-long v4, v4, v23

    if-eqz v4, :cond_1f

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v11}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    :cond_1f
    const-wide/16 v4, 0xc40

    and-long/2addr v4, v2

    cmp-long v4, v4, v23

    if-eqz v4, :cond_20

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v12}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconSupplier(Lx0/h;)V

    :cond_20
    const-wide/16 v4, 0xc80

    and-long/2addr v4, v2

    cmp-long v4, v4, v23

    if-eqz v4, :cond_21

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v14}, Lcom/honeyspace/ui/common/iconview/IconView;->setIconState(Lcom/honeyspace/sdk/source/entity/IconState;)V

    :cond_21
    const-wide/16 v4, 0xc00

    and-long/2addr v4, v2

    cmp-long v4, v4, v23

    if-eqz v4, :cond_22

    iget-object v4, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4, v0}, Lcom/honeyspace/ui/common/iconview/IconView;->setItemId(I)V

    :cond_22
    and-long v4, v2, v19

    cmp-long v0, v4, v23

    if-eqz v0, :cond_23

    iget-object v0, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0, v15}, Lcom/honeyspace/ui/common/iconview/IconView;->setMultiSelectMode(Lcom/honeyspace/sdk/source/entity/MultiSelectMode;)V

    :cond_23
    const-wide/16 v4, 0xc10

    and-long/2addr v2, v4

    cmp-long v0, v2, v23

    if-eqz v0, :cond_24

    iget-object v0, v1, Lrf/a;->e:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v0, v10}, Lcom/honeyspace/ui/common/iconview/IconView;->setShowMinusButton(Z)V

    :cond_24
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
    iget-wide v0, p0, Lrf/b;->j:J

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

    const-wide/16 v0, 0x800

    :try_start_0
    iput-wide v0, p0, Lrf/b;->j:J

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
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    return v1

    :pswitch_0
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x200

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    move v0, v1

    :goto_0
    return v0

    :pswitch_1
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x100

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_1

    :catchall_1
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    :cond_1
    move v0, v1

    :goto_1
    return v0

    :pswitch_2
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_2

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x80

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_2

    :catchall_2
    move-exception p1

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p1

    :cond_2
    move v0, v1

    :goto_2
    return v0

    :pswitch_3
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x40

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_3

    :catchall_3
    move-exception p1

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw p1

    :cond_3
    move v0, v1

    :goto_3
    return v0

    :pswitch_4
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_4

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x20

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_4

    :catchall_4
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    throw p1

    :cond_4
    move v0, v1

    :goto_4
    return v0

    :pswitch_5
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_5
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x10

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_5

    :catchall_5
    move-exception p1

    monitor-exit p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    throw p1

    :cond_5
    move v0, v1

    :goto_5
    return v0

    :pswitch_6
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_6

    monitor-enter p0

    :try_start_6
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x8

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_6

    :catchall_6
    move-exception p1

    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    throw p1

    :cond_6
    move v0, v1

    :goto_6
    return v0

    :pswitch_7
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_7
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x4

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_7

    :catchall_7
    move-exception p1

    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    throw p1

    :cond_7
    move v0, v1

    :goto_7
    return v0

    :pswitch_8
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_8

    monitor-enter p0

    :try_start_8
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x2

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_8

    :catchall_8
    move-exception p1

    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    throw p1

    :cond_8
    move v0, v1

    :goto_8
    return v0

    :pswitch_9
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_9
    iget-wide p1, p0, Lrf/b;->j:J

    const-wide/16 v1, 0x1

    or-long/2addr p1, v1

    iput-wide p1, p0, Lrf/b;->j:J

    monitor-exit p0

    goto :goto_9

    :catchall_9
    move-exception p1

    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    throw p1

    :cond_9
    move v0, v1

    :goto_9
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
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

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x27

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-virtual {p0, p2}, Lrf/b;->d(Lcom/honeyspace/sdk/source/entity/IconItem;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
