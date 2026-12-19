.class public final Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final componentName:Ljava/lang/String;

.field private final folderName:Ljava/lang/String;

.field private final isPreloadedFolder:Z

.field private final pageIndex:I

.field private resultState:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLjava/lang/String;IZ)V
    .locals 1

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderName"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    .line 3
    iput-boolean p2, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    .line 4
    iput-object p3, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    .line 5
    iput p4, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    .line 6
    iput-boolean p5, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;ZLjava/lang/String;IZILkotlin/jvm/internal/f;)V
    .locals 7

    and-int/lit8 p7, p6, 0x2

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move v3, v0

    goto :goto_0

    :cond_0
    move v3, p2

    :goto_0
    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_1

    move v6, v0

    goto :goto_1

    :cond_1
    move v6, p5

    :goto_1
    move-object v1, p0

    move-object v2, p1

    move-object v4, p3

    move v5, p4

    .line 7
    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;-><init>(Ljava/lang/String;ZLjava/lang/String;IZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;Ljava/lang/String;ZLjava/lang/String;IZILjava/lang/Object;)Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-boolean p5, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    :cond_4
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move p4, p7

    move-object p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->copy(Ljava/lang/String;ZLjava/lang/String;IZ)Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    return p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    return p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    return p0
.end method

.method public final copy(Ljava/lang/String;ZLjava/lang/String;IZ)Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;
    .locals 6

    const-string p0, "componentName"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "folderName"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;-><init>(Ljava/lang/String;ZLjava/lang/String;IZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getComponentName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    return-object p0
.end method

.method public final getFolderName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    return-object p0
.end method

.method public final getPageIndex()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    return p0
.end method

.method public final getResultState()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    const/16 v3, 0x1f

    invoke-static {v1, v0, v3}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    invoke-static {v1, v0, v3}, Li4/e;->e(III)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v2, p0

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public final isPreloadedFolder()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    return p0
.end method

.method public final setResultState(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->componentName:Ljava/lang/String;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->isPreloadedFolder:Z

    iget-object v2, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->folderName:Ljava/lang/String;

    iget v3, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->pageIndex:I

    iget-boolean p0, p0, Lcom/honeyspace/sdk/database/entity/PostPositionAppsData;->resultState:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "PostPositionAppsData(componentName="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", isPreloadedFolder="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", folderName="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", pageIndex="

    const-string v1, ", resultState="

    invoke-static {v4, v2, v0, v3, v1}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    const-string v0, ")"

    invoke-static {v4, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
