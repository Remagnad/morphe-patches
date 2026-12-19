.class public final Lsc/b;
.super Lsc/a;
.source "SourceFile"


# static fields
.field public static final v:Landroid/util/SparseIntArray;


# instance fields
.field public u:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lsc/b;->v:Landroid/util/SparseIntArray;

    const v1, 0x7f0a01fa

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 11

    sget-object v0, Lsc/b;->v:Landroid/util/SparseIntArray;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Landroid/widget/LinearLayout;

    const/4 v1, 0x6

    aget-object v1, v0, v1

    check-cast v1, Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Landroid/widget/LinearLayout;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v10, v1

    check-cast v10, Landroidx/constraintlayout/widget/Guideline;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v10}, Lsc/a;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroidx/constraintlayout/widget/Guideline;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lsc/b;->u:J

    iget-object p1, p0, Lsc/a;->e:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lsc/a;->i:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lsc/a;->j:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lsc/a;->k:Landroidx/constraintlayout/widget/Guideline;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lsc/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->s:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0xe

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

.method public final d(Ljava/lang/Integer;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->l:Ljava/lang/Integer;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x100

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x18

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

.method public final e(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->q:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x23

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
    .locals 61

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lsc/b;->u:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lsc/a;->o:Ljava/lang/Float;

    iget-object v6, v1, Lsc/a;->t:Ljava/lang/Float;

    iget-object v7, v1, Lsc/a;->s:Ljava/lang/Boolean;

    iget-object v8, v1, Lsc/a;->r:Ljava/lang/Boolean;

    iget-object v9, v1, Lsc/a;->n:Ljava/lang/Boolean;

    iget-object v10, v1, Lsc/a;->q:Ljava/lang/Boolean;

    iget-object v11, v1, Lsc/a;->p:Ljava/lang/Integer;

    iget-object v12, v1, Lsc/a;->m:Ljava/lang/Boolean;

    iget-object v13, v1, Lsc/a;->l:Ljava/lang/Integer;

    const-wide/16 v14, 0x201

    and-long v16, v2, v14

    cmp-long v16, v16, v4

    const/16 v17, 0x0

    if-eqz v16, :cond_0

    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v0

    goto :goto_0

    :cond_0
    move/from16 v0, v17

    :goto_0
    const-wide/16 v18, 0x202

    and-long v20, v2, v18

    cmp-long v16, v20, v4

    if-eqz v16, :cond_1

    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v6

    goto :goto_1

    :cond_1
    move/from16 v6, v17

    :goto_1
    const-wide/16 v20, 0x204

    and-long v22, v2, v20

    cmp-long v16, v22, v4

    const/4 v14, 0x1

    if-eqz v16, :cond_4

    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v7

    if-eqz v16, :cond_3

    if-eqz v7, :cond_2

    const-wide/32 v24, 0x8000

    goto :goto_2

    :cond_2
    const-wide/16 v24, 0x4000

    :goto_2
    or-long v2, v2, v24

    :cond_3
    xor-int/2addr v7, v14

    goto :goto_3

    :cond_4
    const/4 v7, 0x0

    :goto_3
    const-wide/16 v24, 0x228

    and-long v26, v2, v24

    cmp-long v16, v26, v4

    const-wide/32 v26, 0x4000000

    if-eqz v16, :cond_6

    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v8

    if-eqz v16, :cond_7

    if-eqz v8, :cond_5

    const-wide/32 v28, 0x8000000

    or-long v2, v2, v28

    goto :goto_4

    :cond_5
    or-long v2, v2, v26

    goto :goto_4

    :cond_6
    const/4 v8, 0x0

    :cond_7
    :goto_4
    const-wide/16 v28, 0x390

    and-long v30, v2, v28

    cmp-long v16, v30, v4

    const-wide/32 v30, 0x20000000

    if-eqz v16, :cond_9

    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v9

    if-eqz v16, :cond_a

    if-eqz v9, :cond_8

    or-long v2, v2, v30

    goto :goto_5

    :cond_8
    const-wide/32 v32, 0x10000000

    or-long v2, v2, v32

    goto :goto_5

    :cond_9
    const/4 v9, 0x0

    :cond_a
    :goto_5
    const-wide/16 v32, 0x220

    and-long v34, v2, v32

    cmp-long v16, v34, v4

    const-wide/32 v34, 0x2000000

    const-wide/32 v36, 0x200000

    const-wide/16 v38, 0x2000

    const-wide/32 v40, 0x1000000

    const-wide/32 v42, 0x100000

    const-wide/16 v44, 0x1000

    const-wide/16 v46, 0x800

    const-wide/16 v48, 0x400

    if-eqz v16, :cond_12

    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v16

    and-long v50, v2, v26

    cmp-long v50, v50, v4

    if-eqz v50, :cond_c

    if-eqz v16, :cond_b

    or-long v2, v2, v46

    goto :goto_6

    :cond_b
    or-long v2, v2, v48

    :cond_c
    :goto_6
    and-long v50, v2, v32

    cmp-long v50, v50, v4

    if-eqz v50, :cond_e

    if-eqz v16, :cond_d

    or-long v2, v2, v38

    or-long v2, v2, v36

    or-long v2, v2, v34

    goto :goto_7

    :cond_d
    or-long v2, v2, v44

    or-long v2, v2, v42

    or-long v2, v2, v40

    :cond_e
    :goto_7
    if-eqz v16, :cond_f

    iget-object v15, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v15}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    const v14, 0x7f0701e8

    invoke-virtual {v15, v14}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v14

    goto :goto_8

    :cond_f
    iget-object v14, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v14}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    const v15, 0x7f0701e7

    invoke-virtual {v14, v15}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v14

    :goto_8
    if-eqz v16, :cond_10

    iget-object v15, v1, Lsc/a;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v15}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    const v4, 0x7f0701f2

    invoke-virtual {v15, v4}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    goto :goto_9

    :cond_10
    iget-object v4, v1, Lsc/a;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0701f1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v4

    :goto_9
    iget-object v5, v1, Lsc/a;->j:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    if-eqz v16, :cond_11

    const v15, 0x7f0701f9

    goto :goto_a

    :cond_11
    const v15, 0x7f0701f8

    :goto_a
    invoke-virtual {v5, v15}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v5

    goto :goto_b

    :cond_12
    move/from16 v4, v17

    move v5, v4

    move v14, v5

    :goto_b
    const-wide/16 v15, 0x240

    and-long v54, v2, v15

    const-wide/16 v52, 0x0

    cmp-long v54, v54, v52

    if-eqz v54, :cond_13

    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v11

    goto :goto_c

    :cond_13
    const/4 v11, 0x0

    :goto_c
    const-wide/16 v54, 0x300

    and-long v56, v2, v54

    cmp-long v56, v56, v52

    const/16 v57, 0x0

    if-eqz v56, :cond_16

    invoke-virtual/range {p0 .. p0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v56

    invoke-virtual/range {v56 .. v56}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v56

    invoke-virtual/range {v56 .. v56}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    move/from16 v16, v0

    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v0

    if-eqz v15, :cond_14

    move/from16 v58, v5

    move/from16 v56, v6

    const/4 v6, 0x1

    new-array v5, v6, [Ljava/lang/Object;

    const/16 v50, 0x0

    aput-object v13, v5, v50

    const v6, 0x7f1300f1

    invoke-virtual {v15, v6, v5}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_d

    :cond_14
    move/from16 v58, v5

    move/from16 v56, v6

    const/16 v50, 0x0

    move-object/from16 v5, v57

    :goto_d
    if-eqz v15, :cond_15

    move-object/from16 v59, v5

    const/4 v6, 0x1

    new-array v5, v6, [Ljava/lang/Object;

    aput-object v13, v5, v50

    move/from16 v60, v4

    const v4, 0x7f110003

    invoke-virtual {v15, v4, v0, v5}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v57

    new-array v4, v6, [Ljava/lang/Object;

    aput-object v13, v4, v50

    const v5, 0x7f110004

    invoke-virtual {v15, v5, v0, v4}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_e

    :cond_15
    move/from16 v60, v4

    move-object/from16 v59, v5

    move-object/from16 v0, v57

    :goto_e
    move-object v5, v0

    move-object/from16 v4, v57

    move-object/from16 v0, v59

    goto :goto_f

    :cond_16
    move/from16 v16, v0

    move/from16 v60, v4

    move/from16 v58, v5

    move/from16 v56, v6

    const/16 v50, 0x0

    move-object/from16 v0, v57

    move-object v4, v0

    move-object v5, v4

    :goto_f
    and-long v26, v2, v26

    const-wide/16 v52, 0x0

    cmp-long v6, v26, v52

    if-eqz v6, :cond_1c

    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v10

    if-eqz v6, :cond_18

    if-eqz v10, :cond_17

    or-long v2, v2, v46

    goto :goto_10

    :cond_17
    or-long v2, v2, v48

    :cond_18
    :goto_10
    and-long v26, v2, v32

    cmp-long v6, v26, v52

    if-eqz v6, :cond_1a

    if-eqz v10, :cond_19

    or-long v2, v2, v38

    or-long v2, v2, v36

    or-long v2, v2, v34

    goto :goto_11

    :cond_19
    or-long v2, v2, v44

    or-long v2, v2, v42

    or-long v2, v2, v40

    :cond_1a
    :goto_11
    iget-object v6, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    if-eqz v10, :cond_1b

    const v10, 0x7f0701ec

    goto :goto_12

    :cond_1b
    const v10, 0x7f0701eb

    :goto_12
    invoke-virtual {v6, v10}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    goto :goto_13

    :cond_1c
    move/from16 v6, v17

    :goto_13
    and-long v26, v2, v30

    const-wide/16 v30, 0x0

    cmp-long v10, v26, v30

    if-eqz v10, :cond_1d

    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v10

    if-lez v10, :cond_1d

    const/4 v10, 0x1

    goto :goto_14

    :cond_1d
    move/from16 v10, v50

    :goto_14
    and-long v26, v2, v24

    cmp-long v13, v26, v30

    if-eqz v13, :cond_1f

    if-eqz v8, :cond_1e

    iget-object v6, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v8, 0x7f0701ed

    invoke-virtual {v6, v8}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v6

    :cond_1e
    move/from16 v17, v6

    :cond_1f
    move/from16 v6, v17

    and-long v26, v2, v28

    const-wide/16 v30, 0x0

    cmp-long v8, v26, v30

    const-wide/32 v26, 0x80000

    if-eqz v8, :cond_22

    if-eqz v9, :cond_20

    goto :goto_15

    :cond_20
    move/from16 v10, v50

    :goto_15
    if-eqz v8, :cond_23

    if-eqz v10, :cond_21

    const-wide/32 v8, 0x20000

    or-long/2addr v2, v8

    move-wide/from16 v8, v26

    goto :goto_16

    :cond_21
    const-wide/32 v8, 0x10000

    or-long/2addr v2, v8

    const-wide/32 v8, 0x40000

    :goto_16
    or-long/2addr v2, v8

    goto :goto_17

    :cond_22
    move/from16 v10, v50

    :cond_23
    :goto_17
    const-wide/32 v8, 0xa0000

    and-long/2addr v8, v2

    const-wide/16 v30, 0x0

    cmp-long v8, v8, v30

    if-eqz v8, :cond_25

    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v8

    and-long v12, v2, v26

    cmp-long v9, v12, v30

    if-eqz v9, :cond_24

    xor-int/lit8 v9, v8, 0x1

    goto :goto_18

    :cond_24
    move/from16 v9, v50

    goto :goto_18

    :cond_25
    move/from16 v8, v50

    move v9, v8

    :goto_18
    and-long v12, v2, v28

    cmp-long v12, v12, v30

    if-eqz v12, :cond_2d

    if-eqz v10, :cond_26

    goto :goto_19

    :cond_26
    move/from16 v8, v50

    :goto_19
    if-eqz v10, :cond_27

    goto :goto_1a

    :cond_27
    move/from16 v9, v50

    :goto_1a
    if-eqz v12, :cond_29

    if-eqz v8, :cond_28

    const-wide/32 v12, 0x800000

    goto :goto_1b

    :cond_28
    const-wide/32 v12, 0x400000

    :goto_1b
    or-long/2addr v2, v12

    :cond_29
    and-long v12, v2, v28

    const-wide/16 v26, 0x0

    cmp-long v10, v12, v26

    if-eqz v10, :cond_2b

    if-eqz v9, :cond_2a

    const-wide v12, 0x80000000L

    goto :goto_1c

    :cond_2a
    const-wide/32 v12, 0x40000000

    :goto_1c
    or-long/2addr v2, v12

    :cond_2b
    const/16 v10, 0x8

    if-eqz v8, :cond_2c

    move/from16 v8, v50

    goto :goto_1d

    :cond_2c
    move v8, v10

    :goto_1d
    if-eqz v9, :cond_2e

    move/from16 v10, v50

    goto :goto_1e

    :cond_2d
    move/from16 v8, v50

    move v10, v8

    :cond_2e
    :goto_1e
    and-long v12, v2, v54

    const-wide/16 v26, 0x0

    cmp-long v9, v12, v26

    if-eqz v9, :cond_30

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v9

    const/4 v12, 0x4

    if-lt v9, v12, :cond_2f

    iget-object v9, v1, Lsc/a;->e:Landroid/widget/TextView;

    invoke-virtual {v9, v5}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v9, v1, Lsc/a;->j:Landroid/widget/TextView;

    invoke-virtual {v9, v5}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_2f
    iget-object v5, v1, Lsc/a;->e:Landroid/widget/TextView;

    invoke-static {v5, v4}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v4, v1, Lsc/a;->j:Landroid/widget/TextView;

    invoke-static {v4, v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_30
    const-wide/16 v4, 0x240

    and-long/2addr v4, v2

    const-wide/16 v12, 0x0

    cmp-long v0, v4, v12

    if-eqz v0, :cond_31

    iget-object v0, v1, Lsc/a;->e:Landroid/widget/TextView;

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    :cond_31
    and-long v4, v2, v20

    cmp-long v0, v4, v12

    if-eqz v0, :cond_32

    iget-object v0, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/view/View;->setClickable(Z)V

    iget-object v0, v1, Lsc/a;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/view/View;->setClickable(Z)V

    :cond_32
    and-long v4, v2, v28

    cmp-long v0, v4, v12

    if-eqz v0, :cond_33

    iget-object v0, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lsc/a;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    :cond_33
    and-long v4, v2, v32

    cmp-long v0, v4, v12

    if-eqz v0, :cond_36

    iget-object v0, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    const-string v4, "view"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    float-to-int v5, v14

    iput v5, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Lsc/a;->i:Landroid/widget/LinearLayout;

    const-string v4, "view"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_34

    move v14, v5

    goto :goto_1f

    :cond_34
    move/from16 v14, v50

    :goto_1f
    if-eqz v14, :cond_35

    move/from16 v4, v60

    float-to-int v4, v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v7

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v0, v4, v5, v7, v8}, Landroid/view/View;->setPadding(IIII)V

    goto :goto_20

    :cond_35
    move/from16 v4, v60

    invoke-virtual {v0}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    invoke-virtual {v0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    float-to-int v4, v4

    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    invoke-virtual {v0, v5, v7, v4, v8}, Landroid/view/View;->setPadding(IIII)V

    :goto_20
    iget-object v0, v1, Lsc/a;->j:Landroid/widget/TextView;

    const-string v4, "view"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    move/from16 v5, v58

    float-to-int v5, v5

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_36
    and-long v4, v2, v24

    const-wide/16 v7, 0x0

    cmp-long v0, v4, v7

    if-eqz v0, :cond_37

    iget-object v0, v1, Lsc/a;->h:Landroid/widget/LinearLayout;

    invoke-static {v0, v6}, Lgi/k;->T(Landroid/view/View;F)V

    :cond_37
    and-long v4, v2, v18

    cmp-long v0, v4, v7

    if-eqz v0, :cond_38

    iget-object v0, v1, Lsc/a;->j:Landroid/widget/TextView;

    move/from16 v6, v56

    invoke-static {v0, v6}, Lgi/k;->T(Landroid/view/View;F)V

    :cond_38
    const-wide/16 v4, 0x201

    and-long/2addr v2, v4

    cmp-long v0, v2, v7

    if-eqz v0, :cond_39

    iget-object v0, v1, Lsc/a;->k:Landroidx/constraintlayout/widget/Guideline;

    move/from16 v1, v16

    invoke-static {v0, v1}, Lgi/k;->S(Landroidx/constraintlayout/widget/Guideline;F)V

    :cond_39
    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final f(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->r:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x25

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

.method public final g(Ljava/lang/Integer;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->p:Ljava/lang/Integer;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x40

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x2a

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

.method public final h(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->n:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x36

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
    iget-wide v0, p0, Lsc/b;->u:J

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

.method public final i(Ljava/lang/Boolean;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->m:Ljava/lang/Boolean;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x80

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x37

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

.method public final invalidateAll()V
    .locals 2

    monitor-enter p0

    const-wide/16 v0, 0x200

    :try_start_0
    iput-wide v0, p0, Lsc/b;->u:J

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

.method public final j(Ljava/lang/Float;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->t:Ljava/lang/Float;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x3d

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

.method public final k(Ljava/lang/Float;)V
    .locals 4

    iput-object p1, p0, Lsc/a;->o:Ljava/lang/Float;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lsc/b;->u:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lsc/b;->u:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x47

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

.method public final onFieldChange(ILjava/lang/Object;I)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x47

    if-ne v0, p1, :cond_0

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p2}, Lsc/b;->k(Ljava/lang/Float;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x3d

    if-ne v0, p1, :cond_1

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p0, p2}, Lsc/b;->j(Ljava/lang/Float;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0xe

    if-ne v0, p1, :cond_2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lsc/b;->c(Ljava/lang/Boolean;)V

    goto :goto_0

    :cond_2
    const/16 v0, 0x25

    if-ne v0, p1, :cond_3

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lsc/b;->f(Ljava/lang/Boolean;)V

    goto :goto_0

    :cond_3
    const/16 v0, 0x36

    if-ne v0, p1, :cond_4

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lsc/b;->h(Ljava/lang/Boolean;)V

    goto :goto_0

    :cond_4
    const/16 v0, 0x23

    if-ne v0, p1, :cond_5

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lsc/b;->e(Ljava/lang/Boolean;)V

    goto :goto_0

    :cond_5
    const/16 v0, 0x2a

    if-ne v0, p1, :cond_6

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p2}, Lsc/b;->g(Ljava/lang/Integer;)V

    goto :goto_0

    :cond_6
    const/16 v0, 0x37

    if-ne v0, p1, :cond_7

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p0, p2}, Lsc/b;->i(Ljava/lang/Boolean;)V

    goto :goto_0

    :cond_7
    const/16 v0, 0x18

    if-ne v0, p1, :cond_8

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p2}, Lsc/b;->d(Ljava/lang/Integer;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_8
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
