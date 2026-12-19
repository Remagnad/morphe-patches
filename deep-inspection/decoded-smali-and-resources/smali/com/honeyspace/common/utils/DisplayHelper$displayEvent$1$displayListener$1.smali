.class public final Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1$displayListener$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic $$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/channels/ProducerScope<",
            "Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/channels/ProducerScope;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/channels/ProducerScope<",
            "-",
            "Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1$displayListener$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onDisplayAdded(I)V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1$displayListener$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    new-instance v0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;

    sget-object v1, Lcom/honeyspace/common/utils/DisplayHelper$Event;->ADD:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;-><init>(ILcom/honeyspace/common/utils/DisplayHelper$Event;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1$displayListener$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    new-instance v0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;

    sget-object v1, Lcom/honeyspace/common/utils/DisplayHelper$Event;->CHANGE:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;-><init>(ILcom/honeyspace/common/utils/DisplayHelper$Event;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$displayEvent$1$displayListener$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    new-instance v0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;

    sget-object v1, Lcom/honeyspace/common/utils/DisplayHelper$Event;->REMOVE:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    invoke-direct {v0, p1, v1}, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;-><init>(ILcom/honeyspace/common/utils/DisplayHelper$Event;)V

    invoke-interface {p0, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
