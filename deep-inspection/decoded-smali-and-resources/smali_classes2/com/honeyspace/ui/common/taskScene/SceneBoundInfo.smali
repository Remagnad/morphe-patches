.class public final Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

.field private final sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1, v0}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;-><init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)V
    .locals 1

    const-string v0, "sceneRatio"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dividerRatio"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    .line 5
    new-instance p1, Lcom/honeyspace/ui/common/util/PercentRatio;

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-direct {p1, p4, p4}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    .line 6
    new-instance p2, Lcom/honeyspace/ui/common/util/PercentRatio;

    const/4 p3, 0x0

    invoke-direct {p2, p3, p3}, Lcom/honeyspace/ui/common/util/PercentRatio;-><init>(FF)V

    .line 7
    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;-><init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;ILjava/lang/Object;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->copy(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/ui/common/util/PercentRatio;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    return-object p0
.end method

.method public final component2()Lcom/honeyspace/ui/common/util/PercentRatio;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;
    .locals 0

    const-string p0, "sceneRatio"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "dividerRatio"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;-><init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    iget-object v3, p1, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    iget-object p1, p1, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getDividerRatio()Lcom/honeyspace/ui/common/util/PercentRatio;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    return-object p0
.end method

.method public final getSceneRatio()Lcom/honeyspace/ui/common/util/PercentRatio;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/util/PercentRatio;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/util/PercentRatio;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final swap(Z)Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    invoke-virtual {v1, p1}, Lcom/honeyspace/ui/common/util/PercentRatio;->swap(Z)Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/PercentRatio;->swap(Z)Lcom/honeyspace/ui/common/util/PercentRatio;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;-><init>(Lcom/honeyspace/ui/common/util/PercentRatio;Lcom/honeyspace/ui/common/util/PercentRatio;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->sceneRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/SceneBoundInfo;->dividerRatio:Lcom/honeyspace/ui/common/util/PercentRatio;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "sceneRatio : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", dividerRatio : "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
