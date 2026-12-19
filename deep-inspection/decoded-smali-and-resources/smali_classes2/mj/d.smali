.class public final Lmj/d;
.super Lmj/c;
.source "SourceFile"

# interfaces
.implements Lnj/a;


# static fields
.field public static final p:Landroid/util/SparseIntArray;


# instance fields
.field public final n:Lf/o;

.field public o:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lmj/d;->p:Landroid/util/SparseIntArray;

    const v1, 0x7f0a0473

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 13

    sget-object v0, Lmj/d;->p:Landroid/util/SparseIntArray;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v3, v0, v1

    move-object v7, v3

    check-cast v7, Landroid/widget/FrameLayout;

    const/4 v3, 0x6

    aget-object v3, v0, v3

    check-cast v3, Landroid/widget/ImageView;

    const/4 v3, 0x5

    aget-object v3, v0, v3

    move-object v8, v3

    check-cast v8, Landroidx/appcompat/widget/SearchView;

    const/4 v3, 0x3

    aget-object v3, v0, v3

    move-object v9, v3

    check-cast v9, Landroid/widget/TextView;

    const/4 v3, 0x4

    aget-object v3, v0, v3

    move-object v10, v3

    check-cast v10, Landroidx/appcompat/widget/AppCompatSpinner;

    const/4 v3, 0x2

    aget-object v3, v0, v3

    move-object v11, v3

    check-cast v11, Landroid/widget/LinearLayout;

    const/4 v3, 0x0

    aget-object v0, v0, v3

    move-object v12, v0

    check-cast v12, Landroid/widget/RelativeLayout;

    move-object v4, p0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v4 .. v12}, Lmj/c;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroidx/appcompat/widget/SearchView;Landroid/widget/TextView;Landroidx/appcompat/widget/AppCompatSpinner;Landroid/widget/LinearLayout;Landroid/widget/RelativeLayout;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lmj/d;->o:J

    iget-object p1, p0, Lmj/c;->e:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lmj/c;->h:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lmj/c;->i:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lmj/c;->j:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lmj/c;->k:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lmj/c;->l:Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lf/o;

    invoke-direct {p1, v1, p0}, Lf/o;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lmj/d;->n:Lf/o;

    invoke-virtual {p0}, Lmj/d;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;)V
    .locals 4

    iput-object p1, p0, Lmj/c;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lmj/d;->o:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lmj/d;->o:J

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
    .locals 19

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lmj/d;->o:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lmj/d;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lmj/c;->m:Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    const-wide/16 v6, 0xf

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v7, 0xd

    const-wide/16 v9, 0xe

    const/4 v11, 0x0

    if-eqz v6, :cond_12

    and-long v12, v2, v7

    cmp-long v6, v12, v4

    const/16 v12, 0x8

    const/4 v13, 0x0

    if-eqz v6, :cond_6

    if-eqz v0, :cond_0

    iget-object v14, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->x:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_0

    :cond_0
    move-object v14, v13

    :goto_0
    invoke-static {v1, v11, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_1

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    move-object v14, v13

    :goto_1
    invoke-static {v14}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v14

    if-eqz v6, :cond_3

    if-eqz v14, :cond_2

    const-wide/16 v15, 0x20

    or-long/2addr v2, v15

    const-wide/16 v15, 0x80

    goto :goto_2

    :cond_2
    const-wide/16 v15, 0x10

    or-long/2addr v2, v15

    const-wide/16 v15, 0x40

    :goto_2
    or-long/2addr v2, v15

    :cond_3
    if-eqz v14, :cond_4

    move v6, v11

    goto :goto_3

    :cond_4
    move v6, v12

    :goto_3
    if-eqz v14, :cond_5

    move v14, v12

    goto :goto_4

    :cond_5
    move v14, v11

    goto :goto_4

    :cond_6
    move v6, v11

    move v14, v6

    :goto_4
    and-long v15, v2, v9

    cmp-long v15, v15, v4

    if-eqz v15, :cond_11

    if-eqz v0, :cond_7

    iget-object v0, v0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;->v:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_5

    :cond_7
    move-object v0, v13

    :goto_5
    const/4 v11, 0x1

    invoke-static {v1, v11, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_8

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Ljava/lang/Integer;

    :cond_8
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v0

    if-ne v0, v11, :cond_9

    move v13, v11

    goto :goto_6

    :cond_9
    const/4 v13, 0x0

    :goto_6
    if-nez v0, :cond_a

    goto :goto_7

    :cond_a
    const/4 v11, 0x0

    :goto_7
    if-eqz v15, :cond_c

    if-eqz v13, :cond_b

    const-wide/16 v17, 0x800

    goto :goto_8

    :cond_b
    const-wide/16 v17, 0x400

    :goto_8
    or-long v2, v2, v17

    :cond_c
    and-long v17, v2, v9

    cmp-long v0, v17, v4

    if-eqz v0, :cond_e

    if-eqz v11, :cond_d

    const-wide/16 v17, 0x200

    goto :goto_9

    :cond_d
    const-wide/16 v17, 0x100

    :goto_9
    or-long v2, v2, v17

    :cond_e
    if-eqz v13, :cond_f

    const/4 v0, 0x0

    goto :goto_a

    :cond_f
    move v0, v12

    :goto_a
    if-eqz v11, :cond_10

    const/4 v11, 0x0

    goto :goto_b

    :cond_10
    move v11, v12

    :goto_b
    move v12, v11

    move v11, v14

    goto :goto_d

    :cond_11
    move v11, v14

    const/4 v0, 0x0

    goto :goto_c

    :cond_12
    const/4 v0, 0x0

    const/4 v6, 0x0

    const/4 v11, 0x0

    :goto_c
    const/4 v12, 0x0

    :goto_d
    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    if-eqz v7, :cond_13

    iget-object v7, v1, Lmj/c;->e:Landroid/widget/FrameLayout;

    invoke-virtual {v7, v11}, Landroid/view/View;->setVisibility(I)V

    iget-object v7, v1, Lmj/c;->h:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {v7, v6}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, v1, Lmj/c;->k:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v11}, Landroid/view/View;->setVisibility(I)V

    :cond_13
    and-long v6, v2, v9

    cmp-long v6, v6, v4

    if-eqz v6, :cond_14

    iget-object v6, v1, Lmj/c;->i:Landroid/widget/TextView;

    invoke-virtual {v6, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lmj/c;->j:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-virtual {v0, v12}, Landroid/view/View;->setVisibility(I)V

    :cond_14
    const-wide/16 v6, 0x8

    and-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-eqz v0, :cond_15

    iget-object v0, v1, Lmj/c;->j:Landroidx/appcompat/widget/AppCompatSpinner;

    iget-object v1, v1, Lmj/d;->n:Lf/o;

    const-string v2, "spinner"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "onSelectedItemPosition"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Landroidx/appcompat/widget/s1;

    const/4 v3, 0x3

    invoke-direct {v2, v3, v1}, Landroidx/appcompat/widget/s1;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v2}, Landroid/widget/AdapterView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    :cond_15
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
    iget-wide v0, p0, Lmj/d;->o:J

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
    iput-wide v0, p0, Lmj/d;->o:J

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
    iget-wide p1, p0, Lmj/d;->o:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lmj/d;->o:J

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
    iget-wide p1, p0, Lmj/d;->o:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lmj/d;->o:J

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

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;

    invoke-virtual {p0, p2}, Lmj/d;->c(Lcom/samsung/app/honeyspace/edge/appsedge/ui/setting/viewmodel/AvailableListViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
