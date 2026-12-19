.class public final Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/OverlayAppsHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SaLoggingInfo"
.end annotation


# instance fields
.field private dimension:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private eventId:Ljava/lang/String;

.field private longValue:J

.field private screenId:Ljava/lang/String;

.field private stringValue:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "screenId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventId"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stringValue"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dimension"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    .line 5
    iput-wide p3, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    .line 6
    iput-object p5, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    .line 7
    iput-object p6, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/f;)V
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    .line 8
    sget-object p1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-static {p1}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->access$getScreenId(Lcom/honeyspace/common/utils/OverlayAppsHelper;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    and-int/lit8 p8, p7, 0x2

    const-string v0, ""

    if-eqz p8, :cond_1

    move-object p8, v0

    goto :goto_0

    :cond_1
    move-object p8, p2

    :goto_0
    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    const-wide/16 p3, -0x1

    :cond_2
    move-wide v1, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    move-object v0, p5

    :goto_1
    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    .line 9
    new-instance p6, Ljava/util/LinkedHashMap;

    invoke-direct {p6}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_4
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-wide p5, v1

    move-object p7, v0

    move-object p8, v3

    .line 10
    invoke-direct/range {p2 .. p8}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-object p2, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    :cond_1
    move-object p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p5, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    :cond_3
    move-object v2, p5

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p6, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    :cond_4
    move-object v3, p6

    move-object p2, p0

    move-object p3, p1

    move-object p4, p8

    move-wide p5, v0

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->copy(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    return-wide v0
.end method

.method public final component4()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    return-object p0
.end method

.method public final component5()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;"
        }
    .end annotation

    const-string p0, "screenId"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "eventId"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "stringValue"

    invoke-static {p5, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "dimension"

    invoke-static {p6, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-wide v3, p3

    move-object v5, p5

    move-object v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    iget-object v1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    iget-wide v5, p1, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    iget-object p1, p1, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDimension()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    return-object p0
.end method

.method public final getEventId()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    return-object p0
.end method

.method public final getLongValue()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    return-wide v0
.end method

.method public final getScreenId()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    return-object p0
.end method

.method public final getStringValue()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    return-object p0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-wide v1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setDimension(Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    return-void
.end method

.method public final setEventId(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    return-void
.end method

.method public final setLongValue(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    return-void
.end method

.method public final setScreenId(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    return-void
.end method

.method public final setStringValue(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->screenId:Ljava/lang/String;

    iget-object v1, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->eventId:Ljava/lang/String;

    iget-wide v2, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->longValue:J

    iget-object v4, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->stringValue:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->dimension:Ljava/util/Map;

    const-string v5, "SaLoggingInfo(screenId="

    const-string v6, ", eventId="

    const-string v7, ", longValue="

    invoke-static {v5, v0, v6, v1, v7}, Li4/e;->m(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", stringValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", dimension="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
