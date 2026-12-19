.class public final Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;-><init>(Lcom/honeyspace/ui/common/iconview/IconView;Lcom/honeyspace/sdk/source/entity/AppItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 5

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getUpdateEvent$cp()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    new-instance v2, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;

    iget-object v3, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    const/4 v4, 0x0

    invoke-direct {v2, v3, p1, p0, v4}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1$onViewAttachedToWindow$1;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Landroid/view/View;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v2}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v1

    invoke-static {p0, v1}, Lkotlinx/coroutines/flow/FlowKt;->flowOn(Lkotlinx/coroutines/flow/Flow;Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    invoke-static {p0, p1}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$setUpdateJob$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Lkotlinx/coroutines/Job;)V

    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$getUpdateJob$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;)Lkotlinx/coroutines/Job;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    invoke-static {p1, v0, v1, v0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$1;->this$0:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;

    invoke-static {p0, v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;->access$setUpdateJob$p(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;Lkotlinx/coroutines/Job;)V

    return-void
.end method
