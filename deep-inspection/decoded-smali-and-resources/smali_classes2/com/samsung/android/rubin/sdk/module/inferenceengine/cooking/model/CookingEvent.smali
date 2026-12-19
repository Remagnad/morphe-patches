.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final confidence:F
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "confidence"
    .end annotation
.end field

.field private final cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "state"
    .end annotation

    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractMapper;
        value = Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingStateMapper;
    .end annotation
.end field

.field private final expiredTime:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "expired_time"
    .end annotation
.end field

.field private final timestamp:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "timestamp"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 1
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xf

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJF)V
    .locals 1

    const-string v0, "cookingState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    .line 4
    iput-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    .line 5
    iput-wide p4, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    .line 6
    iput p6, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJFILkotlin/jvm/internal/f;)V
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    .line 7
    sget-object p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    const-wide/16 v0, -0x1

    if-eqz p8, :cond_1

    move-wide v2, v0

    goto :goto_0

    :cond_1
    move-wide v2, p2

    :goto_0
    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    move-wide v0, p4

    :goto_1
    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    const/high16 p6, -0x40800000    # -1.0f

    :cond_3
    move p8, p6

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v2

    move-wide p6, v0

    .line 8
    invoke-direct/range {p2 .. p8}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJFILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-wide p4, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    :cond_2
    move-wide v2, p4

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p6, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    :cond_3
    move p8, p6

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move-wide p6, v2

    invoke-virtual/range {p2 .. p8}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJF)Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    return-wide v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    return-wide v0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    return p0
.end method

.method public final copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJF)Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;
    .locals 7

    const-string p0, "cookingState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;JJF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    iget p1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getConfidence()F
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    return p0
.end method

.method public final getCookingState()Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    return-object p0
.end method

.method public final getExpiredTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    return-wide v0
.end method

.method public final getTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CookingEvent(cookingState="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->cookingState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", timestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", expiredTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->expiredTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", confidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/cooking/model/CookingEvent;->confidence:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
