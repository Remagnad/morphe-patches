.class public final Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private cdl:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private collectionId:Ljava/lang/String;

.field private time:J

.field private timezone:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/util/List;JLjava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;J",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const-string v0, "collectionId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cdl"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "timezone"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    .line 3
    iput-object p2, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    .line 4
    iput-wide p3, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    .line 5
    iput-object p5, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/util/List;JLjava/lang/String;ILkotlin/jvm/internal/f;)V
    .locals 6

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    const-string p1, ""

    :cond_0
    move-object v1, p1

    and-int/lit8 p1, p6, 0x4

    if-eqz p1, :cond_1

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p3

    :cond_1
    move-wide v3, p3

    and-int/lit8 p1, p6, 0x8

    if-eqz p1, :cond_2

    .line 7
    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/TimeZone;->getID()Ljava/lang/String;

    move-result-object p5

    const-string p1, "getDefault().id"

    invoke-static {p5, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_2
    move-object v5, p5

    move-object v0, p0

    move-object v2, p2

    .line 8
    invoke-direct/range {v0 .. v5}, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;-><init>(Ljava/lang/String;Ljava/util/List;JLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;Ljava/lang/String;Ljava/util/List;JLjava/lang/String;ILjava/lang/Object;)Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget-object p5, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    :cond_3
    move-object v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-wide p5, v0

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->copy(Ljava/lang/String;Ljava/util/List;JLjava/lang/String;)Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    return-object p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Ljava/util/List;JLjava/lang/String;)Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;J",
            "Ljava/lang/String;",
            ")",
            "Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;"
        }
    .end annotation

    const-string p0, "collectionId"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "cdl"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "timezone"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;-><init>(Ljava/lang/String;Ljava/util/List;JLjava/lang/String;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    iget-object v3, p1, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    iget-wide v5, p1, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    iget-object p1, p1, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getCdl()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    return-object p0
.end method

.method public final getCollectionId()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    return-object p0
.end method

.method public final getTime()J
    .locals 2

    iget-wide v0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    return-wide v0
.end method

.method public final getTimezone()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Lcom/honeyspace/ui/common/parser/a;->d(Ljava/util/List;II)I

    move-result v0

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setCdl(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    return-void
.end method

.method public final setCollectionId(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    return-void
.end method

.method public final setTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    return-void
.end method

.method public final setTimezone(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "MultiCollectionLog(collectionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->collectionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", cdl="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->cdl:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->time:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", timezone="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/samsung/android/rubin/sdk/module/generalcollection/model/MultiCollectionLog;->timezone:Ljava/lang/String;

    const/16 v1, 0x29

    invoke-static {v0, p0, v1}, Li4/e;->k(Ljava/lang/StringBuilder;Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
