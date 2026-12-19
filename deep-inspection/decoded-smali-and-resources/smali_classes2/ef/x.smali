.class public final Lef/x;
.super Lef/w;
.source "SourceFile"


# instance fields
.field public l:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 9

    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v2, v0, v2

    move-object v6, v2

    check-cast v6, Landroidx/appcompat/widget/AppCompatTextView;

    const/4 v2, 0x0

    aget-object v2, v0, v2

    move-object v7, v2

    check-cast v7, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;

    const/4 v2, 0x2

    aget-object v0, v0, v2

    move-object v8, v0

    check-cast v8, Landroidx/appcompat/widget/AppCompatTextView;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v8}, Lef/w;-><init>(Ljava/lang/Object;Landroid/view/View;Landroidx/appcompat/widget/AppCompatTextView;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;Landroidx/appcompat/widget/AppCompatTextView;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lef/x;->l:J

    iget-object p1, p0, Lef/w;->e:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/w;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/w;->i:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lef/x;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V
    .locals 4

    iput-object p1, p0, Lef/w;->j:Lcom/honeyspace/ui/common/widget/WidgetListData;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/x;->l:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/x;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x11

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

.method public final d(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
    .locals 4

    iput-object p1, p0, Lef/w;->k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/x;->l:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/x;->l:J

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
    .locals 21

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lef/x;->l:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lef/x;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lef/w;->j:Lcom/honeyspace/ui/common/widget/WidgetListData;

    iget-object v6, v1, Lef/w;->k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    const-wide/16 v7, 0x5

    and-long v9, v2, v7

    cmp-long v9, v9, v4

    const-wide/16 v13, 0x200

    if-eqz v9, :cond_3

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getLabel()Ljava/lang/CharSequence;

    move-result-object v15

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_0
    const/4 v10, 0x2

    if-ne v0, v10, :cond_1

    const/4 v10, 0x1

    goto :goto_1

    :cond_1
    const/4 v10, 0x0

    :goto_1
    if-eqz v9, :cond_4

    if-eqz v10, :cond_2

    const-wide/16 v16, 0x400

    or-long v2, v2, v16

    goto :goto_2

    :cond_2
    or-long/2addr v2, v13

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    const/4 v10, 0x0

    const/4 v15, 0x0

    :cond_4
    :goto_2
    const-wide/16 v16, 0x6

    and-long v18, v2, v16

    cmp-long v9, v18, v4

    if-eqz v9, :cond_b

    if-eqz v6, :cond_5

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->d()Z

    move-result v18

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    goto :goto_3

    :cond_5
    const/4 v6, 0x0

    const/16 v18, 0x0

    :goto_3
    if-eqz v9, :cond_7

    if-eqz v18, :cond_6

    const-wide/16 v19, 0x40

    or-long v2, v2, v19

    const-wide/16 v19, 0x100

    goto :goto_4

    :cond_6
    const-wide/16 v19, 0x20

    or-long v2, v2, v19

    const-wide/16 v19, 0x80

    :goto_4
    or-long v2, v2, v19

    :cond_7
    iget-object v9, v1, Lef/w;->i:Landroidx/appcompat/widget/AppCompatTextView;

    const v11, 0x7f060133

    if-eqz v18, :cond_8

    const v12, 0x7f060131

    invoke-static {v9, v12}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v9

    goto :goto_5

    :cond_8
    invoke-static {v9, v11}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v9

    :goto_5
    if-eqz v18, :cond_9

    iget-object v11, v1, Lef/w;->e:Landroidx/appcompat/widget/AppCompatTextView;

    const v12, 0x7f060130

    invoke-static {v11, v12}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v11

    goto :goto_6

    :cond_9
    iget-object v12, v1, Lef/w;->e:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-static {v12, v11}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v11

    :goto_6
    if-eqz v6, :cond_a

    iget-object v6, v6, Lff/d;->i:Lff/a;

    goto :goto_7

    :cond_a
    const/4 v6, 0x0

    :goto_7
    if-eqz v6, :cond_c

    iget v12, v6, Lff/a;->D:I

    iget v6, v6, Lff/a;->k:I

    goto :goto_8

    :cond_b
    const/4 v9, 0x0

    const/4 v11, 0x0

    :cond_c
    const/4 v6, 0x0

    const/4 v12, 0x0

    :goto_8
    and-long/2addr v13, v2

    cmp-long v13, v13, v4

    if-eqz v13, :cond_d

    const/4 v13, 0x3

    if-ne v0, v13, :cond_d

    const/4 v0, 0x1

    goto :goto_9

    :cond_d
    const/4 v0, 0x0

    :goto_9
    and-long v13, v2, v7

    cmp-long v13, v13, v4

    if-eqz v13, :cond_12

    if-eqz v10, :cond_e

    const/4 v10, 0x1

    goto :goto_a

    :cond_e
    move v10, v0

    :goto_a
    if-eqz v13, :cond_10

    if-eqz v10, :cond_f

    const-wide/16 v13, 0x10

    goto :goto_b

    :cond_f
    const-wide/16 v13, 0x8

    :goto_b
    or-long/2addr v2, v13

    :cond_10
    if-eqz v10, :cond_11

    goto :goto_c

    :cond_11
    const/16 v0, 0x8

    goto :goto_d

    :cond_12
    :goto_c
    const/4 v0, 0x0

    :goto_d
    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    if-eqz v7, :cond_13

    iget-object v7, v1, Lef/w;->e:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-static {v7, v15}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v7, v1, Lef/w;->i:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-virtual {v7, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_13
    and-long v2, v2, v16

    cmp-long v0, v2, v4

    if-eqz v0, :cond_14

    iget-object v0, v1, Lef/w;->e:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-static {v11, v0}, Lzn/a;->Z(ILandroid/view/View;)V

    iget-object v0, v1, Lef/w;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;

    invoke-static {v0, v12}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v0, v1, Lef/w;->h:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListHeaderLabelContainer;

    invoke-static {v0, v6}, Lzn/a;->e0(Landroid/view/View;I)V

    iget-object v0, v1, Lef/w;->i:Landroidx/appcompat/widget/AppCompatTextView;

    invoke-static {v9, v0}, Lzn/a;->Z(ILandroid/view/View;)V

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

.method public final hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/x;->l:J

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
    iput-wide v0, p0, Lef/x;->l:J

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

    const/16 v0, 0x11

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p0, p2}, Lef/x;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x29

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p0, p2}, Lef/x;->d(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
