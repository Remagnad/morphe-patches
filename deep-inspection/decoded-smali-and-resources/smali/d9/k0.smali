.class public final Ld9/k0;
.super Ld9/i0;
.source "SourceFile"

# interfaces
.implements Lm9/a;


# static fields
.field public static final p:Landroid/util/SparseIntArray;


# instance fields
.field public final m:Lm9/b;

.field public final n:Ld9/j0;

.field public o:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Ld9/k0;->p:Landroid/util/SparseIntArray;

    const v1, 0x7f0a0336

    const/4 v2, 0x5

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 11

    sget-object v0, Ld9/k0;->p:Landroid/util/SparseIntArray;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/widget/ImageView;

    const/4 v1, 0x1

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Landroid/widget/EditText;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Landroid/widget/FrameLayout;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Landroid/widget/ImageView;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v10, v1

    check-cast v10, Landroid/widget/ImageView;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v10}, Ld9/i0;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/ImageView;Landroid/widget/EditText;Landroid/widget/FrameLayout;Landroid/widget/ImageView;Landroid/widget/ImageView;)V

    new-instance p1, Ld9/j0;

    const/4 v1, 0x0

    invoke-direct {p1, p0, v1}, Ld9/j0;-><init>(Landroidx/databinding/ViewDataBinding;I)V

    iput-object p1, p0, Ld9/k0;->n:Ld9/j0;

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Ld9/k0;->o:J

    iget-object p1, p0, Ld9/i0;->e:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/i0;->h:Landroid/widget/EditText;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    aget-object p1, v0, v1

    check-cast p1, Landroid/widget/RelativeLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/i0;->i:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Ld9/i0;->k:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lm9/b;

    invoke-direct {p1, p0}, Lm9/b;-><init>(Lm9/a;)V

    iput-object p1, p0, Ld9/k0;->m:Lm9/b;

    invoke-virtual {p0}, Ld9/k0;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;)V
    .locals 4

    iput-object p1, p0, Ld9/i0;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Ld9/k0;->o:J

    const-wide/16 v2, 0x10

    or-long/2addr v0, v2

    iput-wide v0, p0, Ld9/k0;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x20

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
    .locals 20

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Ld9/k0;->o:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Ld9/k0;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Ld9/i0;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    const-wide/16 v6, 0x3f

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v9, 0x32

    const/4 v11, 0x0

    const-wide/16 v12, 0x31

    const-wide/16 v14, 0x34

    const/4 v7, 0x0

    if-eqz v6, :cond_14

    and-long v16, v2, v12

    cmp-long v6, v16, v4

    if-eqz v6, :cond_1

    if-eqz v0, :cond_0

    iget-object v6, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_0

    :cond_0
    move-object v6, v7

    :goto_0
    invoke-static {v1, v11, v6}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v6, :cond_1

    invoke-interface {v6}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    goto :goto_1

    :cond_1
    move-object v6, v7

    :goto_1
    and-long v16, v2, v9

    cmp-long v8, v16, v4

    const/16 v16, 0x8

    if-eqz v8, :cond_7

    if-eqz v0, :cond_2

    iget-object v11, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->l:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_2

    :cond_2
    move-object v11, v7

    :goto_2
    const/4 v9, 0x1

    invoke-static {v1, v9, v11}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v11, :cond_3

    invoke-interface {v11}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    goto :goto_3

    :cond_3
    move-object v9, v7

    :goto_3
    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v9

    if-eqz v8, :cond_5

    if-eqz v9, :cond_4

    const-wide/16 v10, 0x80

    goto :goto_4

    :cond_4
    const-wide/16 v10, 0x40

    :goto_4
    or-long/2addr v2, v10

    :cond_5
    if-eqz v9, :cond_6

    goto :goto_5

    :cond_6
    move/from16 v8, v16

    goto :goto_6

    :cond_7
    :goto_5
    const/4 v8, 0x0

    :goto_6
    and-long v9, v2, v14

    cmp-long v9, v9, v4

    if-eqz v9, :cond_d

    if-eqz v0, :cond_8

    iget-object v10, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->m:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_7

    :cond_8
    move-object v10, v7

    :goto_7
    const/4 v11, 0x2

    invoke-static {v1, v11, v10}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v10, :cond_9

    invoke-interface {v10}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    goto :goto_8

    :cond_9
    move-object v10, v7

    :goto_8
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v10

    if-eqz v9, :cond_b

    if-eqz v10, :cond_a

    const-wide/16 v18, 0x200

    goto :goto_9

    :cond_a
    const-wide/16 v18, 0x100

    :goto_9
    or-long v2, v2, v18

    :cond_b
    if-eqz v10, :cond_c

    goto :goto_a

    :cond_c
    move/from16 v9, v16

    goto :goto_b

    :cond_d
    :goto_a
    const/4 v9, 0x0

    :goto_b
    const-wide/16 v10, 0x38

    and-long v18, v2, v10

    cmp-long v10, v18, v4

    if-eqz v10, :cond_13

    if-eqz v0, :cond_e

    iget-object v0, v0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_c

    :cond_e
    move-object v0, v7

    :goto_c
    const/4 v11, 0x3

    invoke-static {v1, v11, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_f

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    goto :goto_d

    :cond_f
    move-object v0, v7

    :goto_d
    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v0

    if-eqz v10, :cond_11

    if-eqz v0, :cond_10

    const-wide/16 v10, 0x800

    goto :goto_e

    :cond_10
    const-wide/16 v10, 0x400

    :goto_e
    or-long/2addr v2, v10

    :cond_11
    if-eqz v0, :cond_12

    const/4 v11, 0x0

    goto :goto_f

    :cond_12
    move/from16 v11, v16

    :goto_f
    move v0, v11

    move v11, v9

    goto :goto_10

    :cond_13
    move v11, v9

    const/4 v0, 0x0

    goto :goto_10

    :cond_14
    move-object v6, v7

    const/4 v0, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x0

    :goto_10
    and-long v9, v2, v14

    cmp-long v9, v9, v4

    if-eqz v9, :cond_15

    iget-object v9, v1, Ld9/i0;->e:Landroid/widget/ImageView;

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_15
    and-long v9, v2, v12

    cmp-long v9, v9, v4

    if-eqz v9, :cond_16

    iget-object v9, v1, Ld9/i0;->h:Landroid/widget/EditText;

    invoke-static {v9, v6}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_16
    const-wide/16 v9, 0x20

    and-long/2addr v9, v2

    cmp-long v6, v9, v4

    if-eqz v6, :cond_17

    iget-object v6, v1, Ld9/i0;->h:Landroid/widget/EditText;

    iget-object v9, v1, Ld9/k0;->m:Lm9/b;

    iget-object v10, v1, Ld9/k0;->n:Ld9/j0;

    invoke-static {v6, v7, v9, v7, v10}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextWatcher(Landroid/widget/TextView;Landroidx/databinding/adapters/TextViewBindingAdapter$BeforeTextChanged;Landroidx/databinding/adapters/TextViewBindingAdapter$OnTextChanged;Landroidx/databinding/adapters/TextViewBindingAdapter$AfterTextChanged;Landroidx/databinding/InverseBindingListener;)V

    :cond_17
    const-wide/16 v6, 0x38

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    if-eqz v6, :cond_18

    iget-object v6, v1, Ld9/i0;->i:Landroid/widget/FrameLayout;

    invoke-virtual {v6, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_18
    const-wide/16 v6, 0x32

    and-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-eqz v0, :cond_19

    iget-object v0, v1, Ld9/i0;->k:Landroid/widget/ImageView;

    invoke-virtual {v0, v8}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_19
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
    iget-wide v0, p0, Ld9/k0;->o:J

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

    const-wide/16 v0, 0x20

    :try_start_0
    iput-wide v0, p0, Ld9/k0;->o:J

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

    if-eqz p1, :cond_6

    if-eq p1, v1, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_0

    return v0

    :cond_0
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Ld9/k0;->o:J

    const-wide/16 v2, 0x8

    or-long/2addr p1, v2

    iput-wide p1, p0, Ld9/k0;->o:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Ld9/k0;->o:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Ld9/k0;->o:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Ld9/k0;->o:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Ld9/k0;->o:J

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
    check-cast p2, Lkotlinx/coroutines/flow/MutableStateFlow;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Ld9/k0;->o:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Ld9/k0;->o:J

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
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x20

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    invoke-virtual {p0, p2}, Ld9/k0;->c(Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
