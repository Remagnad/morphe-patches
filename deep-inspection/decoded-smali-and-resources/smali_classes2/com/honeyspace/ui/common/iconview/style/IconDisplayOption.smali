.class public final Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private iconDrawablePadding:F

.field private iconDrawablePaddingLand:F

.field private iconSize:F

.field private iconSizeLand:F

.field private iconTextSize:F

.field private iconTextSizeLand:F


# direct methods
.method public constructor <init>()V
    .locals 9

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x3f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(FFFFFF)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    .line 4
    iput p2, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    .line 5
    iput p3, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    .line 6
    iput p4, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    .line 7
    iput p5, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    .line 8
    iput p6, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    return-void
.end method

.method public synthetic constructor <init>(FFFFFFILkotlin/jvm/internal/f;)V
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    const p1, 0x3da1cac1    # 0.079f

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    const p2, 0x3d4ccccd    # 0.05f

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    const p3, 0x3c23d70a    # 0.01f

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    const p4, 0x3c343958    # 0.011f

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    const p5, 0x413ccccd    # 11.8f

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    const/high16 p6, 0x41300000    # 11.0f

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    .line 9
    invoke-direct/range {p2 .. p8}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;FFFFFFILjava/lang/Object;)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->copy(FFFFFF)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    return p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    return p0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    return p0
.end method

.method public final component5()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    return p0
.end method

.method public final component6()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    return p0
.end method

.method public final copy(FFFFFF)Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 7

    new-instance p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    iget v3, p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    iget p1, p1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getIconDrawablePadding()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    return p0
.end method

.method public final getIconDrawablePaddingLand()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    return p0
.end method

.method public final getIconSize()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    return p0
.end method

.method public final getIconSizeLand()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    return p0
.end method

.method public final getIconTextSize()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    return p0
.end method

.method public final getIconTextSizeLand()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setIconDrawablePadding(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    return-void
.end method

.method public final setIconDrawablePaddingLand(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    return-void
.end method

.method public final setIconSize(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    return-void
.end method

.method public final setIconSizeLand(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    return-void
.end method

.method public final setIconTextSize(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    return-void
.end method

.method public final setIconTextSizeLand(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSize:F

    iget v1, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconSizeLand:F

    iget v2, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePadding:F

    iget v3, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconDrawablePaddingLand:F

    iget v4, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSize:F

    iget p0, p0, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;->iconTextSizeLand:F

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "IconDisplayOption(iconSize="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", iconSizeLand="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", iconDrawablePadding="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", iconDrawablePaddingLand="

    const-string v1, ", iconTextSize="

    invoke-static {v5, v2, v0, v3, v1}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", iconTextSizeLand="

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
