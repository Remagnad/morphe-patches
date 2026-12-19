.class public final Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "state"
    .end annotation

    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractMapper;
        value = Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaStateMapper;
    .end annotation
.end field

.field private final time:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "time"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 1
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;JILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;J)V
    .locals 1

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    .line 4
    iput-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    return-void
.end method

.method public synthetic constructor <init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;JILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 5
    sget-object p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;->UNKNOWN:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    const-wide/16 p2, -0x1

    .line 6
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;J)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;JILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    :cond_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_1

    iget-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;J)Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    return-wide v0
.end method

.method public final copy(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;J)Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;
    .locals 0

    const-string p0, "state"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;

    invoke-direct {p0, p1, p2, p3}, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;-><init>(Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;J)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    iget-wide p0, p1, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getState()Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    return-object p0
.end method

.method public final getTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DailyLivingAreaEvent(state="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->state:Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/inferenceengine/place/model/DailyLivingAreaEvent;->time:J

    const/16 p0, 0x29

    invoke-static {v0, v1, v2, p0}, Li4/e;->j(Ljava/lang/StringBuilder;JC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
