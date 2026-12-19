.class public final Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final childIndex:I

.field private final sceneDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;I)V"
        }
    .end annotation

    const-string v0, "sceneDataList"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    iput p2, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;Ljava/util/List;IILjava/lang/Object;)Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->copy(Ljava/util/List;I)Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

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
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    return p0
.end method

.method public final copy(Ljava/util/List;I)Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;I)",
            "Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;"
        }
    .end annotation

    const-string p0, "sceneDataList"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;-><init>(Ljava/util/List;I)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    iget p1, p1, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getChildIndex()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    return p0
.end method

.method public final getSceneDataList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/taskScene/TaskSceneData;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->sceneDataList:Ljava/util/List;

    iget p0, p0, Lcom/honeyspace/gesture/entity/TaskThumbnailInfo;->childIndex:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "TaskThumbnailInfo(sceneDataList="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", childIndex="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
