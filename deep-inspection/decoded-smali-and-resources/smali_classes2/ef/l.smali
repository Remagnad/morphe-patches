.class public final Lef/l;
.super Lef/k;
.source "SourceFile"


# static fields
.field public static final s:Landroid/util/SparseIntArray;


# instance fields
.field public final q:Landroid/widget/LinearLayout;

.field public r:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lef/l;->s:Landroid/util/SparseIntArray;

    const v1, 0x7f0a01f1

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 12

    sget-object v0, Lef/l;->s:Landroid/util/SparseIntArray;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

    const/4 v1, 0x5

    aget-object v1, v0, v1

    move-object v7, v1

    check-cast v7, Landroid/widget/TextView;

    const/4 v1, 0x2

    aget-object v1, v0, v1

    move-object v8, v1

    check-cast v8, Landroid/widget/ImageView;

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v9, v1

    check-cast v9, Landroid/widget/TextView;

    const/4 v1, 0x6

    aget-object v1, v0, v1

    move-object v10, v1

    check-cast v10, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;

    const/4 v1, 0x4

    aget-object v1, v0, v1

    move-object v11, v1

    check-cast v11, Landroid/widget/TextView;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v11}, Lef/k;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;Landroid/widget/TextView;Landroid/widget/ImageView;Landroid/widget/TextView;Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCellPreview;Landroid/widget/TextView;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lef/l;->r:J

    iget-object p1, p0, Lef/k;->e:Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ListExpandCell;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/k;->h:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/k;->i:Landroid/widget/ImageView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/k;->j:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lef/k;->l:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x1

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lef/l;->q:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    invoke-virtual {p0}, Lef/l;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final d(Lcom/honeyspace/ui/common/widget/BaseData;)V
    .locals 4

    iput-object p1, p0, Lef/k;->m:Lcom/honeyspace/ui/common/widget/BaseData;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/l;->r:J

    const-wide/16 v2, 0x1

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/l;->r:J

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

