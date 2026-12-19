.class public Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
.super Lcom/honeyspace/sdk/transition/ShellTransition$Info;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/transition/ShellTransition;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "TaskInfo"
.end annotation


# instance fields
.field private animate:Z

.field private cellPosition:I

.field private cellRatio:F

.field private endCallback:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private freezeTaskList:Z

.field private isRealSnapshot:Z

.field public progressCallback:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private sideLaunchAnimator:Landroid/animation/Animator;

.field private final sourceBounds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private splitPosition:I

.field private splitRatio:F

.field private stackedVertically:Z

.field private final tasks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;"
        }
    .end annotation
.end field

.field private final thumbnailInsets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field

.field private final thumbnailRects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0, v1, v2, v0}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;-><init>(IILkotlin/jvm/internal/f;)V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->tasks:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->thumbnailRects:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->thumbnailInsets:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->sourceBounds:Ljava/util/List;

    iput-boolean v2, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->isRealSnapshot:Z

    iput-boolean v2, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->animate:Z

    iput-boolean v2, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->stackedVertically:Z

    sget-object v0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo$endCallback$1;->INSTANCE:Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo$endCallback$1;

    iput-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->endCallback:Lum/a;

    return-void
.end method


# virtual methods
.method public final getAnimate()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->animate:Z

    return p0
.end method

.method public final getCellPosition()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->cellPosition:I

    return p0
.end method

.method public final getCellRatio()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->cellRatio:F

    return p0
.end method

.method public final getCellTaskId()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->tasks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->tasks:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/systemui/shared/recents/model/Task;

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget p0, p0, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0
.end method

.method public final getEndCallback()Lum/a;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/a;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->endCallback:Lum/a;

    return-object p0
.end method

.method public final getFreezeTaskList()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->freezeTaskList:Z

    return p0
.end method

.method public final getProgressCallback()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->progressCallback:Lum/c;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "progressCallback"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSideLaunchAnimator()Landroid/animation/Animator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->sideLaunchAnimator:Landroid/animation/Animator;

    return-object p0
.end method

.method public final getSourceBounds()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->sourceBounds:Ljava/util/List;

    return-object p0
.end method

.method public final getSplitPosition()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->splitPosition:I

    return p0
.end method

.method public final getSplitRatio()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->splitRatio:F

    return p0
.end method

.method public final getStackedVertically()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->stackedVertically:Z

    return p0
.end method

.method public final getTasks()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->tasks:Ljava/util/List;

    return-object p0
.end method

.method public final getThumbnailInsets()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->thumbnailInsets:Ljava/util/List;

    return-object p0
.end method

.method public final getThumbnailRects()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->thumbnailRects:Ljava/util/List;

    return-object p0
.end method

.method public final isRealSnapshot()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->isRealSnapshot:Z

    return p0
.end method

.method public final setAnimate(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->animate:Z

    return-object p0
.end method

.method public final setAnimate(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->animate:Z

    return-void
.end method

.method public final setCellPosition(I)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->cellPosition:I

    return-object p0
.end method

.method public final setCellPosition(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->cellPosition:I

    return-void
.end method

.method public final setCellRatio(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->cellRatio:F

    return-object p0
.end method

.method public final setCellRatio(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->cellRatio:F

    return-void
.end method

.method public bridge synthetic setCornerRadius(F)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setCornerRadius(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    return-object p0
.end method

.method public setCornerRadius(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setCornerRadius(F)V

    return-object p0
.end method

.method public final setEndCallBack(Lum/a;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;"
        }
    .end annotation

    const-string v0, "endCallBack"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->endCallback:Lum/a;

    return-object p0
.end method

.method public final setEndCallback(Lum/a;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->endCallback:Lum/a;

    return-void
.end method

.method public final setFreezeTaskList(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->freezeTaskList:Z

    return-object p0
.end method

.method public final setFreezeTaskList(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->freezeTaskList:Z

    return-void
.end method

.method public final setIsRealSnapshot(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->isRealSnapshot:Z

    return-object p0
.end method

.method public final setProgressCallback(Lum/c;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;"
        }
    .end annotation

    const-string v0, "callback"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setProgressCallback(Lum/c;)V

    return-object p0
.end method

.method public final setProgressCallback(Lum/c;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->progressCallback:Lum/c;

    return-void
.end method

.method public final setRealSnapshot(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->isRealSnapshot:Z

    return-void
.end method

.method public final setSideLaunchAnimator(Landroid/animation/Animator;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->sideLaunchAnimator:Landroid/animation/Animator;

    return-object p0
.end method

.method public final setSideLaunchAnimator(Landroid/animation/Animator;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->sideLaunchAnimator:Landroid/animation/Animator;

    return-void
.end method

.method public final setSourceBounds(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;"
        }
    .end annotation

    const-string v0, "bounds"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->sourceBounds:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final setSplitPosition(I)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->splitPosition:I

    return-object p0
.end method

.method public final setSplitPosition(I)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->splitPosition:I

    return-void
.end method

.method public final setSplitRatio(F)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->splitRatio:F

    return-object p0
.end method

.method public final setSplitRatio(F)V
    .locals 0

    .line 1
    iput p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->splitRatio:F

    return-void
.end method

.method public final setStackedVertically(Z)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 0

    .line 2
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->stackedVertically:Z

    return-object p0
.end method

.method public final setStackedVertically(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->stackedVertically:Z

    return-void
.end method

.method public bridge synthetic setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    return-object p0
.end method

.method public setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-super {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setTargetView(Landroid/view/View;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;

    return-object p0
.end method

.method public final setTask(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lcom/android/systemui/shared/recents/model/Task;",
            ">;)",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;"
        }
    .end annotation

    const-string v0, "task"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->tasks:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final setThumbnailInsets(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;"
        }
    .end annotation

    const-string v0, "insets"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->thumbnailInsets:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public final setThumbnailRect(Ljava/util/List;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;"
        }
    .end annotation

    const-string v0, "rect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->thumbnailRects:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object p0
.end method

.method public bridge synthetic setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$Info;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;

    move-result-object p0

    return-object p0
.end method

.method public setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)Lcom/honeyspace/sdk/transition/ShellTransition$TaskInfo;
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/transition/ShellTransition$Info;->setType(Lcom/honeyspace/sdk/transition/ShellTransition$Type;)V

    return-object p0
.end method
