.class public final Lbb/r;
.super Lbb/q;
.source "SourceFile"


# static fields
.field public static final u:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

.field public static final v:Landroid/util/SparseIntArray;


# instance fields
.field public t:J


# direct methods
.method public static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;-><init>(I)V

    sput-object v0, Lbb/r;->u:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    const-string v1, "open_folder_title"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v3, v2, [I

    const/16 v4, 0x9

    const/4 v5, 0x0

    aput v4, v3, v5

    new-array v2, v2, [I

    const v4, 0x7f0d00f5

    aput v4, v2, v5

    invoke-virtual {v0, v5, v1, v3, v2}, Landroidx/databinding/ViewDataBinding$IncludedLayouts;->setIncludes(I[Ljava/lang/String;[I[I)V

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lbb/r;->v:Landroid/util/SparseIntArray;

    const v1, 0x7f0a03b5

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a03fe

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a0216

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01ce

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01cd

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 16

    move-object/from16 v13, p0

    move-object/from16 v14, p2

    sget-object v0, Lbb/r;->u:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    sget-object v1, Lbb/r;->v:Landroid/util/SparseIntArray;

    const/16 v2, 0xa

    move-object/from16 v3, p1

    invoke-static {v3, v14, v2, v0, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v1, v0, v1

    move-object v4, v1

    check-cast v4, Landroid/widget/ImageView;

    new-instance v5, Landroidx/databinding/ViewStubProxy;

    const/16 v1, 0x8

    aget-object v1, v0, v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-direct {v5, v1}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    new-instance v6, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x7

    aget-object v1, v0, v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-direct {v6, v1}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    const/4 v1, 0x0

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    new-instance v10, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x6

    aget-object v1, v0, v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-direct {v10, v1}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    const/16 v1, 0x9

    aget-object v1, v0, v1

    move-object v11, v1

    check-cast v11, Lbb/o;

    new-instance v12, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    check-cast v1, Landroid/view/ViewStub;

    invoke-direct {v12, v1}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    new-instance v15, Landroidx/databinding/ViewStubProxy;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    check-cast v0, Landroid/view/ViewStub;

    invoke-direct {v15, v0}, Landroidx/databinding/ViewStubProxy;-><init>(Landroid/view/ViewStub;)V

    move-object/from16 v0, p0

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

    move-object v11, v12

    move-object v12, v15

    invoke-direct/range {v0 .. v12}, Lbb/q;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroidx/databinding/ViewStubProxy;Landroidx/databinding/ViewStubProxy;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;Landroidx/databinding/ViewStubProxy;Lbb/o;Landroidx/databinding/ViewStubProxy;Landroidx/databinding/ViewStubProxy;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v13, Lbb/r;->t:J

    iget-object v0, v13, Lbb/q;->e:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v13, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0, v13}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v13, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0, v13}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v13, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v13, Lbb/q;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v13, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v13, Lbb/q;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0, v13}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v13, Lbb/q;->n:Lbb/o;

    invoke-virtual {v13, v0}, Landroidx/databinding/ViewDataBinding;->setContainedBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v13, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0, v13}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v13, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0, v13}, Landroidx/databinding/ViewStubProxy;->setContainingBinding(Landroidx/databinding/ViewDataBinding;)V

    invoke-virtual {v13, v14}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lbb/r;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V
    .locals 4

    iput-object p1, p0, Lbb/q;->r:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/r;->t:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/r;->t:J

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

.method public final d(Lcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 4

    iput-object p1, p0, Lbb/q;->s:Lcom/honeyspace/sdk/source/entity/FolderItem;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/r;->t:J

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/r;->t:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x19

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

.method public final e(Lhb/i0;)V
    .locals 4

    iput-object p1, p0, Lbb/q;->q:Lhb/i0;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lbb/r;->t:J

    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    iput-wide v0, p0, Lbb/r;->t:J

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
    .locals 43

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lbb/r;->t:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lbb/r;->t:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lbb/q;->q:Lhb/i0;

    iget-object v6, v1, Lbb/q;->s:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object v7, v1, Lbb/q;->r:Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    const-wide/16 v8, 0x4e

    and-long/2addr v8, v2

    cmp-long v8, v8, v4

    const-wide/16 v13, 0x200

    const-wide/16 v16, 0x48

    const/16 v18, 0x0

    const/16 v19, 0x0

    if-eqz v8, :cond_18

    and-long v20, v2, v16

    cmp-long v8, v20, v4

    if-eqz v8, :cond_11

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lhb/i0;->o0()Z

    move-result v21

    if-eqz v21, :cond_1

    iget-object v9, v0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v9}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v9, :cond_0

    invoke-virtual {v9}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v9

    if-nez v9, :cond_0

    const/4 v9, 0x1

    goto :goto_0

    :cond_0
    move/from16 v9, v19

    :goto_0
    if-eqz v9, :cond_1

    const/4 v9, 0x1

    goto :goto_1

    :cond_1
    move/from16 v9, v19

    :goto_1
    invoke-virtual {v0}, Lhb/i0;->B()Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v0}, Lhb/i0;->m0()Z

    move-result v23

    if-eqz v23, :cond_3

    iget-object v15, v0, Lhb/i0;->e0:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v15}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;

    if-eqz v15, :cond_2

    invoke-virtual {v15}, Lcom/honeyspace/sdk/source/entity/MultiSelectMode;->getVisibility()Z

    move-result v15

    if-nez v15, :cond_2

    const/4 v15, 0x1

    goto :goto_2

    :cond_2
    move/from16 v15, v19

    :goto_2
    if-eqz v15, :cond_3

    const/4 v15, 0x1

    goto :goto_3

    :cond_3
    move/from16 v15, v19

    :goto_3
    invoke-virtual {v0}, Lhb/i0;->o0()Z

    move-result v24

    iget-object v11, v0, Lhb/i0;->H:Lcb/h;

    goto :goto_4

    :cond_4
    move-object/from16 v10, v18

    move-object v11, v10

    move/from16 v9, v19

    move v15, v9

    move/from16 v24, v15

    :goto_4
    if-eqz v8, :cond_6

    if-eqz v9, :cond_5

    const-wide/16 v27, 0x1000

    goto :goto_5

    :cond_5
    const-wide/16 v27, 0x800

    :goto_5
    or-long v2, v2, v27

    :cond_6
    and-long v27, v2, v16

    cmp-long v8, v27, v4

    if-eqz v8, :cond_8

    if-eqz v15, :cond_7

    const-wide/16 v27, 0x100

    goto :goto_6

    :cond_7
    const-wide/16 v27, 0x80

    :goto_6
    or-long v2, v2, v27

    :cond_8
    and-long v27, v2, v16

    cmp-long v8, v27, v4

    if-eqz v8, :cond_a

    if-eqz v24, :cond_9

    const-wide/16 v27, 0x400

    or-long v2, v2, v27

    goto :goto_7

    :cond_9
    or-long/2addr v2, v13

    :cond_a
    :goto_7
    const/16 v8, 0x8

    if-eqz v9, :cond_b

    move/from16 v9, v19

    goto :goto_8

    :cond_b
    move v9, v8

    :goto_8
    if-eqz v15, :cond_c

    move/from16 v8, v19

    :cond_c
    if-eqz v11, :cond_d

    invoke-virtual {v11}, Lcb/h;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v12

    iget-object v11, v11, Lcb/h;->t:Lcb/i;

    goto :goto_9

    :cond_d
    move-object/from16 v11, v18

    move-object v12, v11

    :goto_9
    if-eqz v12, :cond_e

    invoke-virtual {v12}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v12

    goto :goto_a

    :cond_e
    move-object/from16 v12, v18

    :goto_a
    if-eqz v11, :cond_f

    invoke-virtual {v11}, Lcb/i;->l()I

    move-result v15

    invoke-virtual {v11}, Lcb/i;->k()I

    move-result v27

    invoke-virtual {v11}, Lcb/i;->h()I

    move-result v28

    invoke-virtual {v11}, Lcb/i;->j()I

    move-result v29

    invoke-virtual {v11}, Lcb/i;->m()I

    move-result v30

    invoke-virtual {v11}, Lcb/i;->f()I

    move-result v31

    invoke-virtual {v11}, Lcb/i;->b()I

    move-result v32

    invoke-virtual {v11}, Lcb/i;->i()I

    move-result v33

    invoke-virtual {v11}, Lcb/i;->g()I

    move-result v34

    goto :goto_b

    :cond_f
    move/from16 v15, v19

    move/from16 v27, v15

    move/from16 v28, v27

    move/from16 v29, v28

    move/from16 v30, v29

    move/from16 v31, v30

    move/from16 v32, v31

    move/from16 v33, v32

    move/from16 v34, v33

    :goto_b
    if-eqz v12, :cond_10

    iget v13, v12, Landroid/graphics/Insets;->left:I

    iget v12, v12, Landroid/graphics/Insets;->right:I

    goto :goto_c

    :cond_10
    move/from16 v12, v19

    move v13, v12

    goto :goto_c

    :cond_11
    move-object/from16 v10, v18

    move-object v11, v10

    move/from16 v8, v19

    move v9, v8

    move v12, v9

    move v13, v12

    move v15, v13

    move/from16 v24, v15

    move/from16 v27, v24

    move/from16 v28, v27

    move/from16 v29, v28

    move/from16 v30, v29

    move/from16 v31, v30

    move/from16 v32, v31

    move/from16 v33, v32

    move/from16 v34, v33

    :goto_c
    const-wide/16 v25, 0x4a

    and-long v37, v2, v25

    cmp-long v14, v37, v4

    if-eqz v14, :cond_14

    if-eqz v0, :cond_12

    iget-object v14, v0, Lhb/i0;->D:Landroidx/lifecycle/MutableLiveData;

    goto :goto_d

    :cond_12
    move-object/from16 v14, v18

    :goto_d
    const/4 v4, 0x1

    invoke-virtual {v1, v4, v14}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v14, :cond_13

    invoke-virtual {v14}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Float;

    goto :goto_e

    :cond_13
    move-object/from16 v4, v18

    :goto_e
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_f

    :cond_14
    const/4 v4, 0x0

    :goto_f
    const-wide/16 v21, 0x4c

    and-long v39, v2, v21

    const-wide/16 v37, 0x0

    cmp-long v5, v39, v37

    if-eqz v5, :cond_17

    if-eqz v0, :cond_15

    iget-object v5, v0, Lhb/i0;->B:Landroidx/lifecycle/MutableLiveData;

    goto :goto_10

    :cond_15
    move-object/from16 v5, v18

    :goto_10
    const/4 v14, 0x2

    invoke-virtual {v1, v14, v5}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v5, :cond_16

    invoke-virtual {v5}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v18, v5

    check-cast v18, Ljava/lang/Float;

    :cond_16
    invoke-static/range {v18 .. v18}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v5

    move/from16 v20, v5

    goto :goto_11

    :cond_17
    const/16 v20, 0x0

    :goto_11
    move/from16 v23, v4

    move-object/from16 v18, v11

    move/from16 v4, v30

    move/from16 v5, v31

    move/from16 v11, v33

    move/from16 v14, v34

    move/from16 v30, v28

    move-object/from16 v28, v7

    move/from16 v7, v32

    move/from16 v41, v20

    move-object/from16 v20, v6

    move/from16 v6, v29

    move/from16 v29, v27

    move/from16 v27, v41

    goto :goto_12

    :cond_18
    move-object/from16 v20, v6

    move-object/from16 v28, v7

    move-object/from16 v10, v18

    move/from16 v4, v19

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    move v9, v8

    move v11, v9

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v14

    move/from16 v24, v15

    move/from16 v29, v24

    move/from16 v30, v29

    const/16 v23, 0x0

    const/16 v27, 0x0

    :goto_12
    const-wide/16 v31, 0x50

    and-long v31, v2, v31

    const-wide/16 v33, 0x0

    cmp-long v31, v31, v33

    const-wide/16 v37, 0x60

    and-long v37, v2, v37

    cmp-long v32, v37, v33

    const-wide/16 v37, 0x600

    and-long v37, v2, v37

    cmp-long v37, v37, v33

    if-eqz v37, :cond_1b

    if-eqz v18, :cond_19

    invoke-virtual/range {v18 .. v18}, Lcb/i;->a()I

    move-result v18

    goto :goto_13

    :cond_19
    move/from16 v18, v19

    :goto_13
    const-wide/16 v35, 0x200

    and-long v35, v2, v35

    cmp-long v35, v35, v33

    if-eqz v35, :cond_1a

    add-int v35, v18, v4

    goto :goto_14

    :cond_1a
    move/from16 v35, v19

    goto :goto_14

    :cond_1b
    move/from16 v18, v19

    move/from16 v35, v18

    :goto_14
    and-long v16, v2, v16

    cmp-long v16, v16, v33

    if-eqz v16, :cond_1d

    if-eqz v24, :cond_1c

    move-wide/from16 v41, v2

    move/from16 v2, v18

    move-wide/from16 v17, v41

    goto :goto_15

    :cond_1c
    move-wide/from16 v17, v2

    move/from16 v2, v35

    goto :goto_15

    :cond_1d
    move-wide/from16 v17, v2

    move/from16 v2, v19

    :goto_15
    if-eqz v16, :cond_21

    iget-object v3, v1, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-virtual {v3, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v3, v1, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-static {v4, v3}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v3, v1, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-static {v3, v2}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v2, v1, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-static {v2, v15}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v2, v1, Lbb/q;->e:Landroid/widget/ImageView;

    invoke-static {v4, v2}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v2, v1, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v2

    if-eqz v2, :cond_1e

    iget-object v2, v1, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    const/16 v3, 0x43

    invoke-virtual {v2, v3, v0}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    goto :goto_16

    :cond_1e
    const/16 v3, 0x43

    :goto_16
    iget-object v2, v1, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v2

    if-eqz v2, :cond_1f

    iget-object v2, v1, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    invoke-virtual {v2, v3, v0}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_1f
    iget-object v2, v1, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-virtual {v2, v9}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, v1, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v4, v2}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v2, v1, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v2, v7}, Lzl/b;->S(Landroid/view/View;I)V

    iget-object v2, v1, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v2, v15}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v2, v1, Lbb/q;->j:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderColorButton;

    invoke-static {v4, v2}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v2, v1, Lbb/q;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    int-to-float v3, v13

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v2, v1, Lbb/q;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    int-to-float v3, v12

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-static {v2, v10}, Landroidx/databinding/adapters/ViewBindingAdapter;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    int-to-float v3, v14

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    int-to-float v4, v6

    invoke-static {v2, v4}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    int-to-float v3, v11

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    invoke-static {v5, v2}, Lzl/b;->R(ILandroid/view/View;)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v3, v30

    invoke-static {v2, v3}, Lzl/b;->T(Landroid/view/View;I)V

    iget-object v2, v1, Lbb/q;->l:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderFRView;

    move/from16 v3, v29

    invoke-static {v3, v2}, Lzl/b;->V(ILandroid/view/View;)V

    iget-object v2, v1, Lbb/q;->n:Lbb/o;

    invoke-virtual {v2, v0}, Lbb/o;->c(Lhb/i0;)V

    iget-object v2, v1, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v2

    if-eqz v2, :cond_20

    iget-object v2, v1, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    const/16 v3, 0x43

    invoke-virtual {v2, v3, v0}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    goto :goto_17

    :cond_20
    const/16 v3, 0x43

    :goto_17
    iget-object v2, v1, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v2

    if-eqz v2, :cond_21

    iget-object v2, v1, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v2}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v2

    invoke-virtual {v2, v3, v0}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_21
    if-eqz v32, :cond_24

    iget-object v0, v1, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    const/16 v2, 0x16

    if-eqz v0, :cond_22

    iget-object v0, v1, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    move-object/from16 v3, v28

    invoke-virtual {v0, v2, v3}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    goto :goto_18

    :cond_22
    move-object/from16 v3, v28

    :goto_18
    iget-object v0, v1, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, v1, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_23
    iget-object v0, v1, Lbb/q;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, v1, Lbb/q;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const/16 v2, 0x43

    invoke-virtual {v0, v2, v3}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_24
    const-wide/16 v2, 0x4c

    and-long v2, v17, v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    const/16 v2, 0xb

    if-eqz v0, :cond_25

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v2, :cond_25

    iget-object v0, v1, Lbb/q;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    move/from16 v3, v27

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_25
    const-wide/16 v6, 0x4a

    and-long v6, v17, v6

    cmp-long v0, v6, v4

    if-eqz v0, :cond_26

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v2, :cond_26

    iget-object v0, v1, Lbb/q;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    move/from16 v4, v23

    invoke-virtual {v0, v4}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, v1, Lbb/q;->k:Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFullFolderContainer;

    invoke-virtual {v0, v4}, Landroid/view/View;->setScaleY(F)V

    :cond_26
    if-eqz v31, :cond_27

    iget-object v0, v1, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->isInflated()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, v1, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    const/16 v2, 0x19

    move-object/from16 v3, v20

    invoke-virtual {v0, v2, v3}, Landroidx/databinding/ViewDataBinding;->setVariable(ILjava/lang/Object;)Z

    :cond_27
    iget-object v0, v1, Lbb/q;->n:Lbb/o;

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    iget-object v0, v1, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_28

    iget-object v0, v1, Lbb/q;->h:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_28
    iget-object v0, v1, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_29

    iget-object v0, v1, Lbb/q;->i:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_29
    iget-object v0, v1, Lbb/q;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_2a

    iget-object v0, v1, Lbb/q;->m:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_2a
    iget-object v0, v1, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v0, v1, Lbb/q;->o:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_2b
    iget-object v0, v1, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    if-eqz v0, :cond_2c

    iget-object v0, v1, Lbb/q;->p:Landroidx/databinding/ViewStubProxy;

    invoke-virtual {v0}, Landroidx/databinding/ViewStubProxy;->getBinding()Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->executeBindingsOn(Landroidx/databinding/ViewDataBinding;)V

    :cond_2c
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
    iget-wide v0, p0, Lbb/r;->t:J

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

    iget-object p0, p0, Lbb/q;->n:Lbb/o;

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
    iput-wide v0, p0, Lbb/r;->t:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lbb/q;->n:Lbb/o;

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
    iget-wide p1, p0, Lbb/r;->t:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lbb/r;->t:J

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
    iget-wide p1, p0, Lbb/r;->t:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lbb/r;->t:J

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
    check-cast p2, Lbb/o;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lbb/r;->t:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lbb/r;->t:J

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

    iget-object p0, p0, Lbb/q;->n:Lbb/o;

    invoke-virtual {p0, p1}, Landroidx/databinding/ViewDataBinding;->setLifecycleOwner(Landroidx/lifecycle/LifecycleOwner;)V

    return-void
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lhb/i0;

    invoke-virtual {p0, p2}, Lbb/r;->e(Lhb/i0;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x19

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {p0, p2}, Lbb/r;->d(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x16

    if-ne v0, p1, :cond_2

    check-cast p2, Lcom/honeyspace/ui/common/FastRecyclerViewModel;

    invoke-virtual {p0, p2}, Lbb/r;->c(Lcom/honeyspace/ui/common/FastRecyclerViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
