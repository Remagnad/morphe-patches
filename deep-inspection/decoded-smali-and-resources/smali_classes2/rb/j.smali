.class public final Lrb/j;
.super Lrb/i;
.source "SourceFile"

# interfaces
.implements Lub/a;


# static fields
.field public static final s:Landroid/util/SparseIntArray;


# instance fields
.field public final p:Lcom/google/android/material/datepicker/s;

.field public final q:Lcom/google/android/material/datepicker/s;

.field public r:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Lrb/j;->s:Landroid/util/SparseIntArray;

    const v1, 0x7f0a0454

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 13

    sget-object v0, Lrb/j;->s:Landroid/util/SparseIntArray;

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

    const/4 v3, 0x0

    aget-object v3, v0, v3

    move-object v9, v3

    check-cast v9, Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    const/4 v3, 0x5

    aget-object v3, v0, v3

    move-object v10, v3

    check-cast v10, Landroid/widget/Button;

    const/4 v3, 0x6

    aget-object v3, v0, v3

    check-cast v3, Landroid/widget/TextView;

    const/4 v12, 0x1

    aget-object v0, v0, v12

    move-object v11, v0

    check-cast v11, Landroid/widget/LinearLayout;

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v11}, Lrb/i;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/Button;Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;Landroid/widget/Button;Landroid/widget/LinearLayout;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Lrb/j;->r:J

    iget-object p1, p0, Lrb/i;->e:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lrb/i;->h:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lrb/i;->i:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lrb/i;->j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lrb/i;->k:Landroid/widget/Button;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lrb/i;->l:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v1, v1, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Lrb/j;->p:Lcom/google/android/material/datepicker/s;

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v12, v1, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Lrb/j;->q:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Lrb/j;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final _internalCallbackOnClick(ILandroid/view/View;)V
    .locals 19

    move-object/from16 v0, p0

    move/from16 v1, p1

    const-string v2, "context"

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v1, v5, :cond_c

    const/4 v6, 0x2

    if-eq v1, v6, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v0, v0, Lrb/i;->n:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    if-eqz v0, :cond_1

    move v3, v5

    :cond_1
    if-eqz v3, :cond_e

    if-eqz p2, :cond_e

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "Apply grid change"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lac/d;

    invoke-direct {v10, v0, v4}, Lac/d;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getSettingsValue()Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneyScreenManager;->getSettingsValue()Z

    move-result v1

    invoke-virtual {v2, v6, v1}, Lcom/honeyspace/ui/common/util/PackageUtils;->startHomeSettingActivity(Landroid/content/Context;Z)V

    :cond_2
    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->l:Lcom/honeyspace/common/log/SALogging;

    const-string v7, "703"

    const-string v8, "7015"

    const-wide/16 v9, 0x0

    iget-object v1, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "6x5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    const-string v1, "6"

    goto :goto_1

    :sswitch_1
    const-string v2, "5x6"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    const-string v1, "4"

    goto :goto_1

    :sswitch_2
    const-string v2, "5x5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    const-string v1, "3"

    goto :goto_1

    :sswitch_3
    const-string v2, "4x6"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    const-string v1, "2"

    goto :goto_1

    :sswitch_4
    const-string v2, "4x5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_0

    :cond_7
    const-string v1, "1"

    goto :goto_1

    :sswitch_5
    const-string v2, "4x4"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_0

    :cond_8
    const-string v1, "5"

    goto :goto_1

    :sswitch_6
    const-string v2, "3x5"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_0

    :cond_9
    const-string v1, "7"

    goto :goto_1

    :goto_0
    const-string v1, ""

    :goto_1
    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v11, v0

    goto :goto_2

    :cond_a
    move-object v11, v1

    :goto_2
    const/4 v12, 0x0

    const/16 v13, 0x28

    const/4 v14, 0x0

    invoke-static/range {v5 .. v14}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    goto/16 :goto_3

    :cond_b
    const-string v0, "coverSyncHelper"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_c
    iget-object v0, v0, Lrb/i;->n:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    if-eqz v0, :cond_d

    move v3, v5

    :cond_d
    if-eqz v3, :cond_e

    if-eqz p2, :cond_e

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual/range {p2 .. p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "Cancel grid change"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v1, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->j:Lcom/honeyspace/sdk/HoneyScreenManager;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyScreenManager;->getSettingsValue()Z

    move-result v2

    invoke-virtual {v1, v6, v2}, Lcom/honeyspace/ui/common/util/PackageUtils;->startHomeSettingActivity(Landroid/content/Context;Z)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->a()Landroid/graphics/Point;

    move-result-object v1

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget v1, v1, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v2, v1}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->b(II)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v2, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lac/b;

    invoke-direct {v10, v0, v4}, Lac/b;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v1, 0x0

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-static {v0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    const/4 v2, 0x0

    const/4 v15, 0x0

    new-instance v3, Lac/e;

    invoke-direct {v3, v0, v4}, Lac/e;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;Lkotlin/coroutines/Continuation;)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    const/4 v14, 0x0

    move-object/from16 v16, v3

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v5, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->l:Lcom/honeyspace/common/log/SALogging;

    const-string v7, "703"

    const-string v8, "7014"

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/16 v13, 0x38

    move-object v12, v1

    move-object v14, v2

    invoke-static/range {v5 .. v14}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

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

