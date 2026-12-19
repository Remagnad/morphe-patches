.class public final Lva/b;
.super Lva/a;
.source "SourceFile"


# static fields
.field public static final t:Landroid/util/SparseIntArray;


# instance fields
.field public final r:Landroid/widget/LinearLayout;

.field public s:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lva/b;->t:Landroid/util/SparseIntArray;

    const v1, 0x7f0a00a3

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a0489

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01b8

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 16

    move-object/from16 v12, p0

    move-object/from16 v13, p2

    sget-object v0, Lva/b;->t:Landroid/util/SparseIntArray;

    const/16 v1, 0xa

    const/4 v14, 0x0

    move-object/from16 v2, p1

    invoke-static {v2, v13, v1, v14, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v15

    const/4 v0, 0x1

    aget-object v0, v15, v0

    move-object v3, v0

    check-cast v3, Landroidx/constraintlayout/widget/ConstraintLayout;

    const/4 v0, 0x7

    aget-object v0, v15, v0

    move-object v4, v0

    check-cast v4, Landroid/widget/ImageView;

    const/4 v0, 0x0

    aget-object v0, v15, v0

    move-object v5, v0

    check-cast v5, Landroid/widget/LinearLayout;

    const/4 v0, 0x4

    aget-object v0, v15, v0

    move-object v6, v0

    check-cast v6, Landroid/widget/LinearLayout;

    const/4 v0, 0x6

    aget-object v0, v15, v0

    move-object v7, v0

    check-cast v7, Landroid/widget/Button;

    const/16 v0, 0x9

    aget-object v0, v15, v0

    move-object v8, v0

    check-cast v8, Landroid/widget/Button;

    const/4 v0, 0x2

    aget-object v0, v15, v0

    move-object v9, v0

    check-cast v9, Landroidx/appcompat/widget/SearchView;

    const/16 v0, 0x8

    aget-object v0, v15, v0

    move-object v10, v0

    check-cast v10, Landroid/widget/TextView;

    const/4 v0, 0x3

    aget-object v0, v15, v0

    move-object v11, v0

    check-cast v11, Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v11}, Lva/a;-><init>(Ljava/lang/Object;Landroid/view/View;Landroidx/constraintlayout/widget/ConstraintLayout;Landroid/widget/ImageView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/Button;Landroidx/appcompat/widget/SearchView;Landroid/widget/TextView;Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;)V

    const-wide/16 v0, -0x1

    iput-wide v0, v12, Lva/b;->s:J

    iget-object v0, v12, Lva/a;->e:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lva/a;->i:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lva/a;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lva/a;->k:Landroid/widget/Button;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v0, 0x5

    aget-object v0, v15, v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, v12, Lva/b;->r:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, v12, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    invoke-virtual {v0, v14}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v12, v13}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual/range {p0 .. p0}, Lva/b;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;)V
    .locals 4

    iput-object p1, p0, Lva/a;->p:Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lva/b;->s:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lva/b;->s:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x3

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
    iget-wide v2, v1, Lva/b;->s:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lva/b;->s:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lva/a;->p:Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    const-wide/16 v6, 0x3

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const-wide/16 v11, 0x8

    if-eqz v8, :cond_b

    if-eqz v0, :cond_8

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v15, :cond_0

    iget-object v15, v15, Lwa/d;->c:Lwa/c;

    if-eqz v15, :cond_0

    invoke-virtual {v15}, Lwa/c;->a()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    goto :goto_0

    :cond_0
    const/4 v15, 0x0

    :goto_0
    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v14, :cond_1

    iget-object v14, v14, Lwa/d;->c:Lwa/c;

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    :goto_1
    invoke-static {v14}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v14}, Lwa/c;->f()I

    move-result v14

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v6, :cond_2

    iget-object v6, v6, Lwa/d;->c:Lwa/c;

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Lwa/c;->d()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    :goto_2
    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v7, :cond_3

    iget-object v7, v7, Lwa/d;->c:Lwa/c;

    goto :goto_3

    :cond_3
    const/4 v7, 0x0

    :goto_3
    invoke-static {v7}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v7}, Lwa/c;->e()I

    move-result v7

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v13, :cond_4

    iget-object v13, v13, Lwa/d;->c:Lwa/c;

    if-eqz v13, :cond_4

    invoke-virtual {v13}, Lwa/c;->c()I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    goto :goto_4

    :cond_4
    const/4 v13, 0x0

    :goto_4
    iget-object v4, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v4, :cond_5

    iget-object v4, v4, Lwa/d;->c:Lwa/c;

    goto :goto_5

    :cond_5
    const/4 v4, 0x0

    :goto_5
    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v4}, Lwa/c;->g()I

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->b()Z

    move-result v5

    iget-object v9, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v9, :cond_6

    iget-object v9, v9, Lwa/d;->c:Lwa/c;

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Lwa/c;->j()Ljava/lang/Float;

    move-result-object v9

    goto :goto_6

    :cond_6
    const/4 v9, 0x0

    :goto_6
    iget-object v10, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v10, :cond_7

    iget-object v10, v10, Lwa/d;->c:Lwa/c;

    goto :goto_7

    :cond_7
    const/4 v10, 0x0

    :goto_7
    invoke-static {v10}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v10}, Lwa/c;->m()I

    move-result v10

    goto :goto_8

    :cond_8
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_8
    if-eqz v8, :cond_a

    if-eqz v5, :cond_9

    or-long/2addr v2, v11

    goto :goto_9

    :cond_9
    const-wide/16 v21, 0x4

    or-long v2, v2, v21

    goto :goto_a

    :cond_a
    :goto_9
    const-wide/16 v21, 0x4

    :goto_a
    invoke-static {v15}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v8

    invoke-static {v6}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v6

    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v13

    invoke-static {v9}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v9

    goto :goto_b

    :cond_b
    const-wide/16 v21, 0x4

    const/4 v8, 0x0

    move v6, v8

    move v9, v6

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_b
    and-long v21, v2, v21

    const-wide/16 v19, 0x0

    cmp-long v15, v21, v19

    const/4 v11, 0x1

    if-eqz v15, :cond_e

    if-eqz v0, :cond_e

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->i:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v15, "IsNewDex"

    invoke-static {v12, v15}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v12

    if-eqz v12, :cond_c

    invoke-interface {v12}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Boolean;

    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v12

    if-ne v12, v11, :cond_c

    move v12, v11

    goto :goto_c

    :cond_c
    const/4 v12, 0x0

    :goto_c
    if-eqz v12, :cond_d

    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v12, :cond_e

    iget-object v12, v12, Lwa/d;->c:Lwa/c;

    if-eqz v12, :cond_e

    invoke-virtual {v12}, Lwa/c;->h()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    goto :goto_d

    :cond_d
    iget-object v12, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v12, :cond_e

    iget-object v12, v12, Lwa/d;->c:Lwa/c;

    if-eqz v12, :cond_e

    invoke-virtual {v12}, Lwa/c;->b()I

    move-result v12

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v15, :cond_e

    iget-object v15, v15, Lwa/d;->c:Lwa/c;

    if-eqz v15, :cond_e

    invoke-virtual {v15}, Lwa/c;->h()I

    move-result v15

    sub-int/2addr v15, v12

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    goto :goto_d

    :cond_e
    const/4 v12, 0x0

    :goto_d
    const-wide/16 v21, 0x8

    and-long v21, v21, v2

    const-wide/16 v19, 0x0

    cmp-long v15, v21, v19

    if-eqz v15, :cond_12

    if-eqz v0, :cond_12

    iget-object v15, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->i:Lcom/honeyspace/sdk/HoneySharedData;

    const-string v11, "IsNewDex"

    invoke-static {v15, v11}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v11

    if-eqz v11, :cond_f

    invoke-interface {v11}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Boolean;

    invoke-virtual {v11}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v11

    const/4 v15, 0x1

    if-ne v11, v15, :cond_f

    move v11, v15

    goto :goto_e

    :cond_f
    const/4 v11, 0x0

    :goto_e
    if-eqz v11, :cond_11

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->l:Lwa/d;

    if-eqz v0, :cond_10

    iget-object v0, v0, Lwa/d;->c:Lwa/c;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Lwa/c;->b()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    move-object/from16 v16, v0

    const/4 v0, 0x0

    goto :goto_10

    :cond_10
    const/4 v0, 0x0

    goto :goto_f

    :cond_11
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object/from16 v16, v11

    goto :goto_10

    :cond_12
    const/4 v0, 0x0

    :goto_f
    const/16 v16, 0x0

    :goto_10
    const-wide/16 v17, 0x3

    and-long v2, v2, v17

    const-wide/16 v17, 0x0

    cmp-long v2, v2, v17

    if-eqz v2, :cond_14

    if-eqz v5, :cond_13

    move-object/from16 v12, v16

    :cond_13
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v0

    :cond_14
    if-eqz v2, :cond_15

    iget-object v2, v1, Lva/a;->e:Landroidx/constraintlayout/widget/ConstraintLayout;

    invoke-static {v2, v14}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    iget-object v2, v1, Lva/a;->i:Landroid/widget/LinearLayout;

    int-to-float v3, v4

    invoke-static {v2, v3}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    iget-object v2, v1, Lva/a;->i:Landroid/widget/LinearLayout;

    int-to-float v0, v0

    invoke-static {v2, v0}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v0, v1, Lva/a;->j:Landroid/widget/LinearLayout;

    invoke-static {v0, v8}, Ltm/a;->r0(Landroid/view/ViewGroup;F)V

    iget-object v0, v1, Lva/a;->k:Landroid/widget/Button;

    const-string v2, "view"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iput v13, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Lva/a;->k:Landroid/widget/Button;

    invoke-static {v0, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v0, v1, Lva/b;->r:Landroid/widget/LinearLayout;

    invoke-static {v0, v6}, Ltm/a;->r0(Landroid/view/ViewGroup;F)V

    iget-object v0, v1, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    invoke-static {v0, v9}, Ltm/a;->r0(Landroid/view/ViewGroup;F)V

    iget-object v0, v1, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    invoke-static {v0, v10}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginRight(Landroid/view/View;I)V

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
    iget-wide v0, p0, Lva/b;->s:J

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

    const-wide/16 v0, 0x2

    :try_start_0
    iput-wide v0, p0, Lva/b;->s:J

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
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/4 v0, 0x3

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    invoke-virtual {p0, p2}, Lva/b;->c(Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
