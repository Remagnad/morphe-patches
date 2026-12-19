.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final confidence:F
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "confidence"
    .end annotation
.end field

.field private final timestamp:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "wakeup_timestamp"
    .end annotation
.end field

.field private final wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "wakeup_event_category"
    .end annotation

    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractMapper;
        value = Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventStateMapper;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 7

    .line 1
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x7

    const/4 v6, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JF)V
    .locals 1

    const-string v0, "wakeupEventState"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    .line 4
    iput-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    .line 5
    iput p4, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JFILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    .line 6
    sget-object p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    const-wide/16 p2, -0x1

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    const/high16 p4, -0x40800000    # -1.0f

    .line 7
    :cond_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JFILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    :cond_1
    and-int/lit8 p5, p5, 0x4

    if-eqz p5, :cond_2

    iget p4, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    :cond_2
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JF)Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    return-wide v0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    return p0
.end method

.method public final copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JF)Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;
    .locals 0

    const-string p0, "wakeupEventState"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;JF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    iget p1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getConfidence()F
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    return p0
.end method

.method public final getTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    return-wide v0
.end method

.method public final getWakeupEventState()Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "WakeTime(wakeupEventState="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->wakeupEventState:Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeupEventState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", timestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->timestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", confidence="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/sleep/model/WakeTime;->confidence:F

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const/16 p0, 0x29

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