.method public final e(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V
    .locals 4

    iput-object p1, p0, Lef/k;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/l;->r:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/l;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x15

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
    .locals 33

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lef/l;->r:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lef/l;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lef/k;->m:Lcom/honeyspace/ui/common/widget/BaseData;

    iget-object v6, v1, Lef/k;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    iget-object v7, v1, Lef/k;->o:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    const-wide/16 v8, 0xf

    and-long/2addr v8, v2

    cmp-long v8, v8, v4

    const-wide/16 v9, 0xd

    const-wide/16 v11, 0x2000

    const-wide/16 v13, 0x1000

    const-wide/16 v15, 0xb

    const/16 v17, 0x1

    const-wide/16 v18, 0x9

    const/16 v20, 0x0

    if-eqz v8, :cond_12

    and-long v21, v2, v18

    cmp-long v8, v21, v4

    if-eqz v8, :cond_9

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/BaseData;->getLabel()Ljava/lang/CharSequence;

    move-result-object v21

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/BaseData;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v22

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/BaseData;->getDescription()Ljava/lang/CharSequence;

    move-result-object v23

    goto :goto_0

    :cond_0
    move-object/from16 v21, v20

    move-object/from16 v22, v21

    move-object/from16 v23, v22

    :goto_0
    if-eqz v22, :cond_1

    move/from16 v22, v17

    goto :goto_1

    :cond_1
    const/16 v22, 0x0

    :goto_1
    if-nez v23, :cond_2

    move/from16 v24, v17

    goto :goto_2

    :cond_2
    const/16 v24, 0x0

    :goto_2
    if-eqz v8, :cond_4

    if-eqz v22, :cond_3

    const-wide/16 v25, 0x20

    goto :goto_3

    :cond_3
    const-wide/16 v25, 0x10

    :goto_3
    or-long v2, v2, v25

    :cond_4
    and-long v25, v2, v18

    cmp-long v8, v25, v4

    if-eqz v8, :cond_6

    if-eqz v24, :cond_5

    const-wide/32 v25, 0x20000

    goto :goto_4

    :cond_5
    const-wide/32 v25, 0x10000

    :goto_4
    or-long v2, v2, v25

    :cond_6
    const/16 v8, 0x8

    if-eqz v22, :cond_7

    const/16 v22, 0x0

    goto :goto_5

    :cond_7
    move/from16 v22, v8

    :goto_5
    if-eqz v24, :cond_8

    goto :goto_6

    :cond_8
    const/4 v8, 0x0

    goto :goto_6

    :cond_9
    const/4 v8, 0x0

    const/16 v22, 0x0

    move-object/from16 v21, v20

    move-object/from16 v23, v21

    :goto_6
    and-long/2addr v9, v2

    cmp-long v9, v9, v4

    if-eqz v9, :cond_a

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/BaseData;->getSpan()Ljava/lang/CharSequence;

    move-result-object v9

    goto :goto_7

    :cond_a
    move-object/from16 v9, v20

    :goto_7
    and-long v24, v2, v15

    cmp-long v10, v24, v4

    if-eqz v10, :cond_10

    instance-of v0, v0, Lcom/honeyspace/ui/common/widget/WidgetData;

    and-long v24, v2, v18

    cmp-long v10, v24, v4

    if-eqz v10, :cond_c

    if-eqz v0, :cond_b

    const-wide/16 v24, 0x80

    goto :goto_8

    :cond_b
    const-wide/16 v24, 0x40

    :goto_8
    or-long v2, v2, v24

    :cond_c
    and-long v24, v2, v15

    cmp-long v10, v24, v4

    if-eqz v10, :cond_e

    if-eqz v0, :cond_d

    or-long/2addr v2, v11

    goto :goto_9

    :cond_d
    or-long/2addr v2, v13

    :cond_e
    :goto_9
    and-long v10, v2, v18

    cmp-long v10, v10, v4

    if-eqz v10, :cond_11

    if-eqz v0, :cond_f

    move/from16 v10, v17

    goto :goto_a

    :cond_f
    const/4 v10, 0x2

    goto :goto_a

    :cond_10
    const/4 v0, 0x0

    :cond_11
    const/4 v10, 0x0

    :goto_a
    move-object/from16 v11, v21

    move/from16 v12, v22

    move-object/from16 v13, v23

    goto :goto_b

    :cond_12
    const/4 v0, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/16 v22, 0x0

    move-object/from16 v9, v20

    move-object v11, v9

    move-object v13, v11

    move/from16 v12, v22

    :goto_b
    const-wide/16 v21, 0xa

    and-long v23, v2, v21

    cmp-long v4, v23, v4

    if-eqz v4, :cond_1b

    if-eqz v6, :cond_13

    invoke-virtual {v6}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->d()Z

    move-result v5

    iget-object v14, v6, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    goto :goto_c

    :cond_13
    const/4 v5, 0x0

    move-object/from16 v14, v20

    :goto_c
    if-eqz v4, :cond_15

    if-eqz v5, :cond_14

    const-wide/16 v23, 0x200

    or-long v2, v2, v23

    const-wide/16 v23, 0x800

    or-long v2, v2, v23

    const-wide/32 v23, 0x8000

    goto :goto_d

    :cond_14
    const-wide/16 v23, 0x100

    or-long v2, v2, v23

    const-wide/16 v23, 0x400

    or-long v2, v2, v23

    const-wide/16 v23, 0x4000

    :goto_d
    or-long v2, v2, v23

    :cond_15
    if-eqz v5, :cond_16

    iget-object v4, v1, Lef/k;->l:Landroid/widget/TextView;

    const v15, 0x7f0606be

    invoke-static {v4, v15}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v4

    goto :goto_e

    :cond_16
    const/4 v4, 0x0

    :goto_e
    if-eqz v5, :cond_17

    iget-object v15, v1, Lef/k;->h:Landroid/widget/TextView;

    move-wide/from16 v25, v2

    const v2, 0x7f0606bc

    invoke-static {v15, v2}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v2

    goto :goto_f

    :cond_17
    move-wide/from16 v25, v2

    const/4 v2, 0x0

    :goto_f
    iget-object v3, v1, Lef/k;->j:Landroid/widget/TextView;

    if-eqz v5, :cond_18

    const v5, 0x7f0606bd

    goto :goto_10

    :cond_18
    const v5, 0x7f060133

    :goto_10
    invoke-static {v3, v5}, Landroidx/databinding/ViewDataBinding;->getColorFromResource(Landroid/view/View;I)I

    move-result v3

    if-eqz v14, :cond_19

    iget-object v5, v14, Lff/d;->i:Lff/a;

    goto :goto_11

    :cond_19
    move-object/from16 v5, v20

    :goto_11
    if-eqz v5, :cond_1a

    iget v15, v5, Lff/a;->q:I

    move/from16 v16, v2

    iget v2, v5, Lff/a;->r:I

    move/from16 v27, v15

    move v15, v4

    move/from16 v4, v16

    move-object/from16 v16, v5

    move v5, v2

    move-object/from16 v32, v14

    move v14, v3

    move-wide/from16 v2, v25

    move-object/from16 v25, v32

    goto :goto_13

    :cond_1a
    move/from16 v16, v2

    move-object v15, v14

    move-object v14, v5

    move v5, v3

    move-wide/from16 v2, v25

    goto :goto_12

    :cond_1b
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v14, 0x0

    move/from16 v16, v4

    move v4, v14

    move-object/from16 v14, v20

    move-object v15, v14

    :goto_12
    const/16 v25, 0x0

    const/16 v26, 0x0

    move/from16 v27, v25

    move-object/from16 v25, v15

    move v15, v4

    move/from16 v4, v16

    move-object/from16 v16, v14

    move v14, v5

    move/from16 v5, v26

    :goto_13
    const-wide/16 v28, 0xd

    and-long v28, v2, v28

    const-wide/16 v30, 0x0

    cmp-long v26, v28, v30

    if-eqz v26, :cond_1f

    if-eqz v7, :cond_1f

    move/from16 v28, v5

    const-string v5, "span"

    invoke-static {v9, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v5

    move/from16 v29, v15

    const/4 v15, 0x0

    invoke-virtual {v5, v15}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v5

    const-string v15, "getDefault().get(0)"

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    const-string v15, "ar"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1d

    invoke-static {}, Landroid/os/LocaleList;->getDefault()Landroid/os/LocaleList;

    move-result-object v5

    const/4 v15, 0x0

    invoke-virtual {v5, v15}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object v5

    const-string v15, "getDefault().get(0)"

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v5

    const-string v15, "fa"

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1c

    goto :goto_14

    :cond_1c
    const/16 v17, 0x0

    :cond_1d
    :goto_14
    const-string v5, "x"

    if-eqz v17, :cond_1e

    const/4 v15, 0x2

    invoke-interface {v9, v15}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v15

    invoke-static {v15}, Ltm/a;->u(C)I

    move-result v15

    invoke-virtual {v7, v15}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e(I)Ljava/lang/String;

    move-result-object v15

    move/from16 v17, v14

    const/4 v14, 0x0

    invoke-interface {v9, v14}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ltm/a;->u(C)I

    move-result v9

    invoke-virtual {v7, v9}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v15, v5, v7}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_15

    :cond_1e
    move/from16 v17, v14

    const/4 v14, 0x0

    invoke-interface {v9, v14}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v14

    invoke-static {v14}, Ltm/a;->u(C)I

    move-result v14

    invoke-virtual {v7, v14}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e(I)Ljava/lang/String;

    move-result-object v14

    const/4 v15, 0x2

    invoke-interface {v9, v15}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ltm/a;->u(C)I

    move-result v9

    invoke-virtual {v7, v9}, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;->e(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v14, v5, v7}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_15
    move-object/from16 v20, v5

    goto :goto_16

    :cond_1f
    move/from16 v28, v5

    move/from16 v17, v14

    move/from16 v29, v15

    :goto_16
    move-object/from16 v5, v20

    const-wide/16 v14, 0x3000

    and-long/2addr v14, v2

    const-wide/16 v30, 0x0

    cmp-long v7, v14, v30

    if-eqz v7, :cond_23

    if-eqz v6, :cond_20

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->F:Lff/d;

    goto :goto_17

    :cond_20
    move-object/from16 v6, v25

    :goto_17
    if-eqz v6, :cond_21

    iget-object v6, v6, Lff/d;->i:Lff/a;

    goto :goto_18

    :cond_21
    move-object/from16 v6, v16

    :goto_18
    const-wide/16 v14, 0x2000

    and-long/2addr v14, v2

    cmp-long v7, v14, v30

    if-eqz v7, :cond_22

    if-eqz v6, :cond_22

    iget v7, v6, Lff/a;->n:I

    goto :goto_19

    :cond_22
    const/4 v7, 0x0

    :goto_19
    const-wide/16 v14, 0x1000

    and-long/2addr v14, v2

    cmp-long v9, v14, v30

    if-eqz v9, :cond_24

    if-eqz v6, :cond_24

    iget v6, v6, Lff/a;->o:I

    goto :goto_1a

    :cond_23
    const/4 v7, 0x0

    :cond_24
    const/4 v6, 0x0

    :goto_1a
    const-wide/16 v14, 0xb

    and-long/2addr v14, v2

    cmp-long v9, v14, v30

    if-eqz v9, :cond_25

    if-eqz v0, :cond_26

    move v6, v7

    goto :goto_1b

    :cond_25
    const/4 v6, 0x0

    :cond_26
    :goto_1b
    and-long v14, v2, v18

    cmp-long v0, v14, v30

    if-eqz v0, :cond_27

    iget-object v0, v1, Lef/k;->h:Landroid/widget/TextView;

    invoke-static {v0, v13}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lef/k;->h:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lef/k;->i:Landroid/widget/ImageView;

    invoke-virtual {v0, v12}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, v1, Lef/k;->j:Landroid/widget/TextView;

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    iget-object v0, v1, Lef/k;->j:Landroid/widget/TextView;

    invoke-static {v0, v11}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    :cond_27
    and-long v2, v2, v21

    const-wide/16 v7, 0x0

    cmp-long v0, v2, v7

    if-eqz v0, :cond_28

    iget-object v0, v1, Lef/k;->h:Landroid/widget/TextView;

    invoke-static {v4, v0}, Lzn/a;->Z(ILandroid/view/View;)V

    iget-object v0, v1, Lef/k;->j:Landroid/widget/TextView;

    move/from16 v3, v17

    invoke-static {v3, v0}, Lzn/a;->Z(ILandroid/view/View;)V

    iget-object v0, v1, Lef/k;->l:Landroid/widget/TextView;

    move/from16 v4, v29

    invoke-static {v4, v0}, Lzn/a;->Z(ILandroid/view/View;)V

    iget-object v0, v1, Lef/l;->q:Landroid/widget/LinearLayout;

    move/from16 v2, v28

    int-to-float v2, v2

    invoke-static {v0, v2}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v0, v1, Lef/l;->q:Landroid/widget/LinearLayout;

    invoke-static {v0, v2}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    iget-object v0, v1, Lef/l;->q:Landroid/widget/LinearLayout;

    move/from16 v15, v27

    int-to-float v2, v15

    invoke-static {v0, v2}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingStart(Landroid/view/View;F)V

    iget-object v0, v1, Lef/l;->q:Landroid/widget/LinearLayout;

    invoke-static {v0, v2}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    :cond_28
    if-eqz v9, :cond_29

    iget-object v0, v1, Lef/k;->j:Landroid/widget/TextView;

    invoke-static {v0, v6}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    :cond_29
    if-eqz v26, :cond_2a

    iget-object v0, v1, Lef/k;->l:Landroid/widget/TextView;

    invoke-static {v0, v5}, Landroidx/databinding/adapters/TextViewBindingAdapter;->setText(Landroid/widget/TextView;Ljava/lang/CharSequence;)V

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

.method public final f(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V
    .locals 4

    iput-object p1, p0, Lef/k;->n:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/l;->r:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Lef/l;->r:J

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

.method public final hasPendingBindings()Z
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lef/l;->r:J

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
    iput-wide v0, p0, Lef/l;->r:J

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

    check-cast p2, Lcom/honeyspace/ui/common/widget/BaseData;

    invoke-virtual {p0, p2}, Lef/l;->d(Lcom/honeyspace/ui/common/widget/BaseData;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x29

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    invoke-virtual {p0, p2}, Lef/l;->f(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x15

    if-ne v0, p1, :cond_2

    check-cast p2, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;

    invoke-virtual {p0, p2}, Lef/l;->e(Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetExpandViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
