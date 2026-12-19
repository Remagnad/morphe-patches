.class final Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lkotlinx/coroutines/flow/FlowCollector;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "collect displayStyle info, "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->access$isPort(Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;Landroid/graphics/Rect;)Z

    move-result v0

    sget-object v1, Lmm/n;->a:Lmm/n;

    if-eqz v0, :cond_0

    .line 4
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1$1;->this$0:Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler;->getPortDisplayStyle()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    return-object v1
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskChangerLayout/RecentStyler$1$1;->emit(Lcom/honeyspace/ui/common/taskChangerLayout/DisplayStyle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
