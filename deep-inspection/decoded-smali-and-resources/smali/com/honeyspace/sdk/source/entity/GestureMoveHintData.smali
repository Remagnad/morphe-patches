.class public final Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final distanceX:I

.field private final distanceY:I

.field private final duration:J

.field private final id:I


# direct methods
.method public constructor <init>(IIIJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    iput p2, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    iput p3, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    iput-wide p4, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;IIIJILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-wide p4, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    :cond_3
    move-wide v1, p4

    move-object p2, p0

    move p3, p1

    move p4, p7

    move p5, v0

    move-wide p6, v1

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->copy(IIIJ)Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    return p0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    return p0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    return-wide v0
.end method

.method public final copy(IIIJ)Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;
    .locals 6

    new-instance p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;-><init>(IIIJ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    iget v3, p1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    iget-wide p0, p1, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getDistanceX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    return p0
.end method

.method public final getDistanceY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    return p0
.end method

.method public final getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    return-wide v0
.end method

.method public final getId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-wide v1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->id:I

    iget v1, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceX:I

    iget v2, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->distanceY:I

    iget-wide v3, p0, Lcom/honeyspace/sdk/source/entity/GestureMoveHintData;->duration:J

    const-string p0, "GestureMoveHintData(id="

    const-string v5, ", distanceX="

    const-string v6, ", distanceY="

    invoke-static {p0, v0, v5, v1, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", duration="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
