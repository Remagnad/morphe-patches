.class public final Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/common/utils/DisplayHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DisplayConnectInfo"
.end annotation


# instance fields
.field private final displayId:I

.field private final event:Lcom/honeyspace/common/utils/DisplayHelper$Event;


# direct methods
.method public constructor <init>(ILcom/honeyspace/common/utils/DisplayHelper$Event;)V
    .locals 1

    const-string v0, "event"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    iput-object p2, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;ILcom/honeyspace/common/utils/DisplayHelper$Event;ILjava/lang/Object;)Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget p1, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->copy(ILcom/honeyspace/common/utils/DisplayHelper$Event;)Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    return p0
.end method

.method public final component2()Lcom/honeyspace/common/utils/DisplayHelper$Event;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    return-object p0
.end method

.method public final copy(ILcom/honeyspace/common/utils/DisplayHelper$Event;)Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;
    .locals 0

    const-string p0, "event"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;-><init>(ILcom/honeyspace/common/utils/DisplayHelper$Event;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;

    iget v1, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    iget v3, p1, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    iget-object p1, p1, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getDisplayId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    return p0
.end method

.method public final getEvent()Lcom/honeyspace/common/utils/DisplayHelper$Event;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget v0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget v0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->displayId:I

    iget-object p0, p0, Lcom/honeyspace/common/utils/DisplayHelper$DisplayConnectInfo;->event:Lcom/honeyspace/common/utils/DisplayHelper$Event;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DisplayConnectInfo(displayId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", event="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
