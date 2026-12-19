.class public final Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final analyzedTimestamp:J
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "analyzed_timestamp"
    .end annotation
.end field

.field private final data:Ljava/lang/String;
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "data"
    .end annotation
.end field

.field private final dataName:Ljava/lang/String;
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "data_name"
    .end annotation
.end field

.field private final dataVersion:I
    .annotation runtime Lcom/samsung/android/rubin/sdk/common/ContractKey;
        key = "data_version"
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 1
    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xf

    const/4 v7, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;-><init>(Ljava/lang/String;JILjava/lang/String;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;JILjava/lang/String;)V
    .locals 1

    const-string v0, "dataName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "data"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    .line 4
    iput-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    .line 5
    iput p4, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    .line 6
    iput-object p5, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;JILjava/lang/String;ILkotlin/jvm/internal/f;)V
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    const-string p1, "UNKNOWN"

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    const-wide/16 p2, -0x1

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    const/4 p4, -0x1

    :cond_2
    move p7, p4

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    const-string p5, "{}"

    :cond_3
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move p6, p7

    move-object p7, v2

    .line 7
    invoke-direct/range {p2 .. p7}, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;-><init>(Ljava/lang/String;JILjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;Ljava/lang/String;JILjava/lang/String;ILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-wide p2, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p4, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    :cond_2
    move p7, p4

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p5, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    :cond_3
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move p6, p7

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->copy(Ljava/lang/String;JILjava/lang/String;)Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    return-wide v0
.end method

.method public final component3()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    return p0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;JILjava/lang/String;)Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;
    .locals 6

    const-string p0, "dataName"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "data"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;-><init>(Ljava/lang/String;JILjava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    iget v3, p1, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    iget-object p1, p1, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAnalyzedTimestamp()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    return-wide v0
.end method

.method public final getData()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    return-object p0
.end method

.method public final getDataName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    return-object p0
.end method

.method public final getDataVersion()I
    .locals 0

    iget p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget v1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RunestoneOdmResult(dataName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", analyzedTimestamp="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->analyzedTimestamp:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", dataVersion="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->dataVersion:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", data="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/odm/RunestoneOdmResult;->data:Ljava/lang/String;

    const/16 v1, 0x29

    invoke-static {v0, p0, v1}, Li4/e;->k(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
