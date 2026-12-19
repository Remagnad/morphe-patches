.class final Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$roleComponentObserver$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/ui/common/gesture/GestureTouchEventTrackerImpl;Lcom/honeyspace/gesture/usecase/DisplayRotationUseCase;)V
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
.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$roleComponentObserver$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/gesture/utils/RoleComponentObserver;
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$roleComponentObserver$2;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->getRoleComponentObserverProvider()Ljavax/inject/Provider;

    move-result-object p0

    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    return-object p0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy$roleComponentObserver$2;->invoke()Lcom/honeyspace/gesture/utils/RoleComponentObserver;

    move-result-object p0

    return-object p0
.end method
