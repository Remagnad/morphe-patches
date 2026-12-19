.class public final Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;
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
    name = "FloatingTaskbarGestureProgressChanged"
.end annotation


# instance fields
.field private final progress:F


# direct methods
.method public constructor <init>(F)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;FILjava/lang/Object;)Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    iget p1, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->copy(F)Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    return p0
.end method

.method public final copy(F)Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;

    invoke-direct {p0, p1}, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;-><init>(F)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    iget p1, p1, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_2

    return v2

    :cond_2
    return v0
.end method

.method public final getProgress()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    return p0
.end method

.method public hashCode()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/OverviewEvent$FloatingTaskbarGestureProgressChanged;->progress:F

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FloatingTaskbarGestureProgressChanged(progress="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
