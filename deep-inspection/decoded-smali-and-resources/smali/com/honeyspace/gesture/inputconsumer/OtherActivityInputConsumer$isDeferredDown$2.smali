.class final Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;-><init>(Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lcom/honeyspace/gesture/entity/DeviceState;IZLcom/honeyspace/gesture/utils/Vibrator;ZLcom/honeyspace/gesture/region/RegionPosition;Landroid/graphics/RectF;Lum/a;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Boolean;
    .locals 2

    .line 2
    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {v0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getSystemDeferredDown$p(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-virtual {v0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->getUseKeyInject()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {v0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$getSystemController(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Lcom/honeyspace/sdk/HoneySystemController;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;->APP_LAUNCH:Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/HoneySystemController;->isRunning(Lcom/honeyspace/sdk/HoneySystemController$RunningTransition;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;->access$isInDeferredRegion(Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/OtherActivityInputConsumer$isDeferredDown$2;->invoke()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
