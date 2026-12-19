.class public final Lcom/honeyspace/sdk/source/entity/TaskViewInfo;
.super Lcom/honeyspace/sdk/source/entity/TaskViewEvent;
.source "SourceFile"


# instance fields
.field private final recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

.field private final sceneColorFilter:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final taskIdList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final viewAlphaList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final viewRectList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;",
            ")V"
        }
    .end annotation

    const-string v0, "taskIdList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewRectList"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "viewAlphaList"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "sceneColorFilter"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "recentEnterAnimation"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/TaskViewEvent;-><init>(Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    iput-object p3, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    iput-object p4, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    iput-object p5, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/TaskViewInfo;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;ILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/TaskViewInfo;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move-object p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->copy(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;)Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    return-object p0
.end method

.method public final component2()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    return-object p0
.end method

.method public final component3()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    return-object p0
.end method

.method public final component4()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    return-object p0
.end method

.method public final component5()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    return-object p0
.end method

.method public final copy(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;)Lcom/honeyspace/sdk/source/entity/TaskViewInfo;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;",
            "Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;",
            ")",
            "Lcom/honeyspace/sdk/source/entity/TaskViewInfo;"
        }
    .end annotation

    const-string p0, "taskIdList"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "viewRectList"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "viewAlphaList"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "sceneColorFilter"

    invoke-static {p4, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "recentEnterAnimation"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    iget-object p1, p1, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getRecentEnterAnimation()Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    return-object p0
.end method

.method public final getSceneColorFilter()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    return-object p0
.end method

.method public final getTaskIdList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    return-object p0
.end method

.method public final getViewAlphaList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    return-object p0
.end method

.method public final getViewRectList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->taskIdList:Ljava/util/List;

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewRectList:Ljava/util/List;

    iget-object v2, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->viewAlphaList:Ljava/util/List;

    iget-object v3, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->sceneColorFilter:Ljava/util/List;

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/TaskViewInfo;->recentEnterAnimation:Lcom/honeyspace/sdk/source/entity/RecentEnterAnimation;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "TaskViewInfo(taskIdList="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", viewRectList="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", viewAlphaList="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", sceneColorFilter="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", recentEnterAnimation="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
