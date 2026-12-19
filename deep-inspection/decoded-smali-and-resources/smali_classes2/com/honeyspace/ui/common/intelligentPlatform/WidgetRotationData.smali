.class public final Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final componentName:Landroid/content/ComponentName;

.field private final duration:J

.field private final stackedWidgetId:I

.field private final time:J

.field private final visibility:Z


# direct methods
.method public constructor <init>(ILandroid/content/ComponentName;ZJJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    iput-object p2, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    iput-boolean p3, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    iput-wide p4, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    iput-wide p6, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;ILandroid/content/ComponentName;ZJJILjava/lang/Object;)Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    :cond_1
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    :cond_2
    move v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget-wide p4, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    :cond_3
    move-wide v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget-wide p6, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    :cond_4
    move-wide v3, p6

    move-object p2, p0

    move p3, p1

    move-object p4, p9

    move p5, v0

    move-wide p6, v1

    move-wide p8, v3

    invoke-virtual/range {p2 .. p9}, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->copy(ILandroid/content/ComponentName;ZJJ)Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    return p0
.end method

.method public final component2()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    return p0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    return-wide v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    return-wide v0
.end method

.method public final copy(ILandroid/content/ComponentName;ZJJ)Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;
    .locals 8

    new-instance p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    move-wide v6, p6

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;-><init>(ILandroid/content/ComponentName;ZJJ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;

    iget v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    iget v3, p1, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    iget-boolean v3, p1, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    iget-wide v5, p1, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    iget-wide p0, p1, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    return-wide v0
.end method

.method public final getStackedWidgetId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    return p0
.end method

.method public final getTime()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    return-wide v0
.end method

.method public final getVisibility()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/content/ComponentName;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    :cond_1
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-wide v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->stackedWidgetId:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->componentName:Landroid/content/ComponentName;

    iget-boolean v2, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->visibility:Z

    iget-wide v3, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->duration:J

    iget-wide v5, p0, Lcom/honeyspace/ui/common/intelligentPlatform/WidgetRotationData;->time:J

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v7, "WidgetRotationData(stackedWidgetId="

    invoke-direct {p0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", componentName="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", visibility="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", duration="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", time="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
