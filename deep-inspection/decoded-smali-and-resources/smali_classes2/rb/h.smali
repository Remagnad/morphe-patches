.class public final Lrb/h;
.super Lrb/g;
.source "SourceFile"

# interfaces
.implements Lub/a;


# instance fields
.field public final k:Lcom/google/android/material/datepicker/s;

.field public l:J


# direct methods
.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 5

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-static {p1, p2, v0, v1, v1}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    aget-object v3, v2, v3

    check-cast v3, Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    aget-object v2, v2, v4

    check-cast v2, Landroid/widget/TextView;

    invoke-direct {p0, p1, p2, v3, v2}, Lrb/g;-><init>(Ljava/lang/Object;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lrb/h;->l:J

    iget-object p1, p0, Lrb/g;->e:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object p1, p0, Lrb/g;->h:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lcom/google/android/material/datepicker/s;

    invoke-direct {p1, v4, v0, p0}, Lcom/google/android/material/datepicker/s;-><init>(IILjava/lang/Object;)V

    iput-object p1, p0, Lrb/h;->k:Lcom/google/android/material/datepicker/s;

    invoke-virtual {p0}, Lrb/h;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final _internalCallbackOnClick(ILandroid/view/View;)V
    .locals 11

    iget-object p1, p0, Lrb/g;->i:Ljava/lang/String;

    iget-object p0, p0, Lrb/g;->j:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v2, :cond_d

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "view"

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "gridData"

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "selected grid : "

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->d()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "x"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    move-object v0, p1

    :goto_1
    iput-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->n:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lac/f;

    const/4 v0, 0x0

    invoke-direct {v6, p0, v2, v0}, Lac/f;-><init>(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;Lkotlin/jvm/internal/z;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->e:Landroid/content/Context;

    const v2, 0x7f1302b3

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->l:Lcom/honeyspace/common/log/SALogging;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->e:Landroid/content/Context;

    const-string v3, "703"

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    sparse-switch p0, :sswitch_data_0

    goto/16 :goto_3

    :sswitch_0
    const-string p0, "10x6"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_3

    :cond_2
    const-string p0, "7041"

    goto/16 :goto_2

    :sswitch_1
    const-string p0, "10x5"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_3

    :cond_3
    const-string p0, "7040"

    goto/16 :goto_2

    :sswitch_2
    const-string p0, "8x6"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_3

    :cond_4
    const-string p0, "7039"

    goto/16 :goto_2

    :sswitch_3
    const-string p0, "8x5"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_3

    :cond_5
    const-string p0, "7038"

    goto :goto_2

    :sswitch_4
    const-string p0, "6x5"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_3

    :cond_6
    const-string p0, "7029"

    goto :goto_2

    :sswitch_5
    const-string p0, "5x6"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_3

    :cond_7
    const-string p0, "7027"

    goto :goto_2

    :sswitch_6
    const-string p0, "5x5"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_3

    :cond_8
    const-string p0, "7018"

    goto :goto_2

    :sswitch_7
    const-string p0, "4x6"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_3

    :cond_9
    const-string p0, "7017"

    goto :goto_2

    :sswitch_8
    const-string p0, "4x5"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto :goto_3

    :cond_a
    const-string p0, "7016"

    goto :goto_2

    :sswitch_9
    const-string p0, "4x4"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_3

    :cond_b
    const-string p0, "7028"

    goto :goto_2

    :sswitch_a
    const-string p0, "3x5"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto :goto_3

    :cond_c
    const-string p0, "7037"

    :goto_2
    move-object v4, p0

    goto :goto_4

    :goto_3
    const-string p0, ""

    goto :goto_2

    :goto_4
    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v10, 0x0

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_d
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0xce30 -> :sswitch_a
        0xd1f0 -> :sswitch_9
        0xd1f1 -> :sswitch_8
        0xd1f2 -> :sswitch_7
        0xd5b2 -> :sswitch_6
        0xd5b3 -> :sswitch_5
        0xd973 -> :sswitch_4
        0xe0f5 -> :sswitch_3
        0xe0f6 -> :sswitch_2
        0x17091c -> :sswitch_1
        0x17091d -> :sswitch_0
    .end sparse-switch
.end method

.method public final c(Ljava/lang/String;)V
    .locals 4

    iput-object p1, p0, Lrb/g;->i:Ljava/lang/String;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrb/h;->l:J

    const-wide/16 v2, 0x8

    or-long/2addr v0, v2

    iput-wide v0, p0, Lrb/h;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x6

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

.method public final d(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V
    .locals 4

    iput-object p1, p0, Lrb/g;->j:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Lrb/h;->l:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Lrb/h;->l:J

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

.method public final executeBindings()V
    .locals 18

    move-object/from16 v1, p0

    monitor-enter p0

    :try_start_0
    iget-wide v2, v1, Lrb/h;->l:J

    const-wide/16 v4, 0x0

    iput-wide v4, v1, Lrb/h;->l:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, v1, Lrb/g;->j:Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    iget-object v6, v1, Lrb/g;->i:Ljava/lang/String;

    const-wide/16 v7, 0x1f

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    const-wide/16 v8, 0x15

    const-wide/16 v10, 0x1e

    const/4 v12, 0x0

    const/4 v13, 0x0

    if-eqz v7, :cond_4

    and-long v14, v2, v8

    cmp-long v7, v14, v4

    if-eqz v7, :cond_2

    if-eqz v0, :cond_0

    iget-object v7, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->t:Lkotlinx/coroutines/flow/StateFlow;

    goto :goto_0

    :cond_0
    move-object v7, v13

    :goto_0
    invoke-static {v1, v12, v7}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v7, :cond_1

    invoke-interface {v7}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lyb/f;

    goto :goto_1

    :cond_1
    move-object v7, v13

    :goto_1
    if-eqz v7, :cond_2

    invoke-virtual {v7}, Lyb/f;->k()I

    move-result v14

    invoke-virtual {v7}, Lyb/f;->j()I

    move-result v7

    goto :goto_2

    :cond_2
    move v7, v12

    move v14, v7

    :goto_2
    and-long v15, v2, v10

    cmp-long v15, v15, v4

    if-eqz v15, :cond_5

    if-eqz v0, :cond_3

    iget-object v0, v0, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    goto :goto_3

    :cond_3
    move-object v0, v13

    :goto_3
    const/4 v15, 0x1

    invoke-static {v1, v15, v0}, Landroidx/databinding/ViewDataBindingKtx;->updateStateFlowRegistration(Landroidx/databinding/ViewDataBinding;ILkotlinx/coroutines/flow/Flow;)Z

    if-eqz v0, :cond_5

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_4

    :cond_4
    move v7, v12

    move v14, v7

    :cond_5
    move-object v0, v13

    :goto_4
    and-long v15, v2, v10

    cmp-long v15, v15, v4

    if-eqz v15, :cond_c

    if-eqz v6, :cond_6

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    :cond_6
    if-eqz v15, :cond_8

    if-eqz v12, :cond_7

    const-wide/16 v15, 0x40

    or-long/2addr v2, v15

    const-wide/16 v15, 0x100

    or-long/2addr v2, v15

    const-wide/16 v15, 0x400

    goto :goto_5

    :cond_7
    const-wide/16 v15, 0x20

    or-long/2addr v2, v15

    const-wide/16 v15, 0x80

    or-long/2addr v2, v15

    const-wide/16 v15, 0x200

    :goto_5
    or-long/2addr v2, v15

    :cond_8
    if-eqz v12, :cond_9

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_9
    const v0, 0x3f333333    # 0.7f

    :goto_6
    if-eqz v12, :cond_a

    iget-object v6, v1, Lrb/g;->h:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const v13, 0x7f080135

    invoke-static {v6, v13}, Lk9/c;->E(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    :cond_a
    iget-object v6, v1, Lrb/g;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v6}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    if-eqz v12, :cond_b

    const v15, 0x7f1302b3

    goto :goto_7

    :cond_b
    const v15, 0x7f1301ba

    :goto_7
    invoke-virtual {v6, v15}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v17, v13

    move-object v13, v6

    move-object/from16 v6, v17

    goto :goto_8

    :cond_c
    const/4 v0, 0x0

    move-object v6, v13

    :goto_8
    and-long/2addr v8, v2

    cmp-long v8, v8, v4

    if-eqz v8, :cond_d

    iget-object v8, v1, Lrb/g;->e:Landroid/widget/LinearLayout;

    invoke-static {v8, v7}, Lcom/honeyspace/ui/common/BindingAdapters;->setLayoutMarginHorizontal(Landroid/view/View;I)V

    iget-object v7, v1, Lrb/g;->h:Landroid/widget/TextView;

    int-to-float v8, v14

    invoke-static {v7, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingTop(Landroid/view/View;F)V

    iget-object v7, v1, Lrb/g;->h:Landroid/widget/TextView;

    invoke-static {v7, v8}, Landroidx/databinding/adapters/ViewBindingAdapter;->setPaddingBottom(Landroid/view/View;F)V

    :cond_d
    const-wide/16 v7, 0x10

    and-long/2addr v7, v2

    cmp-long v7, v7, v4

    if-eqz v7, :cond_e

    iget-object v7, v1, Lrb/g;->e:Landroid/widget/LinearLayout;

    iget-object v8, v1, Lrb/h;->k:Lcom/google/android/material/datepicker/s;

    invoke-virtual {v7, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e
    and-long/2addr v2, v10

    cmp-long v2, v2, v4

    if-eqz v2, :cond_12

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v2

    const/16 v3, 0x1e

    if-lt v2, v3, :cond_f

    iget-object v2, v1, Lrb/g;->e:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v13}, Landroid/view/View;->setStateDescription(Ljava/lang/CharSequence;)V

    :cond_f
    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v2

    const/16 v3, 0xb

    if-lt v2, v3, :cond_10

    iget-object v2, v1, Lrb/g;->h:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/view/View;->setAlpha(F)V

    :cond_10
    iget-object v0, v1, Lrb/g;->h:Landroid/widget/TextView;

    invoke-static {v0, v6}, Landroidx/databinding/adapters/ViewBindingAdapter;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v1, Lrb/g;->h:Landroid/widget/TextView;

    const-string v1, "textView"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    if-eqz v12, :cond_11

    const v1, 0x7f14022b

    goto :goto_9

    :cond_11
    const v1, 0x7f14022a

    :goto_9
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextAppearance(I)V

    :cond_12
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
    iget-wide v0, p0, Lrb/h;->l:J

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

    const-wide/16 v0, 0x10

    :try_start_0
    iput-wide v0, p0, Lrb/h;->l:J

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

    if-eqz p1, :cond_2

    if-eq p1, v1, :cond_0

    return v0

    :cond_0
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_1

    monitor-enter p0

    :try_start_0
    iget-wide p1, p0, Lrb/h;->l:J

    const-wide/16 v2, 0x2

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/h;->l:J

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
    check-cast p2, Lkotlinx/coroutines/flow/StateFlow;

    if-nez p3, :cond_3

    monitor-enter p0

    :try_start_1
    iget-wide p1, p0, Lrb/h;->l:J

    const-wide/16 v2, 0x1

    or-long/2addr p1, v2

    iput-wide p1, p0, Lrb/h;->l:J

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
.end method

.method public final setVariable(ILjava/lang/Object;)Z
    .locals 1

    const/16 v0, 0x1d

    if-ne v0, p1, :cond_0

    check-cast p2, Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;

    invoke-virtual {p0, p2}, Lrb/h;->d(Lcom/honeyspace/ui/honeypots/homescreen/viewmodel/HomeGridViewModel;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x6

    if-ne v0, p1, :cond_1

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p2}, Lrb/h;->c(Ljava/lang/String;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
