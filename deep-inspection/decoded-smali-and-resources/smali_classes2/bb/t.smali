.class public final Lbb/t;
.super Lbb/s;
.source "SourceFile"


# static fields
.field public static final t:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

.field public static final u:Landroid/util/SparseIntArray;


# instance fields
.field public s:J


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lbb/t;->t:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "open_popup_folder_title"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/16 v4, 0x8

    const/4 v5, 0x0

    aput v4, v3, v5

    new-array v2, v2, [I

    const v4, 0x7f0d00f8

    aput v4, v2, v5

    invoke-virtual {v0, v5, v1, v3, v2}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lbb/t;->u:Landroid/util/SparseIntArray;

    const v1, 0x7f0a03b5

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a0216

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 15

    move-object v12, p0

    move-object/from16 v13, p2

    sget-object v0, Lbb/t;->t:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    sget-object v1, Lbb/t;->u:Landroid/util/SparseIntArray;

    const/16 v2, 0x9

    move-object/from16 v3, p1

    invoke-static {v3, v13, v2, v0, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageView;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v5, v1

    check-cast v5, Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    const/4 v1, 0x1

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    const/4 v1, 0x6

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    new-instance v10, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x7

    aget-object v1, v0, v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-direct {v10, v1}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    const/16 v1, 0x8

    aget-object v1, v0, v1

    move-object v11, v1

    check-cast v11, Lbb/u;

    new-instance v14, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    check-cast v0, Landroid/view/ViewStub;

    invoke-direct {v14, v0}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    move-object v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v11

    move-object v11, v14

    invoke-direct/range {v0 .. v11}, Lbb/s;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;Landroidx/databinding/ViewStubProxy;Lbb/u;Landroidx/databinding/ViewStubProxy;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v12, Lbb/t;->s:J

    iget-object v0, v12, Lbb/s;->e:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lbb/s;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lbb/s;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lbb/s;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lbb/s;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0, p0}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v12, Lbb/s;->n:Lbb/u;

    invoke-virtual {p0, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v12, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0, p0}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    invoke-virtual {p0, v13}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lbb/t;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V
    .locals 4

    iput-object p1, p0, Lbb/s;->q:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/t;->s:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/t;->s:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x16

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

.method public final d(Lhb/i0;)V
    .locals 4

    iput-object p1, p0, Lbb/s;->p:Lhb/i0;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/t;->s:J

    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/t;->s:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x43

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
    .locals 47

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lbb/t;->s:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lbb/t;->s:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lbb/s;->p:Lhb/i0;

    iget-object v6, v1, Lbb/s;->q:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    const-wide/16 v7, 0x4e

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    const-wide/16 v10, 0x4a

    const/4 v12, 0x1

    const-wide/16 v13, 0x80

    const-wide/32 v15, 0x8000

    const/16 v17, 0x8

    const/16 v18, 0x0

    const-wide/16 v19, 0x48

    const/16 v21, 0x0

    const/16 v22, 0x0

    if-eqz v7, :cond_1a

    and-long v23, v2, v19

    cmp-long v7, v23, v4

    if-eqz v7, :cond_12

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lhb/i0;->K0()Z

    move-result v23

    invoke-virtual {v0}, Lhb/i0;->m0()Z

    move-result v24

    invoke-virtual {v0}, Lhb/i0;->n0()Z

    move-result v25

    invoke-virtual {v0}, Lhb/i0;->T()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v8

    sget-object v9, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getWALLPAPER_THEME_COLOR()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v9

    invoke-interface {v8, v9}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v8

    invoke-interface {v8}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-lez v8, :cond_0

    move v8, v12

    goto :goto_0

    :cond_0
    move/from16 v8, v22

    :goto_0
    if-ne v8, v12, :cond_1

    move v8, v12

    goto :goto_1

    :cond_1
    move/from16 v8, v22

    :goto_1
    invoke-virtual {v0}, Lhb/i0;->o0()Z

    move-result v9

    iget-object v12, v0, Lhb/i0;->H:Lcb/h;

    goto :goto_2

    :cond_2
    move-object/from16 v12, v21

    move/from16 v8, v22

    move v9, v8

    move/from16 v23, v9

    move/from16 v24, v23

    move/from16 v25, v24

    :goto_2
    if-eqz v7, :cond_4

    if-eqz v23, :cond_3

    const-wide/16 v29, 0x400

    goto :goto_3

    :cond_3
    const-wide/16 v29, 0x200

    :goto_3
    or-long v2, v2, v29

    :cond_4
    and-long v29, v2, v19

    cmp-long v7, v29, v4

    if-eqz v7, :cond_6

    if-eqz v24, :cond_5

    const-wide/32 v29, 0x100000

    goto :goto_4

    :cond_5
    const-wide/32 v29, 0x80000

    :goto_4
    or-long v2, v2, v29

    :cond_6
    and-long v29, v2, v19

    cmp-long v7, v29, v4

    if-eqz v7, :cond_8

    if-eqz v25, :cond_7

    const-wide/16 v29, 0x4000

    goto :goto_5

    :cond_7
    const-wide/16 v29, 0x2000

    :goto_5
    or-long v2, v2, v29

    :cond_8
    and-long v29, v2, v19

    cmp-long v7, v29, v4

    if-eqz v7, :cond_a

    if-eqz v8, :cond_9

    const-wide/16 v29, 0x100

    or-long v2, v2, v29

    goto :goto_6

    :cond_9
    or-long/2addr v2, v13

    :cond_a
    :goto_6
    and-long v29, v2, v19

    cmp-long v7, v29, v4

    if-eqz v7, :cond_c

    if-eqz v9, :cond_b

    const-wide/32 v29, 0x10000

    or-long v2, v2, v29

    const-wide/32 v29, 0x40000

    goto :goto_7

    :cond_b
    or-long/2addr v2, v15

    const-wide/32 v29, 0x20000

    :goto_7
    or-long v2, v2, v29

    :cond_c
    iget-object v7, v1, Lbb/s;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    if-eqz v23, :cond_d

    const v23, 0x7f08011a

    goto :goto_8

    :cond_d
    const v23, 0x7f08011b

    :goto_8
    move/from16 v15, v23

    invoke-static {v7, v15}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    if-eqz v24, :cond_e

    move/from16 v15, v22

    goto :goto_9

    :cond_e
    move/from16 v15, v17

    :goto_9
    if-eqz v25, :cond_f

    move/from16 v16, v22

    goto :goto_a

    :cond_f
    move/from16 v16, v17

    :goto_a
    if-eqz v9, :cond_10

    move/from16 v23, v22

    goto :goto_b

    :cond_10
    move/from16 v23, v17

    :goto_b
    if-eqz v12, :cond_11

    iget-object v12, v12, Lcb/h;->t:Lcb/i;

    goto :goto_c

    :cond_11
    move-object/from16 v12, v21

    :goto_c
    if-eqz v12, :cond_13

    invoke-virtual {v12}, Lcb/i;->l()I

    move-result v24

    invoke-virtual {v12}, Lcb/i;->k()I

    move-result v25

    invoke-virtual {v12}, Lcb/i;->d()I

    move-result v31

    invoke-virtual {v12}, Lcb/i;->h()I

    move-result v32

    invoke-virtual {v12}, Lcb/i;->j()I

    move-result v33

    invoke-virtual {v12}, Lcb/i;->m()I

    move-result v34

    invoke-virtual {v12}, Lcb/i;->c()I

    move-result v35

    invoke-virtual {v12}, Lcb/i;->f()I

    move-result v36

    invoke-virtual {v12}, Lcb/i;->b()I

    move-result v37

    invoke-virtual {v12}, Lcb/i;->i()I

    move-result v38

    invoke-virtual {v12}, Lcb/i;->g()I

    move-result v39

    goto :goto_d

    :cond_12
    move-object/from16 v7, v21

    move-object v12, v7

    move/from16 v8, v22

    move v9, v8

    move v15, v9

    move/from16 v16, v15

    move/from16 v23, v16

    :cond_13
    move/from16 v24, v22

    move/from16 v25, v24

    move/from16 v31, v25

    move/from16 v32, v31

    move/from16 v33, v32

    move/from16 v34, v33

    move/from16 v35, v34

    move/from16 v36, v35

    move/from16 v37, v36

    move/from16 v38, v37

    move/from16 v39, v38

    :goto_d
    and-long v40, v2, v10

    cmp-long v40, v40, v4

    if-eqz v40, :cond_16

    if-eqz v0, :cond_14

    iget-object v10, v0, Lhb/i0;->D:Landroidx/lifecycle/MutableLiveData;

    goto :goto_e

    :cond_14
    move-object/from16 v10, v21

    :goto_e
    const/4 v11, 0x1

    invoke-virtual {v1, v11, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_15

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    goto :goto_f

    :cond_15
    move-object/from16 v10, v21

    :goto_f
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v10

    goto :goto_10

    :cond_16
    const/4 v11, 0x1

    move/from16 v10, v18

    :goto_10
    const-wide/16 v26, 0x4c

    and-long v42, v2, v26

    cmp-long v28, v42, v4

    if-eqz v28, :cond_19

    if-eqz v0, :cond_17

    iget-object v11, v0, Lhb/i0;->B:Landroidx/lifecycle/MutableLiveData;

    goto :goto_11

    :cond_17
    move-object/from16 v11, v21

    :goto_11
    const/4 v4, 0x2

    invoke-virtual {v1, v4, v11}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v11, :cond_18

    invoke-virtual {v11}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object/from16 v21, v4

    check-cast v21, Ljava/lang/Float;

    :cond_18
    invoke-static/range {v21 .. v21}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    move/from16 v18, v4

    :cond_19
    move-object/from16 v21, v12

    move/from16 v4, v16

    move/from16 v11, v23

    move/from16 v12, v24

    move/from16 v24, v25

    move/from16 v25, v32

    move/from16 v5, v34

    move/from16 v44, v36

    move/from16 v45, v38

    move/from16 v46, v39

    move-object/from16 v16, v6

    move-object/from16 v32, v7

    move/from16 v23, v18

    move/from16 v6, v35

    move/from16 v7, v37

    move/from16 v18, v10

    move/from16 v10, v31

    move/from16 v31, v33

    goto :goto_12

    :cond_1a
    move-object/from16 v16, v6

    move/from16 v23, v18

    move-object/from16 v32, v21

    move/from16 v4, v22

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    move v9, v8

    move v10, v9

    move v11, v10

    move v12, v11

    move v15, v12

    move/from16 v24, v15

    move/from16 v25, v24

    move/from16 v31, v25

    move/from16 v44, v31

    move/from16 v45, v44

    move/from16 v46, v45

    :goto_12
    and-long/2addr v13, v2

    const-wide/16 v33, 0x0

    cmp-long v13, v13, v33

    if-eqz v13, :cond_1b

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Lhb/i0;->q0()Z

    move-result v13

    goto :goto_13

    :cond_1b
    move/from16 v13, v22

    :goto_13
    const-wide/32 v35, 0x18000

    and-long v35, v2, v35

    cmp-long v14, v35, v33

    if-eqz v14, :cond_1e

    if-eqz v21, :cond_1c

    invoke-virtual/range {v21 .. v21}, Lcb/i;->a()I

    move-result v14

    goto :goto_14

    :cond_1c
    move/from16 v14, v22

    :goto_14
    const-wide/32 v29, 0x8000

    and-long v29, v2, v29

    cmp-long v21, v29, v33

    if-eqz v21, :cond_1d

    add-int v21, v14, v5

    goto :goto_15

    :cond_1d
    move/from16 v21, v22

    goto :goto_15

    :cond_1e
    move/from16 v14, v22

    move/from16 v21, v14

    :goto_15
    and-long v29, v2, v19

    cmp-long v29, v29, v33

    if-eqz v29, :cond_24

    if-eqz v8, :cond_1f

    const/16 v28, 0x1

    goto :goto_16

    :cond_1f
    move/from16 v28, v13

    :goto_16
    if-eqz v9, :cond_20

    goto :goto_17

    :cond_20
    move/from16 v14, v21

    :goto_17
    if-eqz v29, :cond_22

    if-eqz v28, :cond_21

    const-wide/16 v8, 0x1000

    goto :goto_18

    :cond_21
    const-wide/16 v8, 0x800

    :goto_18
    or-long/2addr v2, v8

    :cond_22
    if-eqz v28, :cond_23

    move/from16 v17, v22

    :cond_23
    move/from16 v8, v17

    goto :goto_19

    :cond_24
    move/from16 v8, v22

    move v14, v8

    :goto_19
    and-long v19, v2, v19

    const-wide/16 v21, 0x0

    cmp-long v9, v19, v21

    const/16 v13, 0x43

    if-eqz v9, :cond_25

    iget-object v9, v1, Lbb/s;->e:Landroid/widget/ImageView;

    invoke-virtual {v9, v15}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v9, v1, Lbb/s;->e:Landroid/widget/ImageView;

    invoke-static {v5, v9}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v9, v1, Lbb/s;->e:Landroid/widget/ImageView;

    invoke-static {v9, v14}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v9, v1, Lbb/s;->e:Landroid/widget/ImageView;

    invoke-static {v9, v12}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v9, v1, Lbb/s;->e:Landroid/widget/ImageView;

    invoke-static {v5, v9}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v9, v1, Lbb/s;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    invoke-virtual {v9, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v1, Lbb/s;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    invoke-static {v6, v4}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->h:Lcom/honeyspace/ui/honeypots/folder/presentation/BlurBackground;

    invoke-static {v10, v4}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;

    invoke-virtual {v4, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v1, Lbb/s;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;

    invoke-static {v6, v4}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->i:Lcom/honeyspace/ui/honeypots/folder/presentation/ColorBackground;

    invoke-static {v10, v4}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {v4, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v4, v1, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v5, v4}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v4, v7}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v4, v1, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v4, v12}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v4, v1, Lbb/s;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v5, v4}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    move-object/from16 v7, v32

    invoke-static {v4, v7}, Landroidx/databinding/adapters/ViewBindingAdapter;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    iget-object v4, v1, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v5, v46

    int-to-float v5, v5

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v4, v1, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v6, v31

    int-to-float v6, v6

    invoke-static {v4, v6}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v4, v1, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v4, v1, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v5, v45

    int-to-float v5, v5

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    iget-object v4, v1, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v5, v44

    invoke-static {v5, v4}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v5, v25

    invoke-static {v4, v5}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v4, v1, Lbb/s;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v5, v24

    invoke-static {v5, v4}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v4, v1, Lbb/s;->n:Lbb/u;

    invoke-virtual {v4, v0}, Lbb/u;->c(Lhb/i0;)V

    iget-object v4, v1, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v4}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v4

    if-eqz v4, :cond_25

    iget-object v4, v1, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v4}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v4

    invoke-virtual {v4, v13, v0}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_25
    const-wide/16 v4, 0x4c

    and-long/2addr v4, v2

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    const/16 v4, 0xb

    if-eqz v0, :cond_26

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v4, :cond_26

    iget-object v0, v1, Lbb/s;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    move/from16 v5, v23

    invoke-virtual {v0, v5}, Landroid/view/View;->setAlpha(F)V

    :cond_26
    const-wide/16 v8, 0x4a

    and-long/2addr v8, v2

    cmp-long v0, v8, v6

    if-eqz v0, :cond_27

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v4, :cond_27

    iget-object v0, v1, Lbb/s;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    move/from16 v10, v18

    invoke-virtual {v0, v10}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, v1, Lbb/s;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenPopupFolderContainer;

    invoke-virtual {v0, v10}, Landroid/view/View;->setScaleY(F)V

    :cond_27
    const-wide/16 v4, 0x60

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_28

    iget-object v0, v1, Lbb/s;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    if-eqz v0, :cond_28

    iget-object v0, v1, Lbb/s;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    move-object/from16 v2, v16

    invoke-virtual {v0, v13, v2}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_28
    iget-object v0, v1, Lbb/s;->n:Lbb/u;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lbb/s;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, v1, Lbb/s;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_29
    iget-object v0, v1, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, v1, Lbb/s;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_2a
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
    iget-wide v0, p0, Lbb/t;->s:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    monitor-exit p0

    return v1

    :cond_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object p0, p0, Lbb/s;->n:Lbb/u;

    invoke-virtual {p0}, Landroidx/databinding/ViewDataBinding;->hasPendingBindings()Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final invalidateAll()V
    .locals 2

    monitor-enter p0

    const-wide/16 v0, 0x40

    :try_start_0
    iput-wide v0, p0, Lbb/t;->s:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lbb/s;->n:Lbb/u;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->invalidateAll()V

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

    if-eqz p1, :cond_4

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    return v0

    :cond_0
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lbb/t;->s:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lbb/t;->s:J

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
    iget-wide p1, p0, Lbb/t;->s:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lbb/t;->s:J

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
    check-cast p2, Lbb/u;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lbb/t;->s:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lbb/t;->s:J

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
.end method

.method public final setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V
    .locals 0

    invoke-super {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    iget-object p0, p0, Lbb/s;->n:Lbb/u;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lhb/i0;

    invoke-virtual {p0, p2}, Lbb/t;->d(Lhb/i0;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x19

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    iput-object p2, p0, Lbb/s;->r:Lcom/honeyspace/sdk/source/entity/FolderItem;

    goto :goto_0

    :cond_1
    const/16 v0, 0x16

    if-ne v0, p1, :cond_2

    check-cast p2, Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0, p2}, Lbb/t;->c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
