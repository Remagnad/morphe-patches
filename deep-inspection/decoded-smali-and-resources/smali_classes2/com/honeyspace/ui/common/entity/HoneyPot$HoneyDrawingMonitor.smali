.class public final Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/entity/HoneyPot;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "HoneyDrawingMonitor"
.end annotation


# instance fields
.field private drawMonitorJob:Lkotlinx/coroutines/Job;

.field private selfDrawn:Z

.field final synthetic this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private viewDrawingMonitor:Lcom/honeyspace/ui/common/ViewDrawingMonitor;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance p1, Lcom/honeyspace/ui/common/ViewDrawingMonitor;

    invoke-direct {p1}, Lcom/honeyspace/ui/common/ViewDrawingMonitor;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->viewDrawingMonitor:Lcom/honeyspace/ui/common/ViewDrawingMonitor;

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->finishSelfDrawing$lambda$1(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$finishSelfDrawing(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->finishSelfDrawing()V

    return-void
.end method

.method public static final synthetic access$getDrawingFinishedStateList(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->getDrawingFinishedStateList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getViewDrawingMonitor$p(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)Lcom/honeyspace/ui/common/ViewDrawingMonitor;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->viewDrawingMonitor:Lcom/honeyspace/ui/common/ViewDrawingMonitor;

    return-object p0
.end method

.method public static final synthetic access$setSelfDrawn$p(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->selfDrawn:Z

    return-void
.end method

.method private final finishSelfDrawing()V
    .locals 5

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->selfDrawn:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->getDrawingFinishedStateList()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-interface {v0}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    sget-object v2, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$finishSelfDrawing$1;->INSTANCE:Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$finishSelfDrawing$1;

    new-instance v3, Lu4/o0;

    const/16 v4, 0x1b

    invoke-direct {v3, v4, v2}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v1, v3}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HoneyDrawingMonitor.finishSelfDrawing() not yet. v="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v1, "HoneyDrawingMonitor.finishSelfDrawing "

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$get_isChildrenDrawn$p(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableSharedFlow;->tryEmit(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->drawMonitorJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_3
    iput-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->drawMonitorJob:Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$setHoneyDrawingMonitor$p(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$setHoneyDrawingMonitor$p(Lcom/honeyspace/ui/common/entity/HoneyPot;Z)V

    :cond_4
    return-void
.end method

.method private static final finishSelfDrawing$lambda$1(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private final getDrawingFinishedStateList()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneys()Ljava/util/List;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/Honey;

    invoke-interface {v1}, Lcom/honeyspace/sdk/Honey;->getDrawingFinishingState()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-interface {v0, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public final destroy()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const-string v1, "HoneyDrawingMonitor.destroy()"

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$get_isChildrenDrawn$p(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->drawMonitorJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    :cond_0
    iput-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->drawMonitorJob:Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->viewDrawingMonitor:Lcom/honeyspace/ui/common/ViewDrawingMonitor;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->unRegister()V

    return-void
.end method

.method public final ready()V
    .locals 7

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->drawMonitorJob:Lkotlinx/coroutines/Job;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "HoneyDrawingMonitor.ready() drawMonitorJob =  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->drawMonitorJob:Lkotlinx/coroutines/Job;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$get_isChildrenDrawn$p(Lcom/honeyspace/ui/common/entity/HoneyPot;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->selfDrawn:Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 v5, 0x0

    invoke-direct {v4, p0, v0, v5}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->drawMonitorJob:Lkotlinx/coroutines/Job;

    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getMonitoringView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v2, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;->viewDrawingMonitor:Lcom/honeyspace/ui/common/ViewDrawingMonitor;

    new-instance v3, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;

    invoke-direct {v3, v1, p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor$ready$2$1;-><init>(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/entity/HoneyPot$HoneyDrawingMonitor;)V

    invoke-virtual {v2, v0, v3}, Lcom/honeyspace/ui/common/ViewDrawingMonitor;->register(Landroid/view/View;Lum/a;)V

    :cond_1
    return-void
.end method
