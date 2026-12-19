.class final Lcom/honeyspace/gesture/datasource/TopTaskSource$3$2;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/datasource/TopTaskSource$3;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/datasource/TopTaskSource;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$3$2;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/datasource/TopTaskSource$3$2;->emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$3$2;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const-string p2, "update by launcher showing"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object p1, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$3$2;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    invoke-static {p1}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$get_runningTaskInfos$p(Lcom/honeyspace/gesture/datasource/TopTaskSource;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/TopTaskSource$3$2;->this$0:Lcom/honeyspace/gesture/datasource/TopTaskSource;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$loadTopTasks(Lcom/honeyspace/gesture/datasource/TopTaskSource;Z)Ljava/util/List;

    move-result-object p0

    invoke-static {p2, p0}, Lcom/honeyspace/gesture/datasource/TopTaskSourceKt;->access$moveToFirst(Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/honeyspace/gesture/datasource/TopTaskSource;->access$updateRunningTasks(Lcom/honeyspace/gesture/datasource/TopTaskSource;Ljava/util/List;)V

    .line 4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
