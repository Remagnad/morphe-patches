.class public abstract Lh8/y1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/MutableSharedFlow;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lkotlinx/coroutines/flow/MutableSharedFlow;


# direct methods
.method public synthetic constructor <init>(III)V
    .locals 4

    iput p3, p0, Lh8/y1;->e:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x40

    if-eq p3, v2, :cond_3

    and-int/lit8 p3, p2, 0x1

    if-eqz p3, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p3, p2, 0x2

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    move v3, v0

    :goto_0
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_2

    .line 7
    sget-object v1, Lkotlinx/coroutines/channels/BufferOverflow;->SUSPEND:Lkotlinx/coroutines/channels/BufferOverflow;

    .line 8
    :cond_2
    invoke-direct {p0, p1, v3, v0, v1}, Lh8/y1;-><init>(IIILkotlinx/coroutines/channels/BufferOverflow;)V

    return-void

    :cond_3
    and-int/lit8 p3, p2, 0x1

    if-eqz p3, :cond_4

    move p1, v0

    :cond_4
    and-int/lit8 p3, p2, 0x2

    if-eqz p3, :cond_5

    move v0, v3

    :cond_5
    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_6

    .line 9
    sget-object v1, Lkotlinx/coroutines/channels/BufferOverflow;->SUSPEND:Lkotlinx/coroutines/channels/BufferOverflow;

    .line 10
    :cond_6
    invoke-direct {p0, p1, v0, v2, v1}, Lh8/y1;-><init>(IIILkotlinx/coroutines/channels/BufferOverflow;)V

    return-void
.end method

.method public synthetic constructor <init>(IIILkotlinx/coroutines/channels/BufferOverflow;)V
    .locals 1

    iput p3, p0, Lh8/y1;->e:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_0

    const/4 p3, 0x0

    .line 1
    invoke-direct {p0, p1, p2, p4, p3}, Lh8/y1;-><init>(IILkotlinx/coroutines/channels/BufferOverflow;I)V

    return-void

    .line 2
    :cond_0
    invoke-direct {p0, p1, p2, p4, v0}, Lh8/y1;-><init>(IILkotlinx/coroutines/channels/BufferOverflow;I)V

    return-void
.end method

.method public constructor <init>(IILkotlinx/coroutines/channels/BufferOverflow;I)V
    .locals 1

    iput p4, p0, Lh8/y1;->e:I

    const/4 v0, 0x1

    if-eq p4, v0, :cond_0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    invoke-static {p1, p2, p3}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow(IILkotlinx/coroutines/channels/BufferOverflow;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iput-object p1, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-void

    .line 5
    :cond_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    invoke-static {p1, p2, p3}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow(IILkotlinx/coroutines/channels/BufferOverflow;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p1

    iput-object p1, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-void
.end method


# virtual methods
.method public final collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lh8/y1;->e:I

    iget-object p0, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/SharedFlow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lh8/y1;->e:I

    iget-object p0, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getReplayCache()Ljava/util/List;
    .locals 1

    iget v0, p0, Lh8/y1;->e:I

    iget-object p0, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {p0}, Lkotlinx/coroutines/flow/SharedFlow;->getReplayCache()Ljava/util/List;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-interface {p0}, Lkotlinx/coroutines/flow/SharedFlow;->getReplayCache()Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final getSubscriptionCount()Lkotlinx/coroutines/flow/StateFlow;
    .locals 1

    iget v0, p0, Lh8/y1;->e:I

    iget-object p0, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->getSubscriptionCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->getSubscriptionCount()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final resetReplayCache()V
    .locals 1

    iget v0, p0, Lh8/y1;->e:I

    iget-object p0, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->resetReplayCache()V

    return-void

    :goto_0
    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->resetReplayCache()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final tryEmit(Ljava/lang/Object;)Z
    .locals 1

    iget v0, p0, Lh8/y1;->e:I

    iget-object p0, p0, Lh8/y1;->h:Lkotlinx/coroutines/flow/MutableSharedFlow;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :goto_0
    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
