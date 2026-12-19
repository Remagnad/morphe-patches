.class final Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/e;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;-><init>(Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/ExecutorCoroutineDispatcher;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lcom/honeyspace/sdk/HoneySystemController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/e;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->invoke(ZZ)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(ZZ)V
    .locals 8

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v0

    .line 3
    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getNAVIGATION_BAR_GESTURE_WHILE_HIDDEN()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    .line 4
    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    .line 5
    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 7
    :goto_1
    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "gesture transition isGesture:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " running:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " home:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-nez v0, :cond_2

    return-void

    .line 8
    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v0, p1}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$setGestureTransition$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;Z)V

    .line 9
    iget-object v0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {v0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$initMinusOnePage(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)V

    if-eqz p2, :cond_3

    .line 10
    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    return-void

    :cond_3
    if-eqz p1, :cond_4

    .line 11
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    invoke-static {p0}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->access$getVisibilityChangeJob$p(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;)Lkotlinx/coroutines/Job;

    move-result-object p0

    if-eqz p0, :cond_5

    const/4 p1, 0x0

    invoke-static {p0, p1, v1, p1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    goto :goto_2

    .line 12
    :cond_4
    iget-object v2, p0, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController$2;->this$0:Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;

    const/4 v3, 0x0

    const-wide/16 v4, 0x64

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;->updateVisibility$default(Lcom/honeyspace/ui/common/taskbar/TaskbarVisibilityController;ZJILjava/lang/Object;)V

    :cond_5
    :goto_2
    return-void
.end method
