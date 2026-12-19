.class public Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;
.super Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/generated/callback/OnClickListener$Listener;


# static fields
.field private static final sIncludes:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

.field private static final sViewsWithIds:Landroid/util/SparseIntArray;


# instance fields
.field private final mCallback1:Landroid/view/View$OnClickListener;

.field private final mCallback2:Landroid/view/View$OnClickListener;

.field private final mCallback3:Landroid/view/View$OnClickListener;

.field private mDirtyFlags:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 3

    .line 1
    sget-object v0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->sIncludes:Landroidx/databinding/ViewDataBinding$IncludedLayouts;

    sget-object v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->sViewsWithIds:Landroid/util/SparseIntArray;

    const/16 v2, 0xb

    invoke-static {p1, p2, v2, v0, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;-><init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;[Ljava/lang/Object;)V

    return-void
.end method

.method private constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;[Ljava/lang/Object;)V
    .locals 18

    move-object/from16 v15, p0

    const/4 v3, 0x5

    const/16 v0, 0xa

    .line 2
    aget-object v0, p3, v0

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    const/16 v0, 0x8

    aget-object v0, p3, v0

    move-object v5, v0

    check-cast v5, Landroid/widget/LinearLayout;

    const/16 v0, 0x9

    aget-object v0, p3, v0

    move-object v6, v0

    check-cast v6, Landroid/widget/ImageView;

    const/4 v0, 0x0

    aget-object v0, p3, v0

    move-object v7, v0

    check-cast v7, Landroid/widget/FrameLayout;

    const/4 v14, 0x1

    aget-object v0, p3, v14

    move-object v8, v0

    check-cast v8, Landroid/widget/LinearLayout;

    const/4 v0, 0x7

    aget-object v0, p3, v0

    move-object v9, v0

    check-cast v9, Landroid/widget/TextView;

    const/4 v0, 0x5

    aget-object v0, p3, v0

    move-object v10, v0

    check-cast v10, Landroid/widget/LinearLayout;

    const/4 v0, 0x6

    aget-object v0, p3, v0

    move-object v11, v0

    check-cast v11, Landroid/widget/ImageView;

    const/4 v0, 0x4

    aget-object v0, p3, v0

    move-object v12, v0

    check-cast v12, Landroid/widget/TextView;

    const/4 v13, 0x2

    aget-object v0, p3, v13

    move-object/from16 v16, v0

    check-cast v16, Landroid/widget/LinearLayout;

    const/4 v2, 0x3

    aget-object v0, p3, v2

    move-object/from16 v17, v0

    check-cast v17, Landroid/widget/ImageView;

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v13, v16

    move-object/from16 v14, v17

    invoke-direct/range {v0 .. v14}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;-><init>(Ljava/lang/Object;Landroid/view/View;ILandroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/ImageView;)V

    const-wide/16 v0, -0x1

    .line 3
    iput-wide v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    .line 4
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 5
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 6
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderImageview:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 7
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 8
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanelLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 9
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 10
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 11
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutImageview:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 12
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 13
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 14
    iget-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallImageview:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object/from16 v0, p2

    .line 15
    invoke-virtual {v15, v0}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    .line 16
    new-instance v0, Lcom/honeyspace/ui/common/generated/callback/OnClickListener;

    const/4 v1, 0x2

    invoke-direct {v0, v15, v1}, Lcom/honeyspace/ui/common/generated/callback/OnClickListener;-><init>(Lcom/honeyspace/ui/common/generated/callback/OnClickListener$Listener;I)V

    iput-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mCallback2:Landroid/view/View$OnClickListener;

    .line 17
    new-instance v0, Lcom/honeyspace/ui/common/generated/callback/OnClickListener;

    const/4 v1, 0x1

    invoke-direct {v0, v15, v1}, Lcom/honeyspace/ui/common/generated/callback/OnClickListener;-><init>(Lcom/honeyspace/ui/common/generated/callback/OnClickListener$Listener;I)V

    iput-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mCallback1:Landroid/view/View$OnClickListener;

    .line 18
    new-instance v0, Lcom/honeyspace/ui/common/generated/callback/OnClickListener;

    const/4 v1, 0x3

    invoke-direct {v0, v15, v1}, Lcom/honeyspace/ui/common/generated/callback/OnClickListener;-><init>(Lcom/honeyspace/ui/common/generated/callback/OnClickListener$Listener;I)V

    iput-object v0, v15, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mCallback3:Landroid/view/View$OnClickListener;

    .line 19
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->invalidateAll()V

    return-void
.end method

.method private onChangeVmCreateFolderButtonEnabled(Landroidx/lifecycle/LiveData;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;I)Z"
        }
    .end annotation

    sget p1, Lcom/honeyspace/ui/common/BR;->_all:I

    if-ne p2, p1, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private onChangeVmMultiSelectPanelProgress(Landroidx/lifecycle/LiveData;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Float;",
            ">;I)Z"
        }
    .end annotation

    sget p1, Lcom/honeyspace/ui/common/BR;->_all:I

    if-ne p2, p1, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    const-wide/16 v0, 0x10

    or-long/2addr p1, v0

    iput-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private onChangeVmRemoveButtonEnabled(Landroidx/lifecycle/LiveData;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;I)Z"
        }
    .end annotation

    sget p1, Lcom/honeyspace/ui/common/BR;->_all:I

    if-ne p2, p1, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    const-wide/16 v0, 0x8

    or-long/2addr p1, v0

    iput-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private onChangeVmUninstallButtonEnabled(Landroidx/lifecycle/LiveData;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/Boolean;",
            ">;I)Z"
        }
    .end annotation

    sget p1, Lcom/honeyspace/ui/common/BR;->_all:I

    if-ne p2, p1, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    const-wide/16 v0, 0x2

    or-long/2addr p1, v0

    iput-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private onChangeVmUninstallButtonName(Landroidx/lifecycle/LiveData;I)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/lifecycle/LiveData<",
            "Ljava/lang/String;",
            ">;I)Z"
        }
    .end annotation

    sget p1, Lcom/honeyspace/ui/common/BR;->_all:I

    if-ne p2, p1, :cond_0

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    const-wide/16 v0, 0x4

    or-long/2addr p1, v0

    iput-wide p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    monitor-exit p0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final _internalCallbackOnClick(ILandroid/view/View;)V
    .locals 2

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v1, 0x2

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->mVm:Lcom/honeyspace/ui/common/MultiSelectPanel;

    if-eqz p0, :cond_1

    move p2, v0

    :cond_1
    if-eqz p2, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->onCreateFolderButtonClick()V

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->mVm:Lcom/honeyspace/ui/common/MultiSelectPanel;

    if-eqz p0, :cond_3

    move p2, v0

    :cond_3
    if-eqz p2, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->onRemoveButtonClick()V

    goto :goto_0

    :cond_4
    iget-object p0, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->mVm:Lcom/honeyspace/ui/common/MultiSelectPanel;

    if-eqz p0, :cond_5

    move p2, v0

    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->onUninstallButtonClick()V

    :cond_6
    :goto_0
    return-void
