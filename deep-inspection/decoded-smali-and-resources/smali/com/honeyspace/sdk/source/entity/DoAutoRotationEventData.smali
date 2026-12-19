.class public final Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final componentName:Landroid/content/ComponentName;

.field private final duration:J

.field private final id:I

.field private final isVisible:Z


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xf

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;-><init>(ILandroid/content/ComponentName;JZILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(ILandroid/content/ComponentName;JZ)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    .line 4
    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    .line 5
    iput-wide p3, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    .line 6
    iput-boolean p5, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    return-void
.end method

.method public synthetic constructor <init>(ILandroid/content/ComponentName;JZILkotlin/jvm/internal/f;)V
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    const/4 p1, -0x1

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    const/4 p2, 0x0

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    const-wide/16 p3, 0x0

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    const/4 p5, 0x0

    :cond_3
    move v2, p5

    move-object p2, p0

    move p3, p1

    move-object p4, p7

    move-wide p5, v0

    move p7, v2

    .line 7
    invoke-direct/range {p2 .. p7}, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;-><init>(ILandroid/content/ComponentName;JZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;ILandroid/content/ComponentName;JZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-boolean p5, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    :cond_3
    move v2, p5

    move-object p2, p0

    move p3, p1

    move-object p4, p7

    move-wide p5, v0

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->copy(ILandroid/content/ComponentName;JZ)Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    return p0
.end method

.method public final component2()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    return-wide v0
.end method

.method public final component4()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    return p0
.end method

.method public final copy(ILandroid/content/ComponentName;JZ)Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;
    .locals 6

    new-instance p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;-><init>(ILandroid/content/ComponentName;JZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    iget-wide v5, p1, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    if-eq p0, p1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    return-wide v0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Landroid/content/ComponentName;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    :cond_1
    add-int/2addr v0, p0

    return v0
.end method

.method public final isVisible()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->id:I

    iget-object v1, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->componentName:Landroid/content/ComponentName;

    iget-wide v2, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->duration:J

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/DoAutoRotationEventData;->isVisible:Z

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "DoAutoRotationEventData(id="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", componentName="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", duration="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", isVisible="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
