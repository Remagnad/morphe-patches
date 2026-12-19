.class public final Loa/h;
.super Loa/g;
.source "SourceFile"

# interfaces
.implements Lqa/a;


# static fields
.field public static final r:Landroid/util/SparseIntArray;


# instance fields
.field public final n:Landroid/widget/FrameLayout;

.field public final o:Lcom/google/android/material/datepicker/s;

.field public final p:Lcom/google/android/material/datepicker/s;

.field public q:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Loa/h;->r:Landroid/util/SparseIntArray;

    const v1, 0x7f0a0454

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 12

    sget-object v0, Loa/h;->r:Landroid/util/SparseIntArray;

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v1, v0, v1

    move-object v6, v1

    check-cast v6, Landroid/widget/LinearLayout;

    const/4 v1, 0x2

    aget-object v3, v0, v1

    move-object v7, v3

    check-cast v7, Landroid/widget/LinearLayout;

    const/4 v3, 0x4

    aget-object v3, v0, v3

    move-object v8, v3

    check-cast v8, Landroid/widget/Button;

    const/4 v3, 0x5

    aget-object v3, v0, v3

    move-object v9, v3

    check-cast v9, Landroid/widget/Button;

    const/4 v3, 0x6

    aget-object v3, v0, v3

    check-cast v3, Landroid/widget/TextView;

    const/4 v11, 0x1

    aget-object v3, v0, v11

    move-object v10, v3

    check-cast v10, Landroid/widget/LinearLayout;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v10}, Loa/g;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/LinearLayout;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Loa/h;->q:J

    iget-object p1, p0, Loa/g;->e:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/FrameLayout;

    iput-object p1, p0, Loa/h;->n:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Loa/g;->h:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Loa/g;->i:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Loa/g;->j:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Loa/g;->k:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v1, v11, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Loa/h;->o:Lcom/google/android/material/datepicker/s;

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v11, v11, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Loa/h;->p:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Loa/h;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final _internalCallbackOnClick(ILandroid/view/View;)V
    .locals 11

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_c

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object p0, p0, Loa/g;->l:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    if-eqz p0, :cond_1

    move v0, v1

    :cond_1
    if-eqz v0, :cond_e

    if-eqz p2, :cond_e

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p2, "context"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->n:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_2

    const-string v0, "x"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x0

    invoke-static {p2, v0}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p2

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lta/r;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p2, v0}, Lta/r;-><init>(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->i:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getSettingsValue()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-interface {p2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getSettingsValue()Z

    move-result p2

    invoke-virtual {v0, p1, p2}, Lcom/honeyspace/ui/common/util/PackageUtils;->startHomeSettingActivity(Landroid/content/Context;Z)V

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->m:Lcom/honeyspace/common/log/SALogging;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->e:Landroid/content/Context;

    const-string v3, "704"

    const-string v4, "7020"

    const-wide/16 v5, 0x0

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->o:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {p1}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    sparse-switch p2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string p2, "6x5"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    const-string p1, "6"

    goto :goto_1

    :sswitch_1
    const-string p2, "5x6"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto :goto_0

    :cond_4
    const-string p1, "4"

    goto :goto_1

    :sswitch_2
    const-string p2, "5x5"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    const-string p1, "3"

    goto :goto_1

    :sswitch_3
    const-string p2, "4x6"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_0

    :cond_6
    const-string p1, "2"

    goto :goto_1

    :sswitch_4
    const-string p2, "4x5"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_0

    :cond_7
    const-string p1, "1"

    goto :goto_1

    :sswitch_5
    const-string p2, "4x4"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_0

    :cond_8
    const-string p1, "5"

    goto :goto_1

    :sswitch_6
    const-string p2, "3x5"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_0

    :cond_9
    const-string p1, "7"

    goto :goto_1

    :cond_a
    :goto_0
    const-string p1, ""

    :goto_1
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->k:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-virtual {p1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    move-object v7, p0

    goto :goto_2

    :cond_b
    move-object v7, p1

    :goto_2
    const/4 v8, 0x0

    const/16 v9, 0x28

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto :goto_3

    :cond_c
    iget-object p0, p0, Loa/g;->l:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    if-eqz p0, :cond_d

    move v0, v1

    :cond_d
    if-eqz v0, :cond_e

    if-eqz p2, :cond_e

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->a(Landroid/content/Context;)V

    :cond_e
    :goto_3
    return-void

    :sswitch_data_0
    .sparse-switch
        0xce30 -> :sswitch_6
        0xd1f0 -> :sswitch_5
        0xd1f1 -> :sswitch_4
        0xd1f2 -> :sswitch_3
        0xd5b2 -> :sswitch_2
        0xd5b3 -> :sswitch_1
        0xd973 -> :sswitch_0
    .end sparse-switch
.end method

.method public final c(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;)V
    .locals 4

    iput-object p1, p0, Loa/g;->l:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Loa/h;->q:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Loa/h;->q:J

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
    .locals 30

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Loa/h;->q:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Loa/h;->q:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Loa/g;->l:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    const-wide/16 v6, 0x7

    and-long v8, v2, v6

    cmp-long v8, v8, v4

    const/4 v9, 0x0

    const-wide/16 v10, 0x6

    if-eqz v8, :cond_a

    const/4 v12, 0x0

    if-eqz v0, :cond_0

    iget-object v13, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->q:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    move-object v13, v12

    :goto_0
    invoke-virtual {v1, v9, v13}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v13, :cond_1

    invoke-virtual {v13}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    move-object v13, v12

    :goto_1
    invoke-static {v13}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v13

    if-eqz v8, :cond_3

    if-eqz v13, :cond_2

    const-wide/16 v14, 0x10

    goto :goto_2

    :cond_2
    const-wide/16 v14, 0x8

    :goto_2
    or-long/2addr v2, v14

    :cond_3
    if-eqz v13, :cond_4

    const/high16 v8, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_4
    const v8, 0x3ecccccd    # 0.4f

    :goto_3
    and-long v14, v2, v10

    cmp-long v14, v14, v4

    if-eqz v14, :cond_8

    if-eqz v0, :cond_5

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->r:Lta/l;

    goto :goto_4

    :cond_5
    move-object v0, v12

    :goto_4
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v12

    iget v12, v12, Landroid/graphics/Insets;->left:I

    invoke-virtual {v0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v14

    invoke-virtual {v14}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v14

    iget v14, v14, Landroid/graphics/Rect;->left:I

    add-int/2addr v12, v14

    iget-object v14, v0, Lta/l;->g:Lta/k;

    iget-boolean v15, v0, Lta/l;->d:Z

    if-eqz v15, :cond_6

    iget-object v15, v0, Lta/l;->e:Lcom/honeyspace/ui/common/util/TaskbarUtil;

    iget-object v9, v0, Lta/l;->a:Landroid/content/Context;

    invoke-virtual {v15, v9}, Lcom/honeyspace/ui/common/util/TaskbarUtil;->getTaskbarHeight(Landroid/content/Context;)I

    move-result v9

    goto :goto_5

    :cond_6
    invoke-virtual {v0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v9

    invoke-virtual {v9}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v9

    iget v9, v9, Landroid/graphics/Insets;->bottom:I

    :goto_5
    invoke-virtual {v0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v15

    invoke-virtual {v15}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v15

    iget v15, v15, Landroid/graphics/Insets;->right:I

    invoke-virtual {v0}, Lta/l;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    add-int/2addr v15, v0

    move v0, v12

    move-object v12, v14

    goto :goto_6

    :cond_7
    const/4 v0, 0x0

    const/4 v9, 0x0

    const/4 v15, 0x0

    :goto_6
    if-eqz v12, :cond_9

    invoke-virtual {v12}, Lta/k;->g()I

    move-result v14

    invoke-virtual {v12}, Lta/k;->e()I

    move-result v16

    invoke-virtual {v12}, Lta/k;->a()I

    move-result v17

    invoke-virtual {v12}, Lta/k;->h()I

    move-result v18

    invoke-virtual {v12}, Lta/k;->j()I

    move-result v19

    invoke-virtual {v12}, Lta/k;->b()I

    move-result v20

    invoke-virtual {v12}, Lta/k;->d()I

    move-result v21

    invoke-virtual {v12}, Lta/k;->k()I

    move-result v22

    invoke-virtual {v12}, Lta/k;->f()I

    move-result v23

    invoke-virtual {v12}, Lta/k;->c()I

    move-result v12

    move v6, v9

    move/from16 v28, v13

    move v7, v14

    move/from16 v9, v16

    move/from16 v25, v17

    move/from16 v27, v19

    move/from16 v26, v22

    move/from16 v24, v23

    move v14, v0

    move v13, v12

    move/from16 v0, v20

    move/from16 v12, v21

    move/from16 v29, v18

    move/from16 v18, v8

    move/from16 v8, v29

    goto :goto_7

    :cond_8
    const/4 v0, 0x0

    const/4 v9, 0x0

    const/4 v15, 0x0

    :cond_9
    move v14, v0

    move/from16 v18, v8

    move v6, v9

    move/from16 v28, v13

    const/4 v0, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    goto :goto_7

    :cond_a
    const/4 v8, 0x0

    move/from16 v18, v8

    const/4 v0, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    :goto_7
    and-long/2addr v10, v2

    cmp-long v10, v10, v4

    if-eqz v10, :cond_12

    iget-object v10, v1, Loa/g;->e:Landroid/widget/LinearLayout;

    const-string v11, "view"

    invoke-static {v10, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :cond_11

    check-cast v11, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v9, v11, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    invoke-virtual {v10, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v9, v1, Loa/g;->e:Landroid/widget/LinearLayout;

    const-string v10, "view"

    invoke-static {v9, v10}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v10

    if-eqz v10, :cond_10

    check-cast v10, Landroid/widget/FrameLayout$LayoutParams;

    iput v0, v10, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v9, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Loa/g;->e:Landroid/widget/LinearLayout;

    invoke-static {v0, v12}, Lzl/b;->U(Landroid/view/View;I)V

    iget-object v0, v1, Loa/g;->e:Landroid/widget/LinearLayout;

    invoke-static {v0, v13}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v0, v1, Loa/h;->n:Landroid/widget/FrameLayout;

    int-to-float v9, v14

    invoke-static {v0, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v0, v1, Loa/h;->n:Landroid/widget/FrameLayout;

    int-to-float v9, v15

    invoke-static {v0, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v0, v1, Loa/h;->n:Landroid/widget/FrameLayout;

    int-to-float v6, v6

    invoke-static {v0, v6}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    iget-object v0, v1, Loa/g;->h:Landroid/widget/LinearLayout;

    const-string v6, "view"

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_f

    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    iput v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Loa/g;->h:Landroid/widget/LinearLayout;

    const-string v6, "view"

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_e

    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v6, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Loa/g;->h:Landroid/widget/LinearLayout;

    const-string v6, "view"

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_d

    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    invoke-virtual {v6, v8}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginEnd(I)V

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Loa/g;->h:Landroid/widget/LinearLayout;

    const-string v6, "view"

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_c

    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    move/from16 v7, v24

    iput v7, v6, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Loa/g;->i:Landroid/widget/Button;

    move/from16 v6, v25

    int-to-float v6, v6

    invoke-static {v0, v6}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingStart(Landroid/view/View;F)V

    iget-object v0, v1, Loa/g;->i:Landroid/widget/Button;

    invoke-static {v0, v6}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    iget-object v0, v1, Loa/g;->j:Landroid/widget/Button;

    invoke-static {v0, v6}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingStart(Landroid/view/View;F)V

    iget-object v0, v1, Loa/g;->j:Landroid/widget/Button;

    invoke-static {v0, v6}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingEnd(Landroid/view/View;F)V

    iget-object v0, v1, Loa/g;->k:Landroid/widget/LinearLayout;

    move/from16 v6, v26

    invoke-static {v0, v6}, Lzl/b;->U(Landroid/view/View;I)V

    iget-object v0, v1, Loa/g;->k:Landroid/widget/LinearLayout;

    const-string v6, "view"

    invoke-static {v0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    if-eqz v6, :cond_b

    check-cast v6, Landroid/view/ViewGroup$MarginLayoutParams;

    move/from16 v7, v27

    invoke-virtual {v6, v7}, Landroid/view/ViewGroup$MarginLayoutParams;->setMarginStart(I)V

    invoke-virtual {v0, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    :cond_b
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup.MarginLayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_12
    :goto_8
    const-wide/16 v6, 0x4

    and-long/2addr v6, v2

    cmp-long v0, v6, v4

    if-eqz v0, :cond_13

    iget-object v0, v1, Loa/g;->i:Landroid/widget/Button;

    iget-object v6, v1, Loa/h;->p:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, v1, Loa/g;->j:Landroid/widget/Button;

    iget-object v6, v1, Loa/h;->o:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_13
    const-wide/16 v6, 0x7

    and-long/2addr v2, v6

    cmp-long v0, v2, v4

    if-eqz v0, :cond_15

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v0

    const/16 v2, 0xb

    if-lt v0, v2, :cond_14

    iget-object v0, v1, Loa/g;->j:Landroid/widget/Button;

    move/from16 v8, v18

    invoke-virtual {v0, v8}, Landroid/view/View;->setAlpha(F)V

    :cond_14
    iget-object v0, v1, Loa/g;->j:Landroid/widget/Button;

    move/from16 v13, v28

    invoke-virtual {v0, v13}, Landroid/view/View;->setEnabled(Z)V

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
    iget-wide v0, p0, Loa/h;->q:J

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
    iput-wide v0, p0, Loa/h;->q:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Loa/h;->q:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Loa/h;->q:J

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

    const/16 v0, 0x43

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    invoke-virtual {p0, p2}, Loa/h;->c(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
