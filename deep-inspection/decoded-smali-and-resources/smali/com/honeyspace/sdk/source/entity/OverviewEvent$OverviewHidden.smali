.class public final Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;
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
    name = "OverviewHidden"
.end annotation


# instance fields
.field private final triggeredFromAltTab:Z

.field private final triggeredFromHomeKey:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;ZZILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->copy(ZZ)Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    return p0
.end method

.method public final component2()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    return p0
.end method

.method public final copy(ZZ)Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;-><init>(ZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    if-eq p0, p1, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getTriggeredFromAltTab()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    return p0
.end method

.method public final getTriggeredFromHomeKey()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    return p0
.end method

.method public hashCode()I
    .locals 2

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v1, p0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromAltTab:Z

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$OverviewHidden;->triggeredFromHomeKey:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "OverviewHidden(triggeredFromAltTab="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", triggeredFromHomeKey="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
