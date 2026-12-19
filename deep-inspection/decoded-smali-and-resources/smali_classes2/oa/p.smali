.class public final Loa/p;
.super Loa/o;
.source "SourceFile"

# interfaces
.implements Lqa/a;


# instance fields
.field public final k:Landroid/widget/LinearLayout;

.field public final l:Lcom/google/android/material/datepicker/s;

.field public m:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v3, v0, v2

    check-cast v3, Landroid/widget/TextView;

    invoke-direct {p0, p1, p2, v3}, Loa/o;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/TextView;)V

    const-wide/16 v3, -0x1

    iput-wide v3, p0, Loa/p;->m:J

    iget-object p1, p0, Loa/o;->e:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 p1, 0x0

    aget-object p1, v0, p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Loa/p;->k:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v2, v2, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Loa/p;->l:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Loa/p;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final _internalCallbackOnClick(ILandroid/view/View;)V
    .locals 21

    move-object/from16 v0, p0

    iget-object v1, v0, Loa/o;->i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    iget-object v0, v0, Loa/o;->h:Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-eqz v4, :cond_d

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v4, "gridName"

    invoke-static {v0, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->e()Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "x"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v0

    :goto_1
    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->n:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v4, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    iget-object v4, v1, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->p:Landroidx/lifecycle/MutableLiveData;

    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->d()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    xor-int/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    invoke-static {v1}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lta/o;

    const/4 v2, 0x0

    invoke-direct {v8, v1, v3, v2}, Lta/o;-><init>(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v11, v1, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->m:Lcom/honeyspace/common/log/SALogging;

    iget-object v12, v1, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->e:Landroid/content/Context;

    const-string v13, "704"

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_3

    :sswitch_0
    const-string v1, "10x6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_3

    :cond_2
    const-string v0, "7051"

    goto/16 :goto_2

    :sswitch_1
    const-string v1, "10x5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto/16 :goto_3

    :cond_3
    const-string v0, "7045"

    goto/16 :goto_2

    :sswitch_2
    const-string v1, "8x6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto/16 :goto_3

    :cond_4
    const-string v0, "7044"

    goto/16 :goto_2

    :sswitch_3
    const-string v1, "8x5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto/16 :goto_3

    :cond_5
    const-string v0, "7043"

    goto :goto_2

    :sswitch_4
    const-string v1, "6x6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_3

    :cond_6
    const-string v0, "7036"

    goto :goto_2

    :sswitch_5
    const-string v1, "6x5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_3

    :cond_7
    const-string v0, "7035"

    goto :goto_2

    :sswitch_6
    const-string v1, "5x6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_3

    :cond_8
    const-string v0, "7022"

    goto :goto_2

    :sswitch_7
    const-string v1, "5x5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_3

    :cond_9
    const-string v0, "7033"

    goto :goto_2

    :sswitch_8
    const-string v1, "4x6"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_3

    :cond_a
    const-string v0, "7021"

    goto :goto_2

    :sswitch_9
    const-string v1, "4x5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_3

    :cond_b
    const-string v0, "7032"

    goto :goto_2

    :sswitch_a
    const-string v1, "3x5"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_3

    :cond_c
    const-string v0, "7042"

    :goto_2
    move-object v14, v0

    goto :goto_4

    :goto_3
    const-string v0, ""

    goto :goto_2

    :goto_4
    const-wide/16 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x38

    const/16 v20, 0x0

    invoke-static/range {v11 .. v20}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_d
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xce30 -> :sswitch_a
        0xd1f1 -> :sswitch_9
        0xd1f2 -> :sswitch_8
        0xd5b2 -> :sswitch_7
        0xd5b3 -> :sswitch_6
        0xd973 -> :sswitch_5
        0xd974 -> :sswitch_4
        0xe0f5 -> :sswitch_3
        0xe0f6 -> :sswitch_2
        0x17091c -> :sswitch_1
        0x17091d -> :sswitch_0
    .end sparse-switch
.end method

.method public final c(Ljava/lang/String;)V
    .locals 4

    iput-object p1, p0, Loa/o;->h:Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Loa/p;->m:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Loa/p;->m:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x7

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

.method public final d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;)V
    .locals 4

    iput-object p1, p0, Loa/o;->i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Loa/p;->m:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Loa/p;->m:J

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
    .locals 15

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Loa/p;->m:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Loa/p;->m:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v4, p0, Loa/o;->i:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;

    iget-object v5, p0, Loa/o;->h:Ljava/lang/String;

    const-wide/16 v6, 0xf

    and-long/2addr v6, v0

    cmp-long v6, v6, v2

    const/4 v7, 0x0

    const-wide/16 v8, 0xa

    const-wide/16 v10, 0x20

    if-eqz v6, :cond_a

    if-eqz v4, :cond_0

    iget-object v12, v4, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->o:Landroidx/lifecycle/MutableLiveData;

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_0
    invoke-virtual {p0, v7, v12}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v12, :cond_1

    invoke-virtual {v12}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 v12, 0x0

    :goto_1
    if-eqz v5, :cond_2

    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    :cond_2
    if-eqz v6, :cond_4

    if-eqz v7, :cond_3

    or-long/2addr v0, v10

    const-wide/16 v12, 0x80

    or-long/2addr v0, v12

    const-wide/16 v12, 0x200

    goto :goto_2

    :cond_3
    const-wide/16 v12, 0x10

    or-long/2addr v0, v12

    const-wide/16 v12, 0x40

    or-long/2addr v0, v12

    const-wide/16 v12, 0x100

    :goto_2
    or-long/2addr v0, v12

    :cond_4
    if-eqz v7, :cond_5

    const/high16 v6, 0x3f800000    # 1.0f

    goto :goto_3

    :cond_5
    const/high16 v6, 0x3f000000    # 0.5f

    :goto_3
    if-eqz v7, :cond_6

    iget-object v12, p0, Loa/o;->e:Landroid/widget/TextView;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    const v13, 0x7f080135

    invoke-static {v12, v13}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    goto :goto_4

    :cond_6
    const/4 v12, 0x0

    :goto_4
    and-long v13, v0, v8

    cmp-long v13, v13, v2

    if-eqz v13, :cond_9

    if-eqz v4, :cond_7

    iget-object v13, v4, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->r:Lta/l;

    goto :goto_5

    :cond_7
    const/4 v13, 0x0

    :goto_5
    if-eqz v13, :cond_8

    iget-object v13, v13, Lta/l;->g:Lta/k;

    goto :goto_6

    :cond_8
    const/4 v13, 0x0

    :goto_6
    if-eqz v13, :cond_9

    invoke-virtual {v13}, Lta/k;->i()I

    move-result v13

    goto :goto_7

    :cond_9
    const/4 v13, 0x0

    goto :goto_7

    :cond_a
    const/4 v6, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v7, 0x0

    :goto_7
    and-long/2addr v10, v0

    cmp-long v10, v10, v2

    if-eqz v10, :cond_c

    if-eqz v4, :cond_b

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;->v:Ljava/lang/String;

    goto :goto_8

    :cond_b
    const/4 v4, 0x0

    :goto_8
    invoke-static {v5, v4}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_9

    :cond_c
    const/4 v4, 0x0

    :goto_9
    const-wide/16 v10, 0xf

    and-long/2addr v10, v0

    cmp-long v10, v10, v2

    if-eqz v10, :cond_d

    if-eqz v7, :cond_e

    move-object v5, v4

    goto :goto_a

    :cond_d
    const/4 v5, 0x0

    :cond_e
    :goto_a
    and-long/2addr v8, v0

    cmp-long v4, v8, v2

    if-eqz v4, :cond_f

    iget-object v4, p0, Loa/o;->e:Landroid/widget/TextView;

    int-to-float v8, v13

    invoke-static {v4, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v4, p0, Loa/o;->e:Landroid/widget/TextView;

    invoke-static {v4, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_f
    if-eqz v10, :cond_12

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    const/16 v8, 0xb

    if-lt v4, v8, :cond_10

    iget-object v4, p0, Loa/o;->e:Landroid/widget/TextView;

    invoke-virtual {v4, v6}, Landroid/view/View;->setAlpha(F)V

    :cond_10
    iget-object v4, p0, Loa/o;->e:Landroid/widget/TextView;

    invoke-static {v4, v12}, Landroidx/databinding/adapters/ViewBindingAdapter;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    iget-object v4, p0, Loa/o;->e:Landroid/widget/TextView;

    const-string v6, "textView"

    invoke-static {v4, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v7, :cond_11

    const v6, 0x7f14022b

    goto :goto_b

    :cond_11
    const v6, 0x7f14022a

    :goto_b
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextAppearance(I)V

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    const/4 v6, 0x4

    if-lt v4, v6, :cond_12

    iget-object v4, p0, Loa/o;->e:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_12
    const-wide/16 v4, 0x8

    and-long/2addr v0, v4

    cmp-long v0, v0, v2

    if-eqz v0, :cond_13

    iget-object v0, p0, Loa/p;->k:Landroid/widget/LinearLayout;

    iget-object p0, p0, Loa/p;->l:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_13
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
    iget-wide v0, p0, Loa/p;->m:J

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
    iput-wide v0, p0, Loa/p;->m:J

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
    iget-wide p1, p0, Loa/p;->m:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Loa/p;->m:J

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

    invoke-virtual {p0, p2}, Loa/p;->d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/ScreenGridViewModel;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x7

    if-ne v0, p1, :cond_1

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Loa/p;->c(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
