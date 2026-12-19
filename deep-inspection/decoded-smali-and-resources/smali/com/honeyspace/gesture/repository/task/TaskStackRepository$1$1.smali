.class final Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/repository/task/TaskStackRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/repository/task/TaskStackRepository;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1$1;->this$0:Lcom/honeyspace/gesture/repository/task/TaskStackRepository;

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

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1$1;->emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final emit(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2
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
    iget-object p2, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1$1;->this$0:Lcom/honeyspace/gesture/repository/task/TaskStackRepository;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "taskListFrozen: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/repository/task/TaskStackRepository$1$1;->this$0:Lcom/honeyspace/gesture/repository/task/TaskStackRepository;

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/repository/task/TaskStackRepository;->access$set_taskListFrozen$p(Lcom/honeyspace/gesture/repository/task/TaskStackRepository;Z)V

    .line 4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
