.class public final Lef/z;
.super Lef/y;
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

    check-cast v0, Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-direct {p0, p1, p2, v0}, Lef/y;-><init>(Ljava/lang/Object;Landroid/view/View;Landroidx/appcompat/widget/AppCompatCheckBox;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lef/z;->j:J

    iget-object p1, p0, Lef/y;->e:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lef/z;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V
    .locals 4

    iput-object p1, p0, Lef/y;->h:Lcom/honeyspace/ui/common/widget/WidgetListData;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/z;->j:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/z;->j:J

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

    iput-object p1, p0, Lef/y;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/z;->j:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/z;->j:J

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
    iget-wide v2, v1, Lef/z;->j:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lef/z;->j:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lef/y;->i:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    iget-object v6, v1, Lef/y;->h:Lcom/honeyspace/ui/common/widget/WidgetListData;

    const-wide/16 v7, 0x5

    and-long v9, v2, v7

    cmp-long v9, v9, v4

    const/4 v11, 0x0

    if-eqz v9, :cond_9

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->d()Z

    move-result v12

    iget-boolean v13, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->p:Z

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    goto :goto_0

    :cond_0
    move-object v0, v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    if-eqz v9, :cond_2

    if-eqz v12, :cond_1

    const-wide/16 v14, 0x100

    goto :goto_1

    :cond_1
    const-wide/16 v14, 0x80

    :goto_1
    or-long/2addr v2, v14

    :cond_2
    and-long v14, v2, v7

    cmp-long v9, v14, v4

    if-eqz v9, :cond_4

    if-eqz v13, :cond_3

    const-wide/16 v14, 0x10

    goto :goto_2

    :cond_3
    const-wide/16 v14, 0x8

    :goto_2
    or-long/2addr v2, v14

    :cond_4
    iget-object v9, v1, Lef/y;->e:Landroidx/appcompat/widget/AppCompatCheckBox;

    if-eqz v12, :cond_5

    const v12, 0x7f060132

    goto :goto_3

    :cond_5
    const v12, 0x7f060133

    :goto_3
    invoke-static {v9, v12}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v9

    if-eqz v13, :cond_6

    const/16 v12, 0x8

    goto :goto_4

    :cond_6
    const/4 v12, 0x0

    :goto_4
    if-eqz v0, :cond_7

    iget-object v0, v0, Lff/d;->i:Lff/a;

    goto :goto_5

    :cond_7
    move-object v0, v11

    :goto_5
    if-eqz v0, :cond_8

    iget v0, v0, Lff/a;->m:I

    goto :goto_6

    :cond_8
    const/4 v0, 0x0

    goto :goto_6

    :cond_9
    const/4 v0, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    :goto_6
    const-wide/16 v13, 0x6

    and-long v15, v2, v13

    cmp-long v15, v15, v4

    if-eqz v15, :cond_d

    if-eqz v6, :cond_a

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getType()I

    move-result v6

    goto :goto_7

    :cond_a
    const/4 v6, 0x0

    :goto_7
    const/4 v10, 0x4

    if-ne v6, v10, :cond_b

    const/4 v6, 0x1

    goto :goto_8

    :cond_b
    const/4 v6, 0x0

    :goto_8
    if-eqz v15, :cond_e

    if-eqz v6, :cond_c

    const-wide/16 v17, 0x40

    goto :goto_9

    :cond_c
    const-wide/16 v17, 0x20

    :goto_9
    or-long v2, v2, v17

    goto :goto_a

    :cond_d
    const/4 v6, 0x0

    :cond_e
    :goto_a
    and-long/2addr v13, v2

    cmp-long v10, v13, v4

    if-eqz v10, :cond_f

    iget-object v10, v1, Lef/y;->e:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-static {v10, v6}, Landroidx/databinding/adapters/CompoundButtonBindingAdapter;->setChecked(Landroid/widget/CompoundButton;Z)V

    :cond_f
    and-long/2addr v2, v7

    cmp-long v2, v2, v4

    if-eqz v2, :cond_11

    iget-object v2, v1, Lef/y;->e:Landroidx/appcompat/widget/AppCompatCheckBox;

    const-string v3, "view"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lq0/p;->a:Ljava/lang/ThreadLocal;

    const v4, 0x7f0801aa

    invoke-static {v3, v4, v11}, Lq0/i;->a(Landroid/content/res/Resources;ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-nez v3, :cond_10

    goto :goto_b

    :cond_10
    new-instance v4, Landroid/graphics/LightingColorFilter;

    const/4 v5, 0x0

    invoke-direct {v4, v9, v5}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    :goto_b
    invoke-virtual {v2, v3}, Landroidx/appcompat/widget/AppCompatCheckBox;->setButtonDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v2, v1, Lef/y;->e:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-static {v2, v0}, Lzn/a;->d0(Landroid/view/View;I)V

    iget-object v0, v1, Lef/y;->e:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {v0, v12}, Landroid/view/View;->setVisibility(I)V

    :cond_11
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
    iget-wide v0, p0, Lef/z;->j:J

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
    iput-wide v0, p0, Lef/z;->j:J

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

    const/16 v0, 0x29

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p0, p2}, Lef/z;->d(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x11

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/common/widget/WidgetListData;

    invoke-virtual {p0, p2}, Lef/z;->c(Lcom/honeyspace/ui/common/widget/WidgetListData;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
