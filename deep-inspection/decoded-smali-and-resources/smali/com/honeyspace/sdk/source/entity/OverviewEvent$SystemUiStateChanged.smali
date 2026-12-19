.class public final Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;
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
    name = "SystemUiStateChanged"
.end annotation


# instance fields
.field private final stateFlags:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;JILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;
    .locals 0

    and-int/lit8 p3, p3, 0x1

    if-eqz p3, :cond_0

    iget-wide p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->copy(J)Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    return-wide v0
.end method

.method public final copy(J)Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;-><init>(J)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;

    iget-wide v3, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    iget-wide p0, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    cmp-long p0, v3, p0

    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getStateFlags()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-wide v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$SystemUiStateChanged;->stateFlags:J

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "SystemUiStateChanged(stateFlags="

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
