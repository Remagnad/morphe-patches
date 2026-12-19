.class public final Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ljavax/inject/Singleton;
.end annotation


# instance fields
.field private final taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "taskChangerRepository"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    return-void
.end method


# virtual methods
.method public final enableGestureHomeVibration()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->getEnableGestureHomeVibration()Z

    move-result p0

    return p0
.end method

.method public final enableQuickSwitch()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->getEnableQuickSwitch()Z

    move-result p0

    return p0
.end method

.method public final enableTaskChanger()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->getEnableTaskChanger()Z

    move-result p0

    return p0
.end method

.method public final gestureOverlayWindowExpanded()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TaskChangerUseCase;->taskChangerRepository:Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/taskchanger/TaskChangerRepository;->getGestureOverlayWindowExpanded()Z

    move-result p0

    return p0
.end method
