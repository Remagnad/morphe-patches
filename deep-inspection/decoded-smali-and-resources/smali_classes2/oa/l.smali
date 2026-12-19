.class public final Loa/l;
.super Loa/k;
.source "SourceFile"

# interfaces
.implements Lqa/c;
.implements Lqa/b;


# static fields
.field public static final n:Landroid/util/SparseIntArray;


# instance fields
.field public final k:Lf/o;

.field public final l:Lf/o;

.field public m:J


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    sput-object v0, Loa/l;->n:Landroid/util/SparseIntArray;

    const v1, 0x7f0a01c9

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01cb

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    const v1, 0x7f0a01ca

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method

.method public constructor <init>(Landroidx/databinding/DataBindingComponent;Landroid/view/View;)V
    .locals 5

    sget-object v0, Loa/l;->n:Landroid/util/SparseIntArray;

    const/4 v1, 0x4

    const/4 v2, 0x0

    invoke-static {p1, p2, v1, v2, v0}, Landroidx/databinding/ViewDataBinding;->mapBindings(Landroidx/databinding/DataBindingComponent;Landroid/view/View;ILandroidx/databinding/ViewDataBinding$IncludedLayouts;Landroid/util/SparseIntArray;)[Ljava/lang/Object;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v1, v0, v1

    check-cast v1, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

    const/4 v3, 0x1

    aget-object v4, v0, v3

    check-cast v4, Landroid/widget/ImageView;

    const/4 v4, 0x3

    aget-object v4, v0, v4

    check-cast v4, Landroid/view/View;

    const/4 v4, 0x2

    aget-object v0, v0, v4

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-direct {p0, p1, p2, v1}, Loa/k;-><init>(Ljava/lang/Object;Landroid/view/View;Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;)V

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Loa/l;->m:J

    iget-object p1, p0, Loa/k;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

    invoke-virtual {p1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Landroidx/databinding/ViewDataBinding;->setRootTag(Landroid/view/View;)V

    new-instance p1, Lf/o;

    invoke-direct {p1, v3, p0}, Lf/o;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Loa/l;->k:Lf/o;

    new-instance p1, Lf/o;

    invoke-direct {p1, v4, p0}, Lf/o;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Loa/l;->l:Lf/o;

    invoke-virtual {p0}, Loa/l;->invalidateAll()V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .locals 2

    iget-object v0, p0, Loa/k;->i:Lpa/a;

    iget-object p0, p0, Loa/k;->h:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    invoke-virtual {p0, v0, p1}, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->d(Lpa/a;I)V

    :cond_1
    return-void
.end method

.method public final b(Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;)V
    .locals 7

    iget-object p0, p0, Loa/k;->h:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lta/e;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Lta/e;-><init>(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;Lcom/honeyspace/sdk/source/entity/AddToHomeSharedEventData;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_1
    return-void
.end method

.method public final c(Lpa/a;)V
    .locals 4

    iput-object p1, p0, Loa/k;->i:Lpa/a;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Loa/l;->m:J

    const-wide/16 v2, 0x2

    or-long/2addr v0, v2

    iput-wide v0, p0, Loa/l;->m:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 p1, 0x1b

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

.method public final d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V
    .locals 4

    iput-object p1, p0, Loa/k;->h:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    monitor-enter p0

    :try_start_0
    iget-wide v0, p0, Loa/l;->m:J

    const-wide/16 v2, 0x4

    or-long/2addr v0, v2

    iput-wide v0, p0, Loa/l;->m:J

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
    iget-wide v0, p0, Loa/l;->m:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Loa/l;->m:J

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v4, p0, Loa/k;->h:Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    const-wide/16 v5, 0xd

    and-long v7, v0, v5

    cmp-long v7, v7, v2

    const-wide/16 v8, 0x10

    const/4 v10, 0x0

    const/4 v11, 0x0

    if-eqz v7, :cond_2

    if-eqz v4, :cond_0

    iget-object v12, v4, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->J:Lpa/d;

    if-eqz v12, :cond_0

    iget-boolean v12, v12, Lpa/d;->e:Z

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    goto :goto_0

    :cond_0
    move-object v12, v11

    :goto_0
    invoke-static {v12}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Boolean;)Z

    move-result v12

    if-eqz v7, :cond_3

    if-eqz v12, :cond_1

    const-wide/16 v13, 0x20

    or-long/2addr v0, v13

    goto :goto_1

    :cond_1
    or-long/2addr v0, v8

    goto :goto_1

    :cond_2
    move v12, v10

    :cond_3
    :goto_1
    and-long v7, v0, v8

    cmp-long v7, v7, v2

    const/4 v8, 0x0

    if-eqz v7, :cond_6

    if-eqz v4, :cond_4

    iget-object v4, v4, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;->x:Landroidx/lifecycle/MutableLiveData;

    goto :goto_2

    :cond_4
    move-object v4, v11

    :goto_2
    invoke-virtual {p0, v10, v4}, Landroidx/databinding/ViewDataBinding;->updateLiveDataRegistration(ILandroidx/lifecycle/LiveData;)Z

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Ljava/lang/Float;

    :cond_5
    invoke-static {v11}, Landroidx/databinding/ViewDataBinding;->safeUnbox(Ljava/lang/Float;)F

    move-result v4

    goto :goto_3

    :cond_6
    move v4, v8

    :goto_3
    and-long/2addr v5, v0

    cmp-long v5, v5, v2

    if-eqz v5, :cond_8

    if-eqz v12, :cond_7

    goto :goto_4

    :cond_7
    move v8, v4

    :cond_8
    :goto_4
    if-eqz v5, :cond_9

    invoke-static {}, Landroidx/databinding/ViewDataBinding;->getBuildSdkInt()I

    move-result v4

    const/16 v5, 0xb

    if-lt v4, v5, :cond_9

    iget-object v4, p0, Loa/k;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

    invoke-virtual {v4, v8}, Landroid/view/View;->setAlpha(F)V

    :cond_9
    const-wide/16 v4, 0x8

    and-long/2addr v0, v4

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a

    iget-object v0, p0, Loa/k;->e:Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;

    iget-object v1, p0, Loa/l;->k:Lf/o;

    iget-object p0, p0, Loa/l;->l:Lf/o;

    const-string v2, "view"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "onDrop"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "onDragHold"

    invoke-static {p0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v2, Lra/k0;

    invoke-direct {v2, v1, p0}, Lra/k0;-><init>(Lf/o;Lf/o;)V

    invoke-virtual {v0, v2}, Lcom/honeyspace/ui/honeypots/appscreen/presentation/DragGuide;->setDragGuideDragListener(Lra/i0;)V

    :cond_a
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
    iget-wide v0, p0, Loa/l;->m:J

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
    iput-wide v0, p0, Loa/l;->m:J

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
    iget-wide p1, p0, Loa/l;->m:J

    const-wide/16 v0, 0x1

    or-long/2addr p1, v0

    iput-wide p1, p0, Loa/l;->m:J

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

    const/16 v0, 0x1b

    if-ne v0, p1, :cond_0

    check-cast p2, Lpa/a;

    invoke-virtual {p0, p2}, Loa/l;->c(Lpa/a;)V

    goto :goto_0

    :cond_0
    const/16 v0, 0x43

    if-ne v0, p1, :cond_1

    check-cast p2, Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;

    invoke-virtual {p0, p2}, Loa/l;->d(Lcom/honeyspace/ui/honeypots/appscreen/viewmodel/AppscreenViewModel;)V

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method
