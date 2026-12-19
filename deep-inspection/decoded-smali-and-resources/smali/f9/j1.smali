.class public final Lf9/j1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lkotlinx/coroutines/flow/Flow;

.field public final synthetic i:Lf9/p1;


# direct methods
.method public synthetic constructor <init>(Lkotlinx/coroutines/flow/Flow;Lf9/p1;I)V
    .locals 0

    iput p3, p0, Lf9/j1;->e:I

    iput-object p1, p0, Lf9/j1;->h:Lkotlinx/coroutines/flow/Flow;

    iput-object p2, p0, Lf9/j1;->i:Lf9/p1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lf9/j1;->e:I

    iget-object v2, p0, Lf9/j1;->h:Lkotlinx/coroutines/flow/Flow;

    iget-object p0, p0, Lf9/j1;->i:Lf9/p1;

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    new-instance v1, Lf9/i1;

    const/4 v3, 0x0

    invoke-direct {v1, p1, p0, v3}, Lf9/i1;-><init>(Lkotlinx/coroutines/flow/FlowCollector;Lf9/p1;I)V

    invoke-interface {v2, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    move-object v0, p0

    :cond_0
    return-object v0

    :goto_0
    new-instance v1, Lf9/i1;

    const/4 v3, 0x1

    invoke-direct {v1, p1, p0, v3}, Lf9/i1;-><init>(Lkotlinx/coroutines/flow/FlowCollector;Lf9/p1;I)V

    invoke-interface {v2, v1, p2}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