.end method

.method public executeBindings()V
    .locals 53

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->mVm:Lcom/honeyspace/ui/common/MultiSelectPanel;

    const-wide/16 v6, 0x7f

    and-long/2addr v6, v2

    cmp-long v6, v6, v4

    const-wide/16 v15, 0x61

    const-wide/32 v17, 0x8000

    const-wide/16 v19, 0x60

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/4 v7, 0x0

    if-eqz v6, :cond_26

    and-long v23, v2, v15

    cmp-long v6, v23, v4

    const v23, 0x3ecccccd    # 0.4f

    if-eqz v6, :cond_5

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getCreateFolderButtonEnabled()Landroidx/lifecycle/LiveData;

    move-result-object v24

    move-object/from16 v8, v24

    goto :goto_0

    :cond_0
    move-object/from16 v8, v22

    :goto_0
    invoke-virtual {v1, v7, v8}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    move-object/from16 v8, v22

    :goto_1
    invoke-static {v8}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v8

    if-eqz v6, :cond_3

    if-eqz v8, :cond_2

    const-wide/16 v25, 0x4000

    goto :goto_2

    :cond_2
    const-wide/16 v25, 0x2000

    :goto_2
    or-long v2, v2, v25

    :cond_3
    if-eqz v8, :cond_4

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_4
    move/from16 v6, v23

    goto :goto_3

    :cond_5
    move v8, v7

    move/from16 v6, v21

    :goto_3
    and-long v25, v2, v19

    cmp-long v25, v25, v4

    if-eqz v25, :cond_13

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getBackgroundDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v26

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->isDarkFont()Z

    move-result v27

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getLayoutStyle()Lcom/honeyspace/ui/common/model/LayoutStyle;

    move-result-object v28

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getRemoveShow()Ljava/lang/Integer;

    move-result-object v29

    goto :goto_4

    :cond_6
    move/from16 v27, v7

    move-object/from16 v26, v22

    move-object/from16 v28, v26

    move-object/from16 v29, v28

    :goto_4
    if-eqz v25, :cond_8

    if-eqz v27, :cond_7

    const-wide/16 v30, 0x100

    or-long v2, v2, v30

    const-wide/16 v30, 0x400

    or-long v2, v2, v30

    const-wide/32 v30, 0x40000

    or-long v2, v2, v30

    const-wide/32 v30, 0x100000

    or-long v2, v2, v30

    const-wide/32 v30, 0x400000

    or-long v2, v2, v30

    const-wide/32 v30, 0x1000000

    goto :goto_5

    :cond_7
    const-wide/16 v30, 0x80

    or-long v2, v2, v30

    const-wide/16 v30, 0x200

    or-long v2, v2, v30

    const-wide/32 v30, 0x20000

    or-long v2, v2, v30

    const-wide/32 v30, 0x80000

    or-long v2, v2, v30

    const-wide/32 v30, 0x200000

    or-long v2, v2, v30

    const-wide/32 v30, 0x800000

    :goto_5
    or-long v2, v2, v30

    :cond_8
    iget-object v7, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    if-eqz v27, :cond_9

    sget v15, Lcom/honeyspace/ui/common/R$color;->text_dark_color:I

    goto :goto_6

    :cond_9
    sget v15, Lcom/honeyspace/ui/common/R$color;->text_color:I

    :goto_6
    invoke-static {v7, v15}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v7

    if-eqz v27, :cond_a

    iget-object v15, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    sget v9, Lcom/honeyspace/ui/common/R$color;->text_dark_color:I

    invoke-static {v15, v9}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v9

    goto :goto_7

    :cond_a
    iget-object v9, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    sget v10, Lcom/honeyspace/ui/common/R$color;->text_color:I

    invoke-static {v9, v10}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v9

    :goto_7
    xor-int/lit8 v10, v27, 0x1

    if-eqz v27, :cond_b

    iget-object v15, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    sget v11, Lcom/honeyspace/ui/common/R$color;->text_dark_color:I

    invoke-static {v15, v11}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v11

    goto :goto_8

    :cond_b
    iget-object v11, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    sget v12, Lcom/honeyspace/ui/common/R$color;->text_color:I

    invoke-static {v11, v12}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v11

    :goto_8
    iget-object v12, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderImageview:Landroid/widget/ImageView;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    if-eqz v27, :cond_c

    sget v15, Lcom/honeyspace/ui/common/R$drawable;->homescreen_edit_selection_create_whitebg:I

    goto :goto_9

    :cond_c
    sget v15, Lcom/honeyspace/ui/common/R$drawable;->homescreen_edit_selection_create:I

    :goto_9
    invoke-static {v12, v15}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    if-eqz v27, :cond_d

    iget-object v15, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutImageview:Landroid/widget/ImageView;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    sget v13, Lcom/honeyspace/ui/common/R$drawable;->homescreen_edit_selection_remove_whitebg:I

    invoke-static {v15, v13}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    goto :goto_a

    :cond_d
    iget-object v13, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutImageview:Landroid/widget/ImageView;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    sget v14, Lcom/honeyspace/ui/common/R$drawable;->homescreen_edit_selection_remove:I

    invoke-static {v13, v14}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    :goto_a
    iget-object v14, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallImageview:Landroid/widget/ImageView;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    if-eqz v27, :cond_e

    sget v15, Lcom/honeyspace/ui/common/R$drawable;->homescreen_edit_selection_uninstall_whitebg:I

    goto :goto_b

    :cond_e
    sget v15, Lcom/honeyspace/ui/common/R$drawable;->homescreen_edit_selection_uninstall:I

    :goto_b
    invoke-static {v14, v15}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-static/range {v29 .. v29}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v15

    if-eqz v28, :cond_f

    invoke-virtual/range {v28 .. v28}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getLayoutInfo()Lcom/honeyspace/ui/common/model/LayoutInfo;

    move-result-object v16

    invoke-virtual/range {v28 .. v28}, Lcom/honeyspace/ui/common/model/LayoutStyle;->isLandscape()Z

    move-result v27

    goto :goto_c

    :cond_f
    move-object/from16 v16, v22

    const/16 v27, 0x0

    :goto_c
    and-long v38, v2, v19

    cmp-long v29, v38, v4

    if-eqz v29, :cond_11

    if-eqz v27, :cond_10

    const-wide/16 v38, 0x1000

    or-long v2, v2, v38

    const-wide/32 v38, 0x10000

    or-long v2, v2, v38

    goto :goto_d

    :cond_10
    const-wide/16 v38, 0x800

    or-long v2, v2, v38

    or-long v2, v2, v17

    :cond_11
    :goto_d
    if-eqz v16, :cond_12

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getMultiselectPanelHeight()I

    move-result v29

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getMultiselectPanelTextSize()I

    move-result v38

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getMultiselectPanelHorizontalMargin()I

    move-result v39

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getMultiselectPanelButtonTextMarginStart()I

    move-result v40

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getMultiselectPanelButtonImageSize()I

    move-result v41

    goto :goto_e

    :cond_12
    const/16 v29, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    :goto_e
    xor-int/lit8 v42, v27, 0x1

    const-wide/16 v36, 0x62

    goto :goto_f

    :cond_13
    move-object/from16 v12, v22

    move-object v13, v12

    move-object v14, v13

    move-object/from16 v16, v14

    move-object/from16 v26, v16

    move-object/from16 v28, v26

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    const-wide/16 v36, 0x62

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    :goto_f
    and-long v43, v2, v36

    cmp-long v43, v43, v4

    if-eqz v43, :cond_19

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getUninstallButtonEnabled()Landroidx/lifecycle/LiveData;

    move-result-object v44

    move-object/from16 v4, v44

    goto :goto_10

    :cond_14
    move-object/from16 v4, v22

    :goto_10
    const/4 v5, 0x1

    invoke-virtual {v1, v5, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_15

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_11

    :cond_15
    move-object/from16 v4, v22

    :goto_11
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    if-eqz v43, :cond_17

    if-eqz v4, :cond_16

    const-wide/32 v46, 0x10000000

    goto :goto_12

    :cond_16
    const-wide/32 v46, 0x8000000

    :goto_12
    or-long v2, v2, v46

    :cond_17
    if-eqz v4, :cond_18

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_13

    :cond_18
    move/from16 v5, v23

    goto :goto_13

    :cond_19
    move/from16 v5, v21

    const/4 v4, 0x0

    :goto_13
    const-wide/16 v34, 0x64

    and-long v46, v2, v34

    const-wide/16 v43, 0x0

    cmp-long v46, v46, v43

    if-eqz v46, :cond_1b

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getUninstallButtonName()Landroidx/lifecycle/LiveData;

    move-result-object v43

    move/from16 v46, v5

    move-object/from16 v52, v43

    move/from16 v43, v4

    move-object/from16 v4, v52

    goto :goto_14

    :cond_1a
    move/from16 v43, v4

    move/from16 v46, v5

    move-object/from16 v4, v22

    :goto_14
    const/4 v5, 0x2

    invoke-virtual {v1, v5, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_1c

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    goto :goto_15

    :cond_1b
    move/from16 v43, v4

    move/from16 v46, v5

    :cond_1c
    move-object/from16 v4, v22

    :goto_15
    const-wide/16 v32, 0x68

    and-long v47, v2, v32

    const-wide/16 v44, 0x0

    cmp-long v5, v47, v44

    if-eqz v5, :cond_21

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getRemoveButtonEnabled()Landroidx/lifecycle/LiveData;

    move-result-object v47

    move/from16 v48, v6

    move-object/from16 v52, v47

    move-object/from16 v47, v4

    move-object/from16 v4, v52

    goto :goto_16

    :cond_1d
    move-object/from16 v47, v4

    move/from16 v48, v6

    move-object/from16 v4, v22

    :goto_16
    const/4 v6, 0x3

    invoke-virtual {v1, v6, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_1e

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    goto :goto_17

    :cond_1e
    move-object/from16 v4, v22

    :goto_17
    invoke-static {v4}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v4

    if-eqz v5, :cond_20

    if-eqz v4, :cond_1f

    const-wide/32 v5, 0x4000000

    goto :goto_18

    :cond_1f
    const-wide/32 v5, 0x2000000

    :goto_18
    or-long/2addr v2, v5

    :cond_20
    if-eqz v4, :cond_22

    const/high16 v23, 0x3f800000    # 1.0f

    goto :goto_19

    :cond_21
    move-object/from16 v47, v4

    move/from16 v48, v6

    move/from16 v23, v21

    const/4 v4, 0x0

    :cond_22
    :goto_19
    const-wide/16 v5, 0x70

    and-long v49, v2, v5

    const-wide/16 v5, 0x0

    cmp-long v24, v49, v5

    if-eqz v24, :cond_25

    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/MultiSelectPanel;->getMultiSelectPanelProgress()Landroidx/lifecycle/LiveData;

    move-result-object v0

    goto :goto_1a

    :cond_23
    move-object/from16 v0, v22

    :goto_1a
    const/4 v5, 0x4

    invoke-virtual {v1, v5, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    goto :goto_1b

    :cond_24
    move-object/from16 v0, v22

    :goto_1b
    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v21

    :cond_25
    move/from16 v24, v23

    move-object/from16 v0, v26

    move/from16 v5, v38

    move/from16 v51, v46

    move-object/from16 v23, v47

    move/from16 v6, v48

    move/from16 v26, v4

    move-object/from16 v38, v14

    move/from16 v4, v29

    move/from16 v14, v39

    move/from16 v39, v7

    move/from16 v29, v21

    move/from16 v7, v40

    move/from16 v21, v43

    move-object/from16 v40, v13

    move/from16 v13, v41

    move/from16 v41, v15

    move/from16 v15, v42

    goto :goto_1c

    :cond_26
    move/from16 v6, v21

    move/from16 v24, v6

    move/from16 v29, v24

    move/from16 v51, v29

    move-object/from16 v0, v22

    move-object v12, v0

    move-object/from16 v16, v12

    move-object/from16 v23, v16

    move-object/from16 v28, v23

    move-object/from16 v38, v28

    move-object/from16 v40, v38

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v21, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v39, 0x0

    const/16 v41, 0x0

    :goto_1c
    and-long v17, v2, v17

    const-wide/16 v42, 0x0

    cmp-long v17, v17, v42

    if-eqz v17, :cond_28

    if-eqz v28, :cond_27

    invoke-virtual/range {v28 .. v28}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getInsets()Landroid/graphics/Insets;

    move-result-object v22

    :cond_27
    move/from16 v18, v11

    move-object/from16 v11, v22

    if-eqz v11, :cond_29

    iget v11, v11, Landroid/graphics/Insets;->top:I

    goto :goto_1d

    :cond_28
    move/from16 v18, v11

    :cond_29
    const/4 v11, 0x0

    :goto_1d
    const-wide/32 v42, 0x18000

    and-long v42, v2, v42

    const-wide/16 v44, 0x0

    cmp-long v22, v42, v44

    if-eqz v22, :cond_2c

    if-eqz v16, :cond_2a

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getMultiselectPanelTopMargin()I

    move-result v16

    goto :goto_1e

    :cond_2a
    const/16 v16, 0x0

    :goto_1e
    if-eqz v17, :cond_2b

    add-int v11, v16, v11

    goto :goto_1f

    :cond_2b
    const/4 v11, 0x0

    goto :goto_1f

    :cond_2c
    const/4 v11, 0x0

    const/16 v16, 0x0

    :goto_1f
    and-long v19, v2, v19

    const-wide/16 v42, 0x0

    cmp-long v17, v19, v42

    if-eqz v17, :cond_2e

    if-eqz v27, :cond_2d

    goto :goto_20

    :cond_2d
    move/from16 v16, v11

    :goto_20
    move/from16 v11, v16

    goto :goto_21

    :cond_2e
    const/4 v11, 0x0

    :goto_21
    const-wide/16 v19, 0x61

    and-long v19, v2, v19

    cmp-long v16, v19, v42

    move-wide/from16 v19, v2

    const/16 v2, 0xb

    if-eqz v16, :cond_2f

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    invoke-static {v3, v8}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnContentDescription(Landroid/widget/TextView;Z)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderButton:Landroid/widget/LinearLayout;

    invoke-static {v3, v8}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnTouchListener(Landroid/view/View;Z)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v3

    if-lt v3, v2, :cond_2f

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderButton:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/view/View;->setAlpha(F)V

    :cond_2f
    if-eqz v17, :cond_30

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    int-to-float v5, v5

    invoke-static {v3, v5}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    invoke-static {v3, v10}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnShadowLayer(Landroid/widget/TextView;Z)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    invoke-static {v3, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginStart(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolder:Landroid/widget/TextView;

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderButton:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderImageview:Landroid/widget/ImageView;

    invoke-static {v3, v12}, Landroidx/databinding/adapters/ImageViewBindingAdapter;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderImageview:Landroid/widget/ImageView;

    invoke-static {v3, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderImageview:Landroid/widget/ImageView;

    invoke-static {v3, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanel:Landroid/widget/FrameLayout;

    invoke-static {v3, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanel:Landroid/widget/FrameLayout;

    invoke-static {v3, v14}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginLeft(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanel:Landroid/widget/FrameLayout;

    invoke-static {v3, v14}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginRight(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanel:Landroid/widget/FrameLayout;

    invoke-static {v3, v11}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanelLayout:Landroid/widget/LinearLayout;

    invoke-static {v3, v0}, Landroidx/databinding/adapters/ViewBindingAdapter;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    invoke-static {v0, v5}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    invoke-static {v0, v10}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnShadowLayer(Landroid/widget/TextView;Z)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    invoke-static {v0, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginStart(Landroid/view/View;I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    move/from16 v11, v18

    invoke-virtual {v0, v11}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutButton:Landroid/widget/LinearLayout;

    move/from16 v3, v41

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutImageview:Landroid/widget/ImageView;

    move-object/from16 v3, v40

    invoke-static {v0, v3}, Landroidx/databinding/adapters/ImageViewBindingAdapter;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutImageview:Landroid/widget/ImageView;

    invoke-static {v0, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutImageview:Landroid/widget/ImageView;

    invoke-static {v0, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    invoke-static {v0, v5}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setTextSize(Landroid/widget/TextView;F)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    invoke-static {v0, v10}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnShadowLayer(Landroid/widget/TextView;Z)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    invoke-static {v0, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginStart(Landroid/view/View;I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    move/from16 v7, v39

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallImageview:Landroid/widget/ImageView;

    move-object/from16 v14, v38

    invoke-static {v0, v14}, Landroidx/databinding/adapters/ImageViewBindingAdapter;->setImageDrawable(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallImageview:Landroid/widget/ImageView;

    invoke-static {v0, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallImageview:Landroid/widget/ImageView;

    invoke-static {v0, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    :cond_30
    const-wide/16 v3, 0x40

    and-long v3, v19, v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_31

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectCreateFolderButton:Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mCallback3:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutButton:Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mCallback2:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallButton:Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mCallback1:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_31
    const-wide/16 v3, 0x70

    and-long v3, v19, v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_32

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v2, :cond_32

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectPanel:Landroid/widget/FrameLayout;

    move/from16 v3, v29

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_32
    const-wide/16 v3, 0x68

    and-long v3, v19, v3

    cmp-long v0, v3, v5

    if-eqz v0, :cond_33

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcut:Landroid/widget/TextView;

    move/from16 v4, v26

    invoke-static {v0, v4}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnContentDescription(Landroid/widget/TextView;Z)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v2, :cond_33

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectRemoveShortcutButton:Landroid/widget/LinearLayout;

    move/from16 v3, v24

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    :cond_33
    const-wide/16 v3, 0x64

    and-long v3, v19, v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-eqz v0, :cond_34

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    move-object/from16 v3, v23

    invoke-static {v0, v3}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_34
    const-wide/16 v3, 0x62

    and-long v3, v19, v3

    cmp-long v0, v3, v5

    if-eqz v0, :cond_35

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstall:Landroid/widget/TextView;

    move/from16 v3, v21

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnContentDescription(Landroid/widget/TextView;Z)V

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallButton:Landroid/widget/LinearLayout;

    invoke-static {v0, v3}, Lcom/honeyspace/ui/common/BindingAdapters;->setMultiselectBtnTouchListener(Landroid/view/View;Z)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    if-lt v0, v2, :cond_35

    iget-object v0, v1, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->multiSelectUninstallButton:Landroid/widget/LinearLayout;

    move/from16 v1, v51

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    :cond_35
    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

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

.method public invalidateAll()V
    .locals 2

    monitor-enter p0

    const-wide/16 v0, 0x40

    :try_start_0
    iput-wide v0, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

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

.method public onFieldChange(ILjava/lang/Object;I)Z
    .locals 1

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_3

    const/4 v0, 0x2

    if-eq p1, v0, :cond_2

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    check-cast p2, Landroidx/lifecycle/LiveData;

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->onChangeVmMultiSelectPanelProgress(Landroidx/lifecycle/LiveData;I)Z

    move-result p0

    return p0

    :cond_1
    check-cast p2, Landroidx/lifecycle/LiveData;

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->onChangeVmRemoveButtonEnabled(Landroidx/lifecycle/LiveData;I)Z

    move-result p0

    return p0

    :cond_2
    check-cast p2, Landroidx/lifecycle/LiveData;

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->onChangeVmUninstallButtonName(Landroidx/lifecycle/LiveData;I)Z

    move-result p0

    return p0

    :cond_3
    check-cast p2, Landroidx/lifecycle/LiveData;

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->onChangeVmUninstallButtonEnabled(Landroidx/lifecycle/LiveData;I)Z

    move-result p0

    return p0

    :cond_4
    check-cast p2, Landroidx/lifecycle/LiveData;

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->onChangeVmCreateFolderButtonEnabled(Landroidx/lifecycle/LiveData;I)Z

    move-result p0

    return p0
.end method

.method public setVariable(ILjava/lang/Object;)Z
    .locals 1

    sget v0, Lcom/honeyspace/ui/common/BR;->vm:I

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/common/MultiSelectPanel;

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->setVm(Lcom/honeyspace/ui/common/MultiSelectPanel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setVm(Lcom/honeyspace/ui/common/MultiSelectPanel;)V
    .locals 4

    iput-object p1, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBinding;->mVm:Lcom/honeyspace/ui/common/MultiSelectPanel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lcom/honeyspace/ui/common/databinding/MultiSelectPanelBindingImpl;->mDirtyFlags:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sget p1, Lcom/honeyspace/ui/common/BR;->vm:I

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
