.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final latitude:D
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "latitude"
    .end annotation
.end field

.field private final longitude:D
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "longitude"
    .end annotation
.end field

.field private final timestamp:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "timestamp"
    .end annotation
.end field

.field private final timezone:Ljava/lang/String;
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "timezone_id"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 10

    .line 1
    const-wide/16 v1, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/16 v8, 0xf

    const/4 v9, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v9}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;-><init>(DDJLjava/lang/String;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(DDJLjava/lang/String;)V
    .locals 1

    const-string v0, "timezone"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-wide p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    .line 4
    iput-wide p3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    .line 5
    iput-wide p5, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    .line 6
    iput-object p7, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(DDJLjava/lang/String;ILkotlin/jvm/internal/f;)V
    .locals 2

    and-int/lit8 p9, p8, 0x1

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    if-eqz p9, :cond_0

    move-wide p1, v0

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    move-wide p3, v0

    :cond_1
    and-int/lit8 p9, p8, 0x4

    if-eqz p9, :cond_2

    const-wide/16 p5, -0x1

    :cond_2
    and-int/lit8 p8, p8, 0x8

    if-eqz p8, :cond_3

    const-string p7, "UNKNOWN"

    .line 7
    :cond_3
    invoke-direct/range {p0 .. p7}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;-><init>(DDJLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;DDJLjava/lang/String;ILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;
    .locals 8

    move-object v0, p0

    and-int/lit8 v1, p8, 0x1

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    goto :goto_0

    :cond_0
    move-wide v1, p1

    :goto_0
    and-int/lit8 v3, p8, 0x2

    if-eqz v3, :cond_1

    iget-wide v3, v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    goto :goto_1

    :cond_1
    move-wide v3, p3

    :goto_1
    and-int/lit8 v5, p8, 0x4

    if-eqz v5, :cond_2

    iget-wide v5, v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    goto :goto_2

    :cond_2
    move-wide v5, p5

    :goto_2
    and-int/lit8 v7, p8, 0x8

    if-eqz v7, :cond_3

    iget-object v7, v0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    goto :goto_3

    :cond_3
    move-object v7, p7

    :goto_3
    move-wide p1, v1

    move-wide p3, v3

    move-wide p5, v5

    move-object p7, v7

    invoke-virtual/range {p0 .. p7}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->copy(DDJLjava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()D
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    return-wide v0
.end method

.method public final component2()D
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(DDJLjava/lang/String;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;
    .locals 8

    const-string p0, "timezone"

    invoke-static {p7, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-wide v5, p5

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;-><init>(DDJLjava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;

    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Double;->compare(DD)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    iget-object p1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getLatitude()D
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    return-wide v0
.end method

.method public final getLongitude()D
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    return-wide v0
.end method

.method public final getTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    return-wide v0
.end method

.method public final getTimezone()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    invoke-static {v0, v1}, Ljava/lang/Double;->hashCode(D)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    invoke-static {v1, v2}, Ljava/lang/Double;->hashCode(D)I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-wide v2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    const/16 v0, 0x1f

    invoke-static {v2, v3, v1, v0}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TripLocation(latitude="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->latitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", longitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->longitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", timestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", timezone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/trip/model/TripLocation;->timezone:Ljava/lang/String;

    const/16 v1, 0x29

    invoke-static {v0, p0, v1}, Li4/e;->k(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
