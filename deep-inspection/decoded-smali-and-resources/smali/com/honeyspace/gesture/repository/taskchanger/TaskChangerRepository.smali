.class public final Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final taskChangerOverlayWindow:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/utils/TaskChangerSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "taskChangerSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/TaskChangerSource;->getTaskChangerOverlayWindow()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerOverlayWindow:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method


# virtual methods
.method public final getEnableGestureHomeVibration()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getEnableTaskChanger()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getGestureHomeVibration()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public final getEnableGestureInFullScreen()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getEnableTaskChanger()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getGestureInFullScreen()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final getEnableQuickSwitch()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getEnableTaskChanger()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getQuickSwitch()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final getEnableTaskChanger()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getEnableTaskChanger()Z

    move-result p0

    return p0
.end method

.method public final getGestureOverlayWindowExpanded()Z
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getEnableTaskChanger()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerSource:Lcom/honeyspace/common/utils/TaskChangerSource;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/TaskChangerSource;->getOverlayWindow()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-eqz p0, :cond_1

    :goto_0
    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final getTaskChangerOverlayWindow()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->taskChangerOverlayWindow:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method
