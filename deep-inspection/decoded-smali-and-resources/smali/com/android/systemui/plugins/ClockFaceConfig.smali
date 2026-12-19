.class public final Lcom/android/systemui/plugins/ClockFaceConfig;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final hasCustomPositionUpdatedAnimation:Z

.field private final hasCustomWeatherDataDisplay:Z

.field private final tickRate:Lcom/android/systemui/plugins/ClockTickRate;


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/plugins/ClockFaceConfig;-><init>(Lcom/android/systemui/plugins/ClockTickRate;ZZILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/systemui/plugins/ClockTickRate;ZZ)V
    .locals 1

    const-string v0, "tickRate"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    .line 4
    iput-boolean p2, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    .line 5
    iput-boolean p3, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/systemui/plugins/ClockTickRate;ZZILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    .line 6
    sget-object p1, Lcom/android/systemui/plugins/ClockTickRate;->PER_MINUTE:Lcom/android/systemui/plugins/ClockTickRate;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    const/4 v0, 0x0

    if-eqz p5, :cond_1

    move p2, v0

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    move p3, v0

    .line 7
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/plugins/ClockFaceConfig;-><init>(Lcom/android/systemui/plugins/ClockTickRate;ZZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/android/systemui/plugins/ClockFaceConfig;Lcom/android/systemui/plugins/ClockTickRate;ZZILjava/lang/Object;)Lcom/android/systemui/plugins/ClockFaceConfig;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-boolean p2, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/systemui/plugins/ClockFaceConfig;->copy(Lcom/android/systemui/plugins/ClockTickRate;ZZ)Lcom/android/systemui/plugins/ClockFaceConfig;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/android/systemui/plugins/ClockTickRate;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    return-object p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    return p0
.end method

.method public final copy(Lcom/android/systemui/plugins/ClockTickRate;ZZ)Lcom/android/systemui/plugins/ClockFaceConfig;
    .locals 0

    const-string p0, "tickRate"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/android/systemui/plugins/ClockFaceConfig;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/plugins/ClockFaceConfig;-><init>(Lcom/android/systemui/plugins/ClockTickRate;ZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/android/systemui/plugins/ClockFaceConfig;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/android/systemui/plugins/ClockFaceConfig;

    iget-object v1, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    iget-object v3, p1, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean v1, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    iget-boolean v3, p1, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    iget-boolean p1, p1, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getHasCustomPositionUpdatedAnimation()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    return p0
.end method

.method public final getHasCustomWeatherDataDisplay()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    return p0
.end method

.method public final getTickRate()Lcom/android/systemui/plugins/ClockTickRate;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    return-object p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v1, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v1, v2

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v2, p0

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->tickRate:Lcom/android/systemui/plugins/ClockTickRate;

    iget-boolean v1, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomWeatherDataDisplay:Z

    iget-boolean p0, p0, Lcom/android/systemui/plugins/ClockFaceConfig;->hasCustomPositionUpdatedAnimation:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "ClockFaceConfig(tickRate="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", hasCustomWeatherDataDisplay="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", hasCustomPositionUpdatedAnimation="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
