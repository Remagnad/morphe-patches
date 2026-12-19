.class public final Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/hardware/devicestate/DeviceStateManager$DeviceStateCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;Lkotlinx/coroutines/channels/ProducerScope;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;",
            "Lkotlinx/coroutines/channels/ProducerScope<",
            "-",
            "Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onStateChanged(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->access$getSupportExtraDisplay$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStateChanged, state = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-static {v0, p1}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->access$setFoldState$p(Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;I)V

    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->$$this$callbackFlow:Lkotlinx/coroutines/channels/ProducerScope;

    iget-object v0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;->loadInfo()Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/ExtraDisplaySource$info$1$deviceStateCallback$1;->this$0:Lcom/honeyspace/gesture/datasource/ExtraDisplaySource;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/entity/ExtraDisplayInfo;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lkotlinx/coroutines/channels/SendChannel;->trySend-JP2dKIU(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
