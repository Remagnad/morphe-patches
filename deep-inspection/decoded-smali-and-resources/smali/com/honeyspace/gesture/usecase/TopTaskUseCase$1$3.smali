.class final Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1$3;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1$3;->this$0:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Landroid/app/ActivityManager$RunningTaskInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/ActivityManager$RunningTaskInfo;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object p2, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1$3;->this$0:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iget v1, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_1

    iget-object v0, p1, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "topTasks "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 3
    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1$3;->this$0:Lcom/honeyspace/gesture/usecase/TopTaskUseCase;

    if-nez p1, :cond_2

    sget-object p1, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->Companion:Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;->getINVALID()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p1

    :cond_2
    invoke-static {p0, p1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->access$set_topTask$p(Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Landroid/app/ActivityManager$RunningTaskInfo;)V

    .line 4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1$3;->emit(Landroid/app/ActivityManager$RunningTaskInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
