.class public final Lg1/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lkotlinx/coroutines/flow/FlowCollector;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/flow/FlowCollector;I)V
    .locals 0

    iput p2, p0, Lg1/v;->e:I

    iput-object p1, p0, Lg1/v;->h:Lkotlinx/coroutines/flow/FlowCollector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lg1/v;->e:I

    const/4 v2, 0x0

    iget-object v3, p0, Lg1/v;->h:Lkotlinx/coroutines/flow/FlowCollector;

    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    const/4 v5, 0x1

    const/high16 v6, -0x80000000

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_14

    :pswitch_0
    instance-of v1, p2, Lll/i;

    if-eqz v1, :cond_0

    move-object v1, p2

    check-cast v1, Lll/i;

    iget v2, v1, Lll/i;->h:I

    and-int v7, v2, v6

    if-eqz v7, :cond_0

    sub-int/2addr v2, v6

    iput v2, v1, Lll/i;->h:I

    goto :goto_0

    :cond_0
    new-instance v1, Lll/i;

    invoke-direct {v1, p0, p2}, Lll/i;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p0, v1, Lll/i;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v2, v1, Lll/i;->h:I

    if-eqz v2, :cond_2

    if-ne v2, v5, :cond_1

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$Initialized;

    if-eqz p0, :cond_3

    iput v5, v1, Lll/i;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_3

    move-object v0, p2

    :cond_3
    :goto_1
    return-object v0

    :pswitch_1
    instance-of v1, p2, Lll/e;

    if-eqz v1, :cond_4

    move-object v1, p2

    check-cast v1, Lll/e;

    iget v2, v1, Lll/e;->h:I

    and-int v7, v2, v6

    if-eqz v7, :cond_4

    sub-int/2addr v2, v6

    iput v2, v1, Lll/e;->h:I

    goto :goto_2

    :cond_4
    new-instance v1, Lll/e;

    invoke-direct {v1, p0, p2}, Lll/e;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_2
    iget-object p0, v1, Lll/e;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v2, v1, Lll/e;->h:I

    if-eqz v2, :cond_6

    if-ne v2, v5, :cond_5

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_5
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$Initialized;

    if-eqz p0, :cond_7

    iput v5, v1, Lll/e;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_7

    move-object v0, p2

    :cond_7
    :goto_3
    return-object v0

    :pswitch_2
    instance-of v1, p2, Lg9/r2;

    if-eqz v1, :cond_8

    move-object v1, p2

    check-cast v1, Lg9/r2;

    iget v7, v1, Lg9/r2;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_8

    sub-int/2addr v7, v6

    iput v7, v1, Lg9/r2;->h:I

    goto :goto_4

    :cond_8
    new-instance v1, Lg9/r2;

    invoke-direct {v1, p0, p2}, Lg9/r2;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_4
    iget-object p0, v1, Lg9/r2;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lg9/r2;->h:I

    if-eqz v6, :cond_a

    if-ne v6, v5, :cond_9

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_5

    :cond_9
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-nez v4, :cond_b

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-nez v4, :cond_b

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz p0, :cond_c

    :cond_b
    move v2, v5

    :cond_c
    if-eqz v2, :cond_d

    iput v5, v1, Lg9/r2;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_d

    move-object v0, p2

    :cond_d
    :goto_5
    return-object v0

    :pswitch_3
    instance-of v1, p2, Lg9/z1;

    if-eqz v1, :cond_e

    move-object v1, p2

    check-cast v1, Lg9/z1;

    iget v7, v1, Lg9/z1;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_e

    sub-int/2addr v7, v6

    iput v7, v1, Lg9/z1;->h:I

    goto :goto_6

    :cond_e
    new-instance v1, Lg9/z1;

    invoke-direct {v1, p0, p2}, Lg9/z1;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_6
    iget-object p0, v1, Lg9/z1;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lg9/z1;->h:I

    if-eqz v6, :cond_10

    if-ne v6, v5, :cond_f

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_7

    :cond_f
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_10
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-nez v4, :cond_11

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-nez v4, :cond_11

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz p0, :cond_12

    :cond_11
    move v2, v5

    :cond_12
    if-eqz v2, :cond_13

    iput v5, v1, Lg9/z1;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_13

    move-object v0, p2

    :cond_13
    :goto_7
    return-object v0

    :pswitch_4
    instance-of v1, p2, Lg9/n1;

    if-eqz v1, :cond_14

    move-object v1, p2

    check-cast v1, Lg9/n1;

    iget v7, v1, Lg9/n1;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_14

    sub-int/2addr v7, v6

    iput v7, v1, Lg9/n1;->h:I

    goto :goto_8

    :cond_14
    new-instance v1, Lg9/n1;

    invoke-direct {v1, p0, p2}, Lg9/n1;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_8
    iget-object p0, v1, Lg9/n1;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lg9/n1;->h:I

    if-eqz v6, :cond_16

    if-ne v6, v5, :cond_15

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_9

    :cond_15
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_16
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-nez v4, :cond_17

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-nez v4, :cond_17

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz p0, :cond_18

    :cond_17
    move v2, v5

    :cond_18
    if-eqz v2, :cond_19

    iput v5, v1, Lg9/n1;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_19

    move-object v0, p2

    :cond_19
    :goto_9
    return-object v0

    :pswitch_5
    instance-of v1, p2, Lg9/f1;

    if-eqz v1, :cond_1a

    move-object v1, p2

    check-cast v1, Lg9/f1;

    iget v7, v1, Lg9/f1;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_1a

    sub-int/2addr v7, v6

    iput v7, v1, Lg9/f1;->h:I

    goto :goto_a

    :cond_1a
    new-instance v1, Lg9/f1;

    invoke-direct {v1, p0, p2}, Lg9/f1;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_a
    iget-object p0, v1, Lg9/f1;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lg9/f1;->h:I

    if-eqz v6, :cond_1c

    if-ne v6, v5, :cond_1b

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_b

    :cond_1b
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1c
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-nez v4, :cond_1d

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-nez v4, :cond_1d

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz p0, :cond_1e

    :cond_1d
    move v2, v5

    :cond_1e
    if-eqz v2, :cond_1f

    iput v5, v1, Lg9/f1;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_1f

    move-object v0, p2

    :cond_1f
    :goto_b
    return-object v0

    :pswitch_6
    instance-of v1, p2, Lg9/t0;

    if-eqz v1, :cond_20

    move-object v1, p2

    check-cast v1, Lg9/t0;

    iget v7, v1, Lg9/t0;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_20

    sub-int/2addr v7, v6

    iput v7, v1, Lg9/t0;->h:I

    goto :goto_c

    :cond_20
    new-instance v1, Lg9/t0;

    invoke-direct {v1, p0, p2}, Lg9/t0;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_c
    iget-object p0, v1, Lg9/t0;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lg9/t0;->h:I

    if-eqz v6, :cond_22

    if-ne v6, v5, :cond_21

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_d

    :cond_21
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_22
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-nez v4, :cond_23

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-nez v4, :cond_23

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz p0, :cond_24

    :cond_23
    move v2, v5

    :cond_24
    if-eqz v2, :cond_25

    iput v5, v1, Lg9/t0;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_25

    move-object v0, p2

    :cond_25
    :goto_d
    return-object v0

    :pswitch_7
    instance-of v1, p2, Lg9/l0;

    if-eqz v1, :cond_26

    move-object v1, p2

    check-cast v1, Lg9/l0;

    iget v7, v1, Lg9/l0;->h:I

    and-int v8, v7, v6

    if-eqz v8, :cond_26

    sub-int/2addr v7, v6

    iput v7, v1, Lg9/l0;->h:I

    goto :goto_e

    :cond_26
    new-instance v1, Lg9/l0;

    invoke-direct {v1, p0, p2}, Lg9/l0;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_e
    iget-object p0, v1, Lg9/l0;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v6, v1, Lg9/l0;->h:I

    if-eqz v6, :cond_28

    if-ne v6, v5, :cond_27

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_f

    :cond_27
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_28
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    instance-of v4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    if-nez v4, :cond_29

    instance-of p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-eqz p0, :cond_2a

    :cond_29
    move v2, v5

    :cond_2a
    if-eqz v2, :cond_2b

    iput v5, v1, Lg9/l0;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_2b

    move-object v0, p2

    :cond_2b
    :goto_f
    return-object v0

    :pswitch_8
    instance-of v1, p2, Lx8/f;

    if-eqz v1, :cond_2c

    move-object v1, p2

    check-cast v1, Lx8/f;

    iget v2, v1, Lx8/f;->h:I

    and-int v7, v2, v6

    if-eqz v7, :cond_2c

    sub-int/2addr v2, v6

    iput v2, v1, Lx8/f;->h:I

    goto :goto_10

    :cond_2c
    new-instance v1, Lx8/f;

    invoke-direct {v1, p0, p2}, Lx8/f;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_10
    iget-object p0, v1, Lx8/f;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v2, v1, Lx8/f;->h:I

    if-eqz v2, :cond_2e

    if-ne v2, v5, :cond_2d

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_11

    :cond_2d
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2e
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode;

    sget-object v2, Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;->INSTANCE:Lcom/honeyspace/common/utils/ClassicDexModeHelper$Mode$NONE;

    invoke-static {p0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2f

    iput v5, v1, Lx8/f;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_2f

    move-object v0, p2

    :cond_2f
    :goto_11
    return-object v0

    :pswitch_9
    instance-of v1, p2, Lg1/u;

    if-eqz v1, :cond_30

    move-object v1, p2

    check-cast v1, Lg1/u;

    iget v2, v1, Lg1/u;->h:I

    and-int v7, v2, v6

    if-eqz v7, :cond_30

    sub-int/2addr v2, v6

    iput v2, v1, Lg1/u;->h:I

    goto :goto_12

    :cond_30
    new-instance v1, Lg1/u;

    invoke-direct {v1, p0, p2}, Lg1/u;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_12
    iget-object p0, v1, Lg1/u;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v2, v1, Lg1/u;->h:I

    if-eqz v2, :cond_32

    if-ne v2, v5, :cond_31

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_13

    :cond_31
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_32
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    check-cast p1, Lg1/l0;

    instance-of p0, p1, Lg1/j;

    if-nez p0, :cond_37

    instance-of p0, p1, Lg1/i;

    if-nez p0, :cond_36

    instance-of p0, p1, Lg1/c;

    if-eqz p0, :cond_34

    check-cast p1, Lg1/c;

    iget-object p0, p1, Lg1/c;->a:Ljava/lang/Object;

    iput v5, v1, Lg1/u;->h:I

    invoke-interface {v3, p0, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_33

    move-object v0, p2

    :cond_33
    :goto_13
    return-object v0

    :cond_34
    instance-of p0, p1, Lg1/m0;

    if-eqz p0, :cond_35

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_35
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_36
    check-cast p1, Lg1/i;

    iget-object p0, p1, Lg1/i;->a:Ljava/lang/Throwable;

    throw p0

    :cond_37
    check-cast p1, Lg1/j;

    iget-object p0, p1, Lg1/j;->a:Ljava/lang/Throwable;

    throw p0

    :goto_14
    instance-of v1, p2, Lll/j;

    if-eqz v1, :cond_38

    move-object v1, p2

    check-cast v1, Lll/j;

    iget v2, v1, Lll/j;->h:I

    and-int v7, v2, v6

    if-eqz v7, :cond_38

    sub-int/2addr v2, v6

    iput v2, v1, Lll/j;->h:I

    goto :goto_15

    :cond_38
    new-instance v1, Lll/j;

    invoke-direct {v1, p0, p2}, Lll/j;-><init>(Lg1/v;Lkotlin/coroutines/Continuation;)V

    :goto_15
    iget-object p0, v1, Lll/j;->e:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    iget v2, v1, Lll/j;->h:I

    if-eqz v2, :cond_3a

    if-ne v2, v5, :cond_39

    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_16

    :cond_39
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_3a
    invoke-static {p0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p0, p1

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-eqz p0, :cond_3b

    iput v5, v1, Lll/j;->h:I

    invoke-interface {v3, p1, v1}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p2, :cond_3b

    move-object v0, p2

    :cond_3b
    :goto_16
    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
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
