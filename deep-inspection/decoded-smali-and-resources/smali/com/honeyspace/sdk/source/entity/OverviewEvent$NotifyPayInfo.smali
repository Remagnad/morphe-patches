.class public final Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/entity/OverviewEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/OverviewEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NotifyPayInfo"
.end annotation


# instance fields
.field private final isShowing:Z

.field private final width:I


# direct methods
.method public constructor <init>(ZI)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    iput p2, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;ZIILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->copy(ZI)Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    return p0
.end method

.method public final copy(ZI)Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;-><init>(ZI)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    iget p1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    return p0
.end method

.method public hashCode()I
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    invoke-static {p0}, Ljava/lang/Integer;->hashCode(I)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isShowing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->isShowing:Z

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$NotifyPayInfo;->width:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NotifyPayInfo(isShowing="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", width="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
