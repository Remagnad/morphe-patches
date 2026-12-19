.class public final Lxd/y;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lxd/r0;


# direct methods
.method public constructor <init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lxd/y;->h:Lxd/r0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lxd/y;

    iget-object p0, p0, Lxd/y;->h:Lxd/r0;

    invoke-direct {v0, p0, p2}, Lxd/y;-><init>(Lxd/r0;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lxd/y;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lxd/y;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lxd/y;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lxd/y;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 19

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lxd/y;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;

    iget-object v0, v0, Lxd/y;->h:Lxd/r0;

    iget-object v3, v0, Lxd/r0;->J:Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;

    const/4 v0, 0x0

    if-eqz v3, :cond_10

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->getId()I

    move-result v7

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->getDistanceX()I

    move-result v4

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->getDistanceY()I

    move-result v5

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->getDuration()J

    move-result-wide v8

    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->x:Lhc/c;

    invoke-virtual {v1}, Lhc/c;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    const/4 v2, 0x0

    const-string v6, "dataBinding"

    const/4 v10, 0x1

    if-ne v1, v10, :cond_1

    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->v:Lud/a;

    if-eqz v1, :cond_0

    iget-object v1, v1, Lud/a;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->v:Lud/a;

    if-eqz v1, :cond_f

    mul-int/lit8 v6, v7, 0x2

    iget-object v1, v1, Lud/a;->j:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    :goto_0
    move-object v6, v1

    iget v1, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->p:I

    if-eq v1, v10, :cond_d

    int-to-double v11, v4

    int-to-double v13, v5

    const-wide/16 v15, 0x0

    cmpg-double v17, v11, v15

    if-nez v17, :cond_2

    move/from16 v18, v10

    goto :goto_1

    :cond_2
    move/from16 v18, v2

    :goto_1
    const/4 v2, 0x2

    if-nez v18, :cond_5

    cmpg-double v18, v13, v15

    if-nez v18, :cond_3

    move/from16 v18, v10

    goto :goto_2

    :cond_3
    const/16 v18, 0x0

    :goto_2
    if-nez v18, :cond_5

    if-ne v1, v2, :cond_4

    const-wide/high16 v15, 0x4024000000000000L    # 10.0

    goto :goto_3

    :cond_4
    const-wide/high16 v15, 0x403e000000000000L    # 30.0

    :goto_3
    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Math;->tan(D)D

    move-result-wide v15

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(D)D

    move-result-wide v11

    div-double/2addr v13, v11

    cmpg-double v1, v15, v13

    if-gez v1, :cond_c

    goto :goto_6

    :cond_5
    if-nez v17, :cond_6

    move v1, v10

    goto :goto_4

    :cond_6
    const/4 v1, 0x0

    :goto_4
    if-eqz v1, :cond_8

    cmpg-double v1, v13, v15

    if-nez v1, :cond_7

    move v1, v10

    goto :goto_5

    :cond_7
    const/4 v1, 0x0

    :goto_5
    if-nez v1, :cond_8

    :goto_6
    move v2, v10

    goto :goto_9

    :cond_8
    cmpg-double v1, v13, v15

    if-nez v1, :cond_9

    move v1, v10

    goto :goto_7

    :cond_9
    const/4 v1, 0x0

    :goto_7
    if-eqz v1, :cond_b

    if-nez v17, :cond_a

    move v1, v10

    goto :goto_8

    :cond_a
    const/4 v1, 0x0

    :goto_8
    if-nez v1, :cond_b

    goto :goto_9

    :cond_b
    const/4 v2, 0x0

    :cond_c
    :goto_9
    iput v2, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->p:I

    if-nez v2, :cond_d

    goto :goto_a

    :cond_d
    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->B:Lkotlinx/coroutines/CompletableJob;

    invoke-interface {v1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->B:Lkotlinx/coroutines/CompletableJob;

    invoke-static {v1, v0, v10, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    invoke-static {v0, v10, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    iput-object v0, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->B:Lkotlinx/coroutines/CompletableJob;

    :cond_e
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v0

    iget-object v1, v3, Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;->B:Lkotlinx/coroutines/CompletableJob;

    invoke-virtual {v0, v1}, Lkotlin/coroutines/AbstractCoroutineContextElement;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v11, 0x0

    const/4 v12, 0x0

    new-instance v13, Lxd/g;

    const/4 v10, 0x0

    move-object v2, v13

    invoke-direct/range {v2 .. v10}, Lxd/g;-><init>(Lcom/honeyspace/ui/honeypots/taskbar/presentation/NavigationBarGesturesLayout;IILandroid/view/View;IJLkotlin/coroutines/Continuation;)V

    const/4 v14, 0x3

    const/4 v15, 0x0

    move-object v10, v0

    invoke-static/range {v10 .. v15}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_a
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    :cond_f
    invoke-static {v6}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_10
    const-string v1, "navigationBarGesturesLayout"

    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0
.end method