.method public final c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V
    .locals 4

    iput-object p1, p0, Lrb/i;->n:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrb/j;->r:J

    const-wide/16 v2, 0x20

    or-long/2addr v0, v2

    iput-wide v0, p0, Lrb/j;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x1d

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

.method public final d(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V
    .locals 4

    iput-object p1, p0, Lrb/i;->m:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrb/j;->r:J

    const-wide/16 v2, 0x40

    or-long/2addr v0, v2

    iput-wide v0, p0, Lrb/j;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x41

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
    .locals 39

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lrb/j;->r:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lrb/j;->r:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lrb/i;->n:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    iget-object v6, v1, Lrb/i;->m:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    const-wide/16 v7, 0xab

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    const-wide/16 v8, 0xa1

    const-wide/16 v10, 0xa2

    const-wide/16 v12, 0xa8

    const/4 v14, 0x0

    if-eqz v7, :cond_c

    and-long v17, v2, v8

    cmp-long v7, v17, v4

    if-eqz v7, :cond_2

    if-eqz v0, :cond_0

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->q:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    const/4 v7, 0x0

    :goto_0
    invoke-virtual {v1, v14, v7}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Boolean;

    goto :goto_1

    :cond_1
    const/4 v7, 0x0

    :goto_1
    invoke-static {v7}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v7

    goto :goto_2

    :cond_2
    move v7, v14

    :goto_2
    and-long v17, v2, v10

    cmp-long v17, v17, v4

    if-eqz v17, :cond_5

    if-eqz v0, :cond_3

    iget-object v14, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->t:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_3

    :cond_3
    const/4 v14, 0x0

    :goto_3
    const/4 v15, 0x1

    invoke-static {v1, v15, v14}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v14, :cond_4

    invoke-interface {v14}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lyb/f;

    goto :goto_4

    :cond_4
    const/4 v14, 0x0

    :goto_4
    if-eqz v14, :cond_5

    invoke-virtual {v14}, Lyb/f;->i()I

    move-result v15

    invoke-virtual {v14}, Lyb/f;->a()I

    move-result v19

    invoke-virtual {v14}, Lyb/f;->m()I

    move-result v20

    invoke-virtual {v14}, Lyb/f;->n()I

    move-result v21

    invoke-virtual {v14}, Lyb/f;->f()I

    move-result v22

    invoke-virtual {v14}, Lyb/f;->l()I

    move-result v23

    invoke-virtual {v14}, Lyb/f;->b()I

    move-result v24

    invoke-virtual {v14}, Lyb/f;->o()I

    move-result v25

    invoke-virtual {v14}, Lyb/f;->e()I

    move-result v26

    invoke-virtual {v14}, Lyb/f;->d()I

    move-result v27

    invoke-virtual {v14}, Lyb/f;->c()I

    move-result v28

    invoke-virtual {v14}, Lyb/f;->g()I

    move-result v29

    invoke-virtual {v14}, Lyb/f;->h()I

    move-result v14

    goto :goto_5

    :cond_5
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    :goto_5
    and-long v30, v2, v12

    cmp-long v30, v30, v4

    if-eqz v30, :cond_b

    if-eqz v0, :cond_6

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->q:Landroidx/lifecycle/MutableLiveData;

    goto :goto_6

    :cond_6
    const/4 v0, 0x0

    :goto_6
    const/4 v12, 0x3

    invoke-virtual {v1, v12, v0}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    goto :goto_7

    :cond_7
    const/4 v0, 0x0

    :goto_7
    invoke-static {v0}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v0

    if-eqz v30, :cond_9

    if-eqz v0, :cond_8

    const-wide/16 v12, 0x200

    goto :goto_8

    :cond_8
    const-wide/16 v12, 0x100

    :goto_8
    or-long/2addr v2, v12

    :cond_9
    if-eqz v0, :cond_a

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_9

    :cond_a
    const v0, 0x3ecccccd    # 0.4f

    :goto_9
    move/from16 v12, v19

    move/from16 v13, v20

    move/from16 v8, v21

    move/from16 v9, v22

    move/from16 v32, v23

    move/from16 v33, v24

    move/from16 v34, v25

    move/from16 v35, v26

    move/from16 v36, v27

    move/from16 v37, v28

    move/from16 v38, v29

    goto :goto_a

    :cond_b
    move/from16 v12, v19

    move/from16 v13, v20

    move/from16 v8, v21

    move/from16 v9, v22

    move/from16 v32, v23

    move/from16 v33, v24

    move/from16 v34, v25

    move/from16 v35, v26

    move/from16 v36, v27

    move/from16 v37, v28

    move/from16 v38, v29

    const/4 v0, 0x0

    goto :goto_a

    :cond_c
    const/4 v0, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    :goto_a
    const-wide/16 v21, 0xd4

    and-long v21, v2, v21

    cmp-long v21, v21, v4

    const-wide/16 v22, 0xd0

    const-wide/16 v24, 0xc4

    if-eqz v21, :cond_13

    and-long v26, v2, v24

    cmp-long v21, v26, v4

    if-eqz v21, :cond_f

    if-eqz v6, :cond_d

    iget-object v10, v6, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->F:Landroidx/lifecycle/MutableLiveData;

    goto :goto_b

    :cond_d
    const/4 v10, 0x0

    :goto_b
    const/4 v11, 0x2

    invoke-virtual {v1, v11, v10}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v10, :cond_e

    invoke-virtual {v10}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Float;

    goto :goto_c

    :cond_e
    const/4 v10, 0x0

    :goto_c
    invoke-static {v10}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v10

    move/from16 v16, v10

    goto :goto_d

    :cond_f
    const/16 v16, 0x0

    :goto_d
    and-long v10, v2, v22

    cmp-long v10, v10, v4

    if-eqz v10, :cond_12

    if-eqz v6, :cond_10

    iget-object v6, v6, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;->H:Landroidx/lifecycle/MutableLiveData;

    goto :goto_e

    :cond_10
    const/4 v6, 0x0

    :goto_e
    const/4 v10, 0x4

    invoke-virtual {v1, v10, v6}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v6, :cond_11

    invoke-virtual {v6}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    move-object/from16 v18, v6

    goto :goto_f

    :cond_11
    const/16 v18, 0x0

    :goto_f
    invoke-static/range {v18 .. v18}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Integer;)I

    move-result v6

    move/from16 v17, v6

    goto :goto_10

    :cond_12
    const/16 v17, 0x0

    :goto_10
    move/from16 v6, v16

    move/from16 v10, v17

    const-wide/16 v16, 0xa2

    goto :goto_11

    :cond_13
    move-wide/from16 v16, v10

    const/4 v6, 0x0

    const/4 v10, 0x0

    :goto_11
    and-long v16, v2, v16

    cmp-long v11, v16, v4

    if-eqz v11, :cond_15

    iget-object v11, v1, Lrb/i;->e:Landroid/widget/LinearLayout;

    invoke-static {v11, v9}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutWidth(Landroid/view/View;I)V

    iget-object v9, v1, Lrb/i;->e:Landroid/widget/LinearLayout;

    const-string v11, "view"

    invoke-static {v9, v11}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    if-eqz v11, :cond_14

    check-cast v11, Landroid/widget/FrameLayout$LayoutParams;

    move/from16 v4, v37

    iput v4, v11, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {v9, v11}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v4, v1, Lrb/i;->e:Landroid/widget/LinearLayout;

    move/from16 v5, v35

    invoke-static {v4, v5}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    iget-object v4, v1, Lrb/i;->e:Landroid/widget/LinearLayout;

    move/from16 v5, v36

    invoke-static {v4, v5}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v4, v1, Lrb/i;->h:Landroid/widget/LinearLayout;

    invoke-static {v4, v14}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutHeight(Landroid/view/View;I)V

    iget-object v4, v1, Lrb/i;->h:Landroid/widget/LinearLayout;

    invoke-static {v4, v15}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v4, v1, Lrb/i;->h:Landroid/widget/LinearLayout;

    move/from16 v5, v38

    invoke-static {v4, v5}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginBottom(Landroid/view/View;I)V

    iget-object v4, v1, Lrb/i;->i:Landroid/widget/Button;

    move/from16 v5, v33

    int-to-float v5, v5

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v4, v1, Lrb/i;->i:Landroid/widget/Button;

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v4, v1, Lrb/i;->j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    int-to-float v9, v12

    invoke-static {v4, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    iget-object v4, v1, Lrb/i;->j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    move/from16 v9, v32

    int-to-float v9, v9

    invoke-static {v4, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v4, v1, Lrb/i;->j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    int-to-float v9, v13

    invoke-static {v4, v9}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v4, v1, Lrb/i;->k:Landroid/widget/Button;

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingLeft(Landroid/view/View;F)V

    iget-object v4, v1, Lrb/i;->k:Landroid/widget/Button;

    invoke-static {v4, v5}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingRight(Landroid/view/View;F)V

    iget-object v4, v1, Lrb/i;->l:Landroid/widget/LinearLayout;

    move/from16 v5, v34

    invoke-static {v4, v5}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginTop(Landroid/view/View;I)V

    iget-object v4, v1, Lrb/i;->l:Landroid/widget/LinearLayout;

    invoke-static {v4, v8}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginStart(Landroid/view/View;I)V

    goto :goto_12

    :cond_14
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_15
    :goto_12
    const-wide/16 v4, 0x80

    and-long/2addr v4, v2

    const-wide/16 v8, 0x0

    cmp-long v4, v4, v8

    if-eqz v4, :cond_16

    iget-object v4, v1, Lrb/i;->i:Landroid/widget/Button;

    iget-object v5, v1, Lrb/j;->q:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v4, v1, Lrb/i;->k:Landroid/widget/Button;

    iget-object v5, v1, Lrb/j;->p:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_16
    and-long v4, v2, v24

    cmp-long v4, v4, v8

    const/16 v5, 0xb

    if-eqz v4, :cond_17

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    if-lt v4, v5, :cond_17

    iget-object v4, v1, Lrb/i;->j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    invoke-virtual {v4, v6}, Landroid/view/View;->setAlpha(F)V

    :cond_17
    and-long v11, v2, v22

    cmp-long v4, v11, v8

    if-eqz v4, :cond_18

    iget-object v4, v1, Lrb/i;->j:Lcom/honeyspace/ui/honeypots/homescreen/screengrid/ScreenGridPanel;

    invoke-virtual {v4, v10}, Landroid/view/View;->setVisibility(I)V

    :cond_18
    const-wide/16 v10, 0xa1

    and-long/2addr v10, v2

    cmp-long v4, v10, v8

    if-eqz v4, :cond_19

    iget-object v4, v1, Lrb/i;->k:Landroid/widget/Button;

    invoke-virtual {v4, v7}, Landroid/view/View;->setEnabled(Z)V

    :cond_19
    const-wide/16 v6, 0xa8

    and-long/2addr v2, v6

    cmp-long v2, v2, v8

    if-eqz v2, :cond_1a

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v2

    if-lt v2, v5, :cond_1a

    iget-object v1, v1, Lrb/i;->k:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_1a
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
    iget-wide v0, p0, Lrb/j;->r:J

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

    const-wide/16 v0, 0x80

    :try_start_0
    iput-wide v0, p0, Lrb/j;->r:J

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

    if-eqz p1, :cond_8

    if-eq p1, v1, :cond_6

    const/4 v2, 0x2

    if-eq p1, v2, :cond_4

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-eq p1, v2, :cond_0

    return v0

    :cond_0
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lrb/j;->r:J

    const-wide/16 v2, 0x10

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/j;->r:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lrb/j;->r:J

    const-wide/16 v2, 0x8

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/j;->r:J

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
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_5

    monitor-enter p0

    :try_start_2
    iget-wide p1, p0, Lrb/j;->r:J

    const-wide/16 v2, 0x4

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/j;->r:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_7

    monitor-enter p0

    :try_start_3
    iget-wide p1, p0, Lrb/j;->r:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/j;->r:J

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

    :cond_8
    check-cast p2, Landroidx/lifecycle/LiveData;

    if-nez p3, :cond_9

    monitor-enter p0

    :try_start_4
    iget-wide p1, p0, Lrb/j;->r:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/j;->r:J

    monitor-exit p0

    move v0, v1

    goto :goto_4

    :catchall_4
    move-exception p1

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    throw p1

    :cond_9
    :goto_4
    return v0
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x1d

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    invoke-virtual {p0, p2}, Lrb/j;->c(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x41

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;

    invoke-virtual {p0, p2}, Lrb/j;->d(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomescreenViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
