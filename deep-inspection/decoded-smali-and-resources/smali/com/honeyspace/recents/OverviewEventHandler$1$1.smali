.class final Lcom/honeyspace/recents/OverviewEventHandler$1$1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/FlowCollector;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/recents/OverviewEventHandler$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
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
.field final synthetic this$0:Lcom/honeyspace/recents/OverviewEventHandler;


# direct methods
.method public constructor <init>(Lcom/honeyspace/recents/OverviewEventHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final emit(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/source/entity/OverviewEvent;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p2, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;

    iget v1, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;-><init>(Lcom/honeyspace/recents/OverviewEventHandler$1$1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 1
    iget v2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    packed-switch v2, :pswitch_data_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :pswitch_0
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :pswitch_1
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :pswitch_3
    iget-object p0, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :pswitch_4
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_5
    iget-object p0, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->L$1:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    iget-object p1, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->L$0:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/recents/OverviewEventHandler$1$1;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v8, p1

    move-object p1, p0

    move-object p0, v8

    goto :goto_1

    :pswitch_6
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    .line 2
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;

    const/4 v2, 0x1

    if-eqz p2, :cond_3

    .line 3
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    move-object v4, p1

    check-cast v4, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;->getTriggeredFromAltTab()Z

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "OverviewShown: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p2, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 4
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$getNewDexEnabled(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;->getTriggeredFromAltTab()Z

    move-result p2

    if-eqz p2, :cond_1

    return-object v3

    .line 5
    :cond_1
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isOverviewResumed(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-nez p2, :cond_2

    .line 6
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;->getTriggeredFromAltTab()Z

    move-result v4

    iput-object p0, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->L$0:Ljava/lang/Object;

    iput-object p1, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->L$1:Ljava/lang/Object;

    iput v2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    invoke-static {p2, v4, v0}, Lcom/honeyspace/recents/OverviewEventHandler;->access$sendRecentsToggleEvent(Lcom/honeyspace/recents/OverviewEventHandler;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_2

    return-object v1

    .line 7
    :cond_2
    :goto_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewShown;->getTriggeredFromAltTab()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 8
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->access$closeSystemWindow(Lcom/honeyspace/recents/OverviewEventHandler;)V

    goto/16 :goto_7

    .line 9
    :cond_3
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    if-eqz p2, :cond_5

    .line 10
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    .line 11
    move-object v2, p1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromAltTab()Z

    move-result v4

    .line 12
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->getTriggeredFromHomeKey()Z

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "OverviewHidden: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 13
    invoke-static {p2, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 14
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isOverviewResumed(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-eqz p2, :cond_14

    .line 15
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->getOverviewCommand()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    const/4 p2, 0x2

    iput p2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_4

    return-object v1

    :cond_4
    :goto_2
    return-object v3

    .line 16
    :cond_5
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewToggleEvent;

    if-eqz p2, :cond_f

    .line 17
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isOverviewResumed(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result v4

    iget-object v5, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {v5}, Lcom/honeyspace/recents/OverviewEventHandler;->canOpenRecents()Z

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "OverviewToggleEvent: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " / "

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 18
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isScreenPinningActive(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 19
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    const-string p1, "screenPinned"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3

    .line 20
    :cond_6
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$hasNavigationBar(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-nez p2, :cond_7

    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isInPinnedMode(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-eqz p2, :cond_7

    .line 21
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    const-string p1, "no soft key and pinned"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-object v3

    .line 22
    :cond_7
    invoke-static {}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    move-result-object p2

    .line 23
    invoke-virtual {p2, v2}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->getRunningTask(Z)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p2

    if-eqz p2, :cond_9

    iget-object v2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    .line 24
    invoke-static {v2, p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isRunningTaskPip(Lcom/honeyspace/recents/OverviewEventHandler;Landroid/app/ActivityManager$RunningTaskInfo;)Z

    move-result v4

    if-eqz v4, :cond_9

    const-string p0, "startPip"

    .line 25
    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 26
    invoke-virtual {v2}, Lcom/honeyspace/recents/OverviewEventHandler;->getOverviewCommand()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$PipStart;

    iget p2, p2, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    invoke-direct {p1, p2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$PipStart;-><init>(I)V

    iput-object v2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->L$0:Ljava/lang/Object;

    const/4 p2, 0x3

    iput p2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_8

    return-object v1

    :cond_8
    move-object p0, v2

    .line 27
    :goto_3
    invoke-static {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->access$startPip(Lcom/honeyspace/recents/OverviewEventHandler;)V

    return-object v3

    .line 28
    :cond_9
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$closeSystemWindow(Lcom/honeyspace/recents/OverviewEventHandler;)V

    .line 29
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isOverviewResumed(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-eqz p2, :cond_d

    .line 30
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isRecentsAnimationRunning$p(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p2

    if-eqz p2, :cond_b

    .line 31
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$getOnRecentAnimationFinishCallback$p(Lcom/honeyspace/recents/OverviewEventHandler;)Lum/a;

    move-result-object p1

    if-nez p1, :cond_a

    .line 32
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    new-instance p2, Lcom/honeyspace/recents/OverviewEventHandler$1$1$2;

    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-direct {p2, p0}, Lcom/honeyspace/recents/OverviewEventHandler$1$1$2;-><init>(Ljava/lang/Object;)V

    invoke-static {p1, p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$setOnRecentAnimationFinishCallback$p(Lcom/honeyspace/recents/OverviewEventHandler;Lum/a;)V

    :cond_a
    return-object v3

    .line 33
    :cond_b
    iget-object p2, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {p2}, Lcom/honeyspace/recents/OverviewEventHandler;->canOpenRecents()Z

    move-result p2

    if-eqz p2, :cond_c

    .line 34
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->getOverviewCommand()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    const/4 p2, 0x4

    iput p2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_c

    return-object v1

    :cond_c
    :goto_4
    return-object v3

    .line 35
    :cond_d
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    const/4 p1, 0x5

    iput p1, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lcom/honeyspace/recents/OverviewEventHandler;->access$sendRecentsToggleEvent(Lcom/honeyspace/recents/OverviewEventHandler;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_e

    return-object v1

    :cond_e
    :goto_5
    return-object v3

    .line 36
    :cond_f
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FGSNumChanged;

    if-eqz p2, :cond_11

    .line 37
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->getFgsNumber()Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object p0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FGSNumChanged;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FGSNumChanged;->getFgsNum()I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x6

    iput p2, v0, Lcom/honeyspace/recents/OverviewEventHandler$1$1$emit$1;->label:I

    invoke-interface {p0, p1, v0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_10

    return-object v1

    :cond_10
    :goto_6
    return-object v3

    .line 38
    :cond_11
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    if-eqz p2, :cond_12

    .line 39
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->getStateFlags()J

    move-result-wide p1

    invoke-static {p0, p1, p2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$setSystemUiFlags$p(Lcom/honeyspace/recents/OverviewEventHandler;J)V

    goto :goto_7

    .line 40
    :cond_12
    instance-of p2, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FinishOverview;

    if-eqz p2, :cond_13

    .line 41
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    const-string p2, "FinishOverview"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 42
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-virtual {p0}, Lcom/honeyspace/recents/OverviewEventHandler;->getCurrentActivity()Ljava/lang/ref/WeakReference;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/Activity;

    if-eqz p0, :cond_14

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_7

    .line 43
    :cond_13
    instance-of p1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$ScreenTurningOff;

    if-eqz p1, :cond_14

    .line 44
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p1}, Lcom/honeyspace/recents/OverviewEventHandler;->access$isOverviewResumed(Lcom/honeyspace/recents/OverviewEventHandler;)Z

    move-result p1

    if-eqz p1, :cond_14

    .line 45
    iget-object p1, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    const-string p2, "OverviewEvent.ScreenTurningOff isOverviewResumed"

    invoke-static {p1, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 46
    iget-object p0, p0, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->this$0:Lcom/honeyspace/recents/OverviewEventHandler;

    invoke-static {p0, v2}, Lcom/honeyspace/recents/OverviewEventHandler;->access$setOverviewResumeBeforeTurnedOff$p(Lcom/honeyspace/recents/OverviewEventHandler;Z)V

    :cond_14
    :goto_7
    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 47
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/recents/OverviewEventHandler$1$1;->emit(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
