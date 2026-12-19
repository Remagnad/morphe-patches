.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final confidence:F
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "confidence"
    .end annotation
.end field

.field private final placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "place_category"
    .end annotation

    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractMapper;
        value = Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategoryMapper;
    .end annotation
.end field

.field private final placeId:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "place_id"
    .end annotation
.end field

.field private final time:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "time"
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
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1f

    const/4 v9, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v9}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;FILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;F)V
    .locals 1

    const-string v0, "placeCategory"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "timezone"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    .line 4
    iput-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    .line 5
    iput-wide p4, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    .line 6
    iput-object p6, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    .line 7
    iput p7, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;FILkotlin/jvm/internal/f;)V
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    .line 8
    sget-object p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    const-wide/16 v0, -0x1

    if-eqz p9, :cond_1

    move-wide v2, v0

    goto :goto_0

    :cond_1
    move-wide v2, p2

    :goto_0
    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    move-wide v0, p4

    :goto_1
    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    const-string p6, "UNKNOWN"

    :cond_3
    move-object p9, p6

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    const/high16 p7, -0x40800000    # -1.0f

    :cond_4
    move v4, p7

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v2

    move-wide p6, v0

    move-object p8, p9

    move p9, v4

    .line 9
    invoke-direct/range {p2 .. p9}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;F)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;FILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-wide p4, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    :cond_2
    move-wide v2, p4

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget-object p6, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    :cond_3
    move-object p9, p6

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p7, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    :cond_4
    move v4, p7

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move-wide p6, v2

    move-object p8, p9

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;F)Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()F
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    return p0
.end method

.method public final copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;F)Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;
    .locals 8

    const-string p0, "placeCategory"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "timezone"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v6, p6

    move v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;JJLjava/lang/String;F)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    iget p1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getConfidence()F
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    return p0
.end method

.method public final getPlaceCategory()Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    return-object p0
.end method

.method public final getPlaceId()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    return-wide v0
.end method

.method public final getTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    return-wide v0
.end method

.method public final getTimezone()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AltPlaceEvent(placeCategory="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeCategory:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/PlaceCategory;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", placeId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->placeId:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->time:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", timezone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->timezone:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", confidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/AltPlaceEvent;->confidence:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
