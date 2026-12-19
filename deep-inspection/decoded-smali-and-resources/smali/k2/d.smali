.class public final Lk2/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lk2/d;->e:I

    iput-object p2, p0, Lk2/d;->h:Ljava/lang/Object;

    iput-object p3, p0, Lk2/d;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/drawable/Drawable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lk2/d;->e:I

    iget-object v2, p0, Lk2/d;->i:Ljava/lang/Object;

    iget-object p0, p0, Lk2/d;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v3, Lk2/c;

    check-cast p0, Landroid/widget/ImageView;

    check-cast v2, Lcom/facebook/shimmer/ShimmerFrameLayout;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v2, v4}, Lk2/c;-><init>(Landroid/widget/ImageView;Landroid/graphics/drawable/Drawable;Lcom/facebook/shimmer/ShimmerFrameLayout;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, p2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0

    :goto_0
    check-cast v2, Landroidx/picker/features/observable/e;

    sget-object v1, Ll2/b;->i:[Lbn/o;

    const/4 v3, 0x0

    aget-object v1, v1, v3

    invoke-interface {v2, v1, p1}, Landroidx/picker/features/observable/b;->b(Lbn/o;Ljava/lang/Object;)V

    check-cast p0, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    sget-object p2, Lmm/n;->a:Lmm/n;

    iget v0, p0, Lk2/d;->e:I

    iget-object v1, p0, Lk2/d;->i:Ljava/lang/Object;

    iget-object p0, p0, Lk2/d;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    :pswitch_0
    check-cast p0, Lue/o;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "collect getAllTaskLockData = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v2, v0, [Lmm/f;

    const/4 v3, 0x0

    invoke-static {v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Lmm/f;

    invoke-direct {v6, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v6, v2, v3

    new-instance v4, Landroidx/collection/b;

    invoke-direct {v4, v0}, Landroidx/collection/b;-><init>(I)V

    aget-object v2, v2, v3

    iget-object v5, v2, Lmm/f;->e:Ljava/lang/Object;

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    invoke-virtual {v4, v5, v2}, Landroidx/collection/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lee/c;

    iget-object v5, v5, Lee/c;->a:Ljava/lang/String;

    invoke-static {v5}, Luh/a;->D(Ljava/lang/String;)Lmm/f;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lmm/f;

    iget-object v5, v2, Lmm/f;->e:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v5

    iget-object v2, v2, Lmm/f;->h:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroidx/collection/k;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    if-eqz v5, :cond_2

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    new-array v5, v0, [Ljava/lang/String;

    aput-object v2, v5, v3

    invoke-static {v5}, Luh/a;->c([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v5

    :goto_2
    invoke-virtual {v4, v6, v5}, Landroidx/collection/k;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_3
    move-object v7, v1

    check-cast v7, Lkotlinx/coroutines/CoroutineScope;

    iget-object v8, p0, Lue/o;->h:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v9, 0x0

    new-instance v10, Lue/j;

    const/4 p1, 0x0

    invoke-direct {v10, p0, v4, p1}, Lue/j;-><init>(Lue/o;Landroidx/collection/b;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object p2

    :goto_3
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lf9/c1;

    move-object v2, p0

    check-cast v2, Lkotlin/jvm/internal/z;

    iget-object v3, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v4, v1

    check-cast v4, Lsl/b;

    iget-object v4, v4, Lsl/b;->i:Ljava/lang/String;

    iget-object v0, v0, Lf9/c1;->a:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    goto :goto_4

    :cond_4
    return-object p2

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
    .end packed-switch
.end method

.method public final c(Lcom/honeyspace/common/di/HoneySpaceComponentVersion;)Lmm/n;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lk2/d;->e:I

    const-string v2, "space component updated!"

    iget-object v3, p0, Lk2/d;->i:Ljava/lang/Object;

    iget-object p0, p0, Lk2/d;->h:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    check-cast v3, Lcom/android/quickstep/RecentsActivity;

    invoke-static {v3, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/app/Activity;->recreate()V

    :goto_0
    return-object v0

    :goto_1
    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_2

    :cond_1
    check-cast v3, Lcom/sec/android/app/launcher/apppicker/AppPickerActivity;

    invoke-static {v3, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/app/Activity;->recreate()V

    :goto_2
    return-object v0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 26

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x0

    iget v5, v0, Lk2/d;->e:I

    const-string v6, "call to \'resume\' before \'invoke\' with coroutine"

    const/high16 v7, -0x80000000

    const/4 v8, 0x0

    iget-object v9, v0, Lk2/d;->i:Ljava/lang/Object;

    iget-object v10, v0, Lk2/d;->h:Ljava/lang/Object;

    const/4 v11, 0x1

    packed-switch v5, :pswitch_data_0

    move-object/from16 v19, v3

    goto/16 :goto_a

    :pswitch_0
    check-cast v1, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    invoke-virtual {v0, v1}, Lk2/d;->c(Lcom/honeyspace/common/di/HoneySpaceComponentVersion;)Lmm/n;

    return-object v3

    :pswitch_1
    instance-of v4, v2, Lpf/g;

    if-eqz v4, :cond_0

    move-object v4, v2

    check-cast v4, Lpf/g;

    iget v5, v4, Lpf/g;->h:I

    and-int v8, v5, v7

    if-eqz v8, :cond_0

    sub-int/2addr v5, v7

    iput v5, v4, Lpf/g;->h:I

    goto :goto_0

    :cond_0
    new-instance v4, Lpf/g;

    invoke-direct {v4, v0, v2}, Lpf/g;-><init>(Lk2/d;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v4, Lpf/g;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v5, v4, Lpf/g;->h:I

    if-eqz v5, :cond_2

    if-ne v5, v11, :cond_1

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast v10, Lkotlinx/coroutines/flow/FlowCollector;

    move-object v0, v1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    check-cast v9, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;->h:Lmf/b;

    check-cast v0, Ljf/q;

    invoke-virtual {v0}, Ljf/q;->n()Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    iput v11, v4, Lpf/g;->h:I

    invoke-interface {v10, v0, v4}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_3

    move-object v3, v2

    :cond_3
    :goto_1
    return-object v3

    :pswitch_2
    instance-of v4, v2, Lof/h;

    if-eqz v4, :cond_4

    move-object v4, v2

    check-cast v4, Lof/h;

    iget v5, v4, Lof/h;->h:I

    and-int v12, v5, v7

    if-eqz v12, :cond_4

    sub-int/2addr v5, v7

    iput v5, v4, Lof/h;->h:I

    goto :goto_2

    :cond_4
    new-instance v4, Lof/h;

    invoke-direct {v4, v0, v2}, Lof/h;-><init>(Lk2/d;Lkotlin/coroutines/Continuation;)V

    :goto_2
    iget-object v0, v4, Lof/h;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    iget v5, v4, Lof/h;->h:I

    if-eqz v5, :cond_6

    if-ne v5, v11, :cond_5

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast v10, Lkotlinx/coroutines/flow/FlowCollector;

    move-object v0, v1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    check-cast v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;

    iget v5, v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/DeletePageLayout;->o:F

    cmpg-float v0, v0, v5

    if-nez v0, :cond_7

    move v8, v11

    :cond_7
    xor-int/lit8 v0, v8, 0x1

    if-eqz v0, :cond_8

    iput v11, v4, Lof/h;->h:I

    invoke-interface {v10, v1, v4}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_8

    move-object v3, v2

    :cond_8
    :goto_3
    return-object v3

    :pswitch_3
    check-cast v1, Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lk2/d;->b(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v3

    :pswitch_4
    move-object v0, v1

    check-cast v0, Ljava/lang/Integer;

    check-cast v10, Lie/q1;

    if-nez v0, :cond_9

    goto :goto_4

    :cond_9
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v11, :cond_a

    move v8, v11

    :cond_a
    :goto_4
    iput-boolean v8, v10, Lie/q1;->v:Z

    iget-object v11, v10, Lie/q1;->A:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;

    if-eqz v11, :cond_b

    invoke-static {v10}, Lie/q1;->a(Lie/q1;)Z

    move-result v12

    check-cast v9, Lde/k;

    iget-object v13, v9, Lde/k;->e:Lde/a;

    const-string v0, "clearAllContainer"

    invoke-static {v13, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v14, v10, Lie/q1;->x:I

    iget-boolean v15, v10, Lie/q1;->w:Z

    iget v0, v10, Lie/q1;->y:I

    iget-object v1, v10, Lie/q1;->z:Lmm/f;

    move/from16 v16, v0

    move-object/from16 v17, v1

    invoke-virtual/range {v11 .. v17}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskListContainerView;->b(ZLde/a;IZILmm/f;)V

    return-object v3

    :cond_b
    const-string v0, "containerView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :pswitch_5
    move-object v0, v1

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    check-cast v10, Lie/n;

    iget-object v1, v10, Lie/n;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    const-string v2, "taskListViewModel"

    if-eqz v1, :cond_16

    iget-boolean v1, v1, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->c0:Z

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "scrollInitComplete: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", addComplete: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v1, "recentViewController"

    if-eqz v0, :cond_12

    iget-object v0, v10, Lie/n;->j:Lie/o;

    if-eqz v0, :cond_11

    move-object v13, v0

    check-cast v13, Lie/u;

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v13, Lie/u;->m:Lie/f;

    const-string v6, "rv"

    if-eqz v5, :cond_10

    invoke-virtual {v5}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    move v7, v8

    :goto_5
    if-ge v7, v5, :cond_d

    iget-object v12, v13, Lie/u;->m:Lie/f;

    if-eqz v12, :cond_c

    invoke-virtual {v12, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    const/4 v4, 0x0

    invoke-virtual {v12, v4}, Landroid/view/View;->setTranslationX(F)V

    invoke-virtual {v12, v4}, Landroid/view/View;->setTranslationY(F)V

    check-cast v12, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    invoke-virtual {v12}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTasks()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v4, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v4, v4, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x2

    new-array v4, v4, [I

    invoke-virtual {v12}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object v11

    invoke-virtual {v11, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredWidth()I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v12}, Landroid/view/View;->getScaleX()F

    move-result v17

    mul-float v8, v8, v17

    float-to-int v8, v8

    invoke-virtual {v11}, Landroid/view/View;->getMeasuredHeight()I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v12}, Landroid/view/View;->getScaleY()F

    move-result v17

    mul-float v11, v11, v17

    float-to-int v11, v11

    move/from16 p0, v5

    new-instance v5, Landroid/graphics/Rect;

    move-object/from16 v19, v3

    const/16 v16, 0x0

    aget v3, v4, v16

    const/16 v17, 0x1

    aget v4, v4, v17

    add-int/2addr v8, v3

    add-int/2addr v11, v4

    invoke-direct {v5, v3, v4, v8, v11}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v12}, Landroid/view/View;->getAlpha()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v12}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getTaskSceneView()Lcom/honeyspace/ui/common/taskScene/TaskSceneView;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/taskScene/TaskSceneView;->getColorFilter()F

    move-result v3

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    move/from16 v5, p0

    move-object/from16 v3, v19

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v11, 0x1

    goto/16 :goto_5

    :cond_c
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_d
    move-object/from16 v19, v3

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "sendTaskViewRect: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", key: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ", alpha: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v3, v13, Lie/u;->m:Lie/f;

    if-eqz v3, :cond_f

    invoke-static {v3}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v20

    iget-object v3, v13, Lie/u;->e:Lkotlinx/coroutines/CoroutineDispatcher;

    const/16 v22, 0x0

    new-instance v23, Lie/s;

    const/16 v18, 0x0

    move-object/from16 v12, v23

    move-object/from16 v16, v0

    move-object/from16 v17, v1

    invoke-direct/range {v12 .. v18}, Lie/s;-><init>(Lie/u;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    const/16 v24, 0x2

    const/16 v25, 0x0

    move-object/from16 v21, v3

    invoke-static/range {v20 .. v25}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, v10, Lie/n;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->m()V

    check-cast v9, Lkotlinx/coroutines/CoroutineScope;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-static {v9, v0, v1, v0}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_6

    :cond_e
    const/4 v0, 0x0

    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_f
    const/4 v0, 0x0

    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_10
    move-object v0, v4

    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_11
    move-object v0, v4

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_12
    move-object/from16 v19, v3

    move-object v0, v4

    iget-object v3, v10, Lie/n;->k:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

    if-eqz v3, :cond_15

    iget-boolean v2, v3, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->c0:Z

    if-eqz v2, :cond_14

    iget-object v2, v10, Lie/n;->j:Lie/o;

    if-eqz v2, :cond_13

    check-cast v2, Lie/u;

    invoke-virtual {v2}, Lie/u;->f()V

    goto :goto_6

    :cond_13
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_14
    const/4 v0, 0x1

    iput-boolean v0, v3, Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;->d0:Z

    :goto_6
    return-object v19

    :cond_15
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_16
    move-object v0, v4

    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :pswitch_6
    move-object/from16 v19, v3

    move-object v0, v1

    check-cast v0, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;

    check-cast v10, Lvc/i;

    iget-object v0, v10, Lvc/i;->l:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getRecent()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    check-cast v9, Lsc/j;

    iget-object v2, v9, Lsc/j;->k:Landroid/widget/FrameLayout;

    const-string v3, "recentContainer"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    invoke-virtual {v10}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->setRecentStyleData(Lkotlinx/coroutines/flow/MutableStateFlow;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;)V

    return-object v19

    :pswitch_7
    move-object/from16 v19, v3

    move-object v0, v1

    check-cast v0, Landroid/view/MotionEvent;

    check-cast v10, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "gestureTouchEventTracker touch event : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-eqz v1, :cond_18

    const/4 v2, 0x1

    if-eq v1, v2, :cond_17

    const/4 v2, 0x3

    if-eq v1, v2, :cond_17

    goto :goto_7

    :cond_17
    move-object v1, v9

    check-cast v1, Lxb/m0;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lxb/m0;->F:Z

    goto :goto_7

    :cond_18
    const/4 v2, 0x1

    move-object v1, v9

    check-cast v1, Lxb/m0;

    iput-boolean v2, v1, Lxb/m0;->F:Z

    :goto_7
    check-cast v9, Lxb/m0;

    iget-object v1, v9, Lxb/m0;->x:Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;

    if-eqz v1, :cond_19

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/honeypots/homescreen/presentation/HomeView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    return-object v19

    :cond_19
    const-string v0, "homeView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :pswitch_8
    move-object/from16 v19, v3

    move-object v0, v1

    check-cast v0, Lwh/b;

    check-cast v10, Lu9/o;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lwh/b;->getCommand()Lrh/a;

    move-result-object v1

    if-eqz v1, :cond_1a

    iget-object v1, v1, Lrh/a;->a:Ljava/lang/String;

    goto :goto_8

    :cond_1a
    const/4 v1, 0x0

    :goto_8
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "onBind: collectCommandView="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v10, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    new-instance v3, Lu9/l;

    check-cast v9, Lu9/c;

    const/4 v4, 0x0

    invoke-direct {v3, v10, v0, v9, v4}, Lu9/l;-><init>(Lu9/o;Lwh/b;Lu9/c;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, v2}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne v0, v1, :cond_1b

    move-object v3, v0

    goto :goto_9

    :cond_1b
    move-object/from16 v3, v19

    :goto_9
    return-object v3

    :pswitch_9
    move-object/from16 v19, v3

    check-cast v1, Lcom/honeyspace/common/di/HoneySpaceComponentVersion;

    invoke-virtual {v0, v1}, Lk2/d;->c(Lcom/honeyspace/common/di/HoneySpaceComponentVersion;)Lmm/n;

    return-object v19

    :pswitch_a
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1, v2}, Lk2/d;->a(Landroid/graphics/drawable/Drawable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_b
    check-cast v1, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1, v2}, Lk2/d;->a(Landroid/graphics/drawable/Drawable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :goto_a
    check-cast v1, Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lk2/d;->b(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    return-object v19

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
