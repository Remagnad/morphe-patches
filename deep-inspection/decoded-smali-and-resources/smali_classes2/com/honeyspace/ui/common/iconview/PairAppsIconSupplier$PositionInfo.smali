.class public final Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PositionInfo"
.end annotation


# instance fields
.field private final centerArea:F

.field private final centerMargin:F

.field private final childIconSize:F

.field private final parentIconSize:I

.field private final startMargin:F


# direct methods
.method public constructor <init>(IFFFF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    iput p2, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    iput p3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    iput p4, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    iput p5, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;IFFFFILjava/lang/Object;)Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    :cond_4
    move v2, p5

    move-object p2, p0

    move p3, p1

    move p4, p7

    move p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->copy(IFFFF)Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    return p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    return p0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    return p0
.end method

.method public final component5()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    return p0
.end method

.method public final copy(IFFFF)Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;
    .locals 6

    new-instance p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;-><init>(IFFFF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    iget p1, p1, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCenterArea()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    return p0
.end method

.method public final getCenterMargin()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    return p0
.end method

.method public final getChildIconSize()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    return p0
.end method

.method public final getParentIconSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    return p0
.end method

.method public final getStartMargin()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->parentIconSize:I

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->childIconSize:F

    iget v2, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerArea:F

    iget v3, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->centerMargin:F

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/PairAppsIconSupplier$PositionInfo;->startMargin:F

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "PositionInfo(parentIconSize="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", childIconSize="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", centerArea="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", centerMargin="

    const-string v1, ", startMargin="

    invoke-static {v4, v2, v0, v3, v1}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
