.class public final Lg1/w;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/flow/Flow;I)V
    .locals 0

    iput p2, p0, Lg1/w;->e:I

    iput-object p1, p0, Lg1/w;->h:Lkotlinx/coroutines/flow/Flow;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lg1/w;->e:I

    iget-object p0, p0, Lg1/w;->h:Lkotlinx/coroutines/flow/Flow;

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    new-instance v1, Lg1/v;

    const/16 v2, 0x9

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0

    :pswitch_1
    new-instance v1, Lg1/v;

    const/16 v2, 0x8

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    :pswitch_2
    new-instance v1, Lg1/v;

    const/4 v2, 0x7

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_2

    move-object v0, p0

    :cond_2
    return-object v0

    :pswitch_3
    new-instance v1, Lg1/v;

    const/4 v2, 0x6

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_3

    move-object v0, p0

    :cond_3
    return-object v0

    :pswitch_4
    new-instance v1, Lg1/v;

    const/4 v2, 0x5

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_4

    move-object v0, p0

    :cond_4
    return-object v0

    :pswitch_5
    new-instance v1, Lg1/v;

    const/4 v2, 0x4

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_5

    move-object v0, p0

    :cond_5
    return-object v0

    :pswitch_6
    new-instance v1, Lg1/v;

    const/4 v2, 0x3

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_6

    move-object v0, p0

    :cond_6
    return-object v0

    :pswitch_7
    new-instance v1, Lg1/v;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_7

    move-object v0, p0

    :cond_7
    return-object v0

    :pswitch_8
    new-instance v1, Lg1/v;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_8

    move-object v0, p0

    :cond_8
    return-object v0

    :pswitch_9
    new-instance v1, Lg1/v;

    const/4 v2, 0x0

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_9

    move-object v0, p0

    :cond_9
    return-object v0

    :goto_0
    new-instance v1, Lg1/v;

    const/16 v2, 0xa

    invoke-direct {v1, p1, v2}, Lg1/v;-><init>(Lkotlinx/coroutines/flow/FlowCollector;I)V

    invoke-interface {p0, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_a

    move-object v0, p0

    :cond_a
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
