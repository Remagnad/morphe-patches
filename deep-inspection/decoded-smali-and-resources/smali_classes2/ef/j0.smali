.class public final Lef/j0;
.super Lef/i0;
.source "SourceFile"


# instance fields
.field public final l:Landroid/widget/LinearLayout;

.field public m:Lf/f;

.field public final n:Ld9/j0;

.field public o:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 10

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v2, v0, v2

    move-object v6, v2

    check-cast v6, Landroid/widget/FrameLayout;

    const/4 v2, 0x4

    aget-object v2, v0, v2

    move-object v7, v2

    check-cast v7, Landroidx/appcompat/widget/AppCompatImageButton;

    const/4 v2, 0x2

    aget-object v2, v0, v2

    move-object v8, v2

    check-cast v8, Landroid/widget/EditText;

    const/4 v2, 0x3

    aget-object v2, v0, v2

    move-object v9, v2

    check-cast v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v9}, Lef/i0;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/FrameLayout;Landroidx/appcompat/widget/AppCompatImageButton;Landroid/widget/EditText;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;)V

    new-instance p1, Ld9/j0;

    const/4 v2, 0x1

    invoke-direct {p1, p0, v2}, Ld9/j0;-><init>(Landroidx/databinding/ViewDataBinding;I)V

    iput-object p1, p0, Lef/j0;->n:Ld9/j0;

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lef/j0;->o:J

    aget-object p1, v0, v2

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lef/j0;->l:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/i0;->e:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/i0;->h:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/i0;->i:Landroid/widget/EditText;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/i0;->j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lef/j0;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
    .locals 4

    iput-object p1, p0, Lef/i0;->k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/j0;->o:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/j0;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x29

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
    iget-wide v2, v1, Lef/j0;->o:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lef/j0;->o:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lef/i0;->k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    const-wide/16 v6, 0x7

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const-wide/16 v10, 0x6

    const/4 v12, 0x0

    if-eqz v8, :cond_c

    and-long v13, v2, v10

    cmp-long v13, v13, v4

    if-eqz v13, :cond_4

    if-eqz v0, :cond_1

    iget-object v13, v1, Lef/j0;->m:Lf/f;

    if-nez v13, :cond_0

    new-instance v13, Lf/f;

    invoke-direct {v13}, Lf/f;-><init>()V

    iput-object v13, v1, Lef/j0;->m:Lf/f;

    :cond_0
    iput-object v0, v13, Lf/f;->h:Ljava/lang/Object;

    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    goto :goto_0

    :cond_1
    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_0
    if-eqz v14, :cond_2

    iget-object v14, v14, Lff/d;->i:Lff/a;

    goto :goto_1

    :cond_2
    const/4 v14, 0x0

    :goto_1
    if-eqz v14, :cond_3

    iget v15, v14, Lff/a;->A:I

    iget v9, v14, Lff/a;->C:I

    iget v14, v14, Lff/a;->B:I

    goto :goto_2

    :cond_3
    move v9, v12

    move v14, v9

    move v15, v14

    goto :goto_2

    :cond_4
    move v9, v12

    move v14, v9

    move v15, v14

    const/4 v13, 0x0

    :goto_2
    if-eqz v0, :cond_5

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    invoke-virtual {v1, v12, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_4

    :cond_6
    const/4 v0, 0x0

    :goto_4
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v16

    goto :goto_5

    :cond_7
    move/from16 v16, v12

    :goto_5
    if-eqz v8, :cond_9

    if-eqz v16, :cond_8

    const-wide/16 v17, 0x10

    or-long v2, v2, v17

    const-wide/16 v17, 0x40

    goto :goto_6

    :cond_8
    const-wide/16 v17, 0x8

    or-long v2, v2, v17

    const-wide/16 v17, 0x20

    :goto_6
    or-long v2, v2, v17

    :cond_9
    const/16 v8, 0x8

    if-eqz v16, :cond_a

    move/from16 v17, v12

    goto :goto_7

    :cond_a
    move/from16 v17, v8

    :goto_7
    if-eqz v16, :cond_b

    move v12, v8

    :cond_b
    move v8, v12

    move v12, v15

    move-object v15, v13

    move/from16 v13, v17

    goto :goto_8

    :cond_c
    move v8, v12

    move v9, v8

    move v13, v9

    move v14, v13

    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_8
    and-long/2addr v10, v2

    cmp-long v10, v10, v4

    if-eqz v10, :cond_d

    iget-object v10, v1, Lef/j0;->l:Landroid/widget/LinearLayout;

    invoke-static {v10, v12}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v10, v1, Lef/j0;->l:Landroid/widget/LinearLayout;

    int-to-float v11, v14

    invoke-static {v10, v11}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingStart(Landroid/view/View;F)V

    iget-object v10, v1, Lef/j0;->l:Landroid/widget/LinearLayout;

    int-to-float v9, v9

    invoke-static {v10, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    iget-object v9, v1, Lef/i0;->h:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v9, v15}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_d
    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    if-eqz v6, :cond_e

    iget-object v6, v1, Lef/i0;->h:Landroidx/appcompat/widget/AppCompatImageButton;

    invoke-virtual {v6, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v6, v1, Lef/i0;->i:Landroid/widget/EditText;

    invoke-static {v6, v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lef/i0;->j:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/VoiceSearchIcon;

    invoke-virtual {v0, v13}, Landroid/view/View;->setVisibility(I)V

    :cond_e
    const-wide/16 v6, 0x4

    and-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-eqz v0, :cond_f

    iget-object v0, v1, Lef/i0;->i:Landroid/widget/EditText;

    iget-object v1, v1, Lef/j0;->n:Ld9/j0;

    const/4 v2, 0x0

    invoke-static {v0, v2, v2, v2, v1}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextWatcher(Landroid/widget/TextView;Landroidx/databinding/adapters/TextViewBindingAdapter$BeforeTextChanged;Landroidx/databinding/adapters/TextViewBindingAdapter$OnTextChanged;Landroidx/databinding/adapters/TextViewBindingAdapter$AfterTextChanged;Landroidx/databinding/InverseBindingListener;)V

    :cond_f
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
    iget-wide v0, p0, Lef/j0;->o:J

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

    const-wide/16 v0, 0x4

    :try_start_0
    iput-wide v0, p0, Lef/j0;->o:J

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
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    :cond_0
    check-cast p2, Landroidx/lifecycle/MutableLiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lef/j0;->o:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Lef/j0;->o:J

    monitor-exit p0

    const/4 v0, 0x1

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
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x29

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p0, p2}, Lef/j0;->c(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
