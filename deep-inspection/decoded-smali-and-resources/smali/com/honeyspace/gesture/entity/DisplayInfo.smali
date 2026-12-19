.class public final Lcom/honeyspace/gesture/entity/DisplayInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final displayCutout:Landroid/view/DisplayCutout;

.field private final displayId:I

.field private final displaySize:Landroid/graphics/Point;

.field private final isNavCanMove:Z

.field private final isTablet:Z

.field private final rotation:I


# direct methods
.method public constructor <init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZ)V
    .locals 1

    const-string v0, "displaySize"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    iput p2, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    iput-object p3, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    iput-object p4, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    iput-boolean p5, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    iput-boolean p6, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/gesture/entity/DisplayInfo;IILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZILjava/lang/Object;)Lcom/honeyspace/gesture/entity/DisplayInfo;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-object p4, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    :cond_3
    move-object v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-boolean p5, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    :cond_4
    move v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    :cond_5
    move v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move-object p5, v0

    move-object p6, v1

    move p7, v2

    move p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/honeyspace/gesture/entity/DisplayInfo;->copy(IILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZ)Lcom/honeyspace/gesture/entity/DisplayInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    return p0
.end method

.method public final component3()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final component4()Landroid/view/DisplayCutout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    return-object p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    return p0
.end method

.method public final component6()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    return p0
.end method

.method public final copy(IILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZ)Lcom/honeyspace/gesture/entity/DisplayInfo;
    .locals 7

    const-string p0, "displaySize"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/gesture/entity/DisplayInfo;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    move v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/gesture/entity/DisplayInfo;-><init>(IILandroid/graphics/Point;Landroid/view/DisplayCutout;ZZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/gesture/entity/DisplayInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/gesture/entity/DisplayInfo;

    iget v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    iget v3, p1, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    iget-object v3, p1, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    iget-boolean v3, p1, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    iget-boolean p1, p1, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    if-eq p0, p1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getDisplayCutout()Landroid/view/DisplayCutout;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    return-object p0
.end method

.method public final getDisplayId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    return p0
.end method

.method public final getDisplaySize()Landroid/graphics/Point;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    return-object p0
.end method

.method public final getRotation()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    invoke-virtual {v1}, Landroid/graphics/Point;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-object v0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->hashCode()I

    move-result v0

    :goto_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean v0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    move v0, v2

    :cond_1
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move v2, p0

    :goto_1
    add-int/2addr v1, v2

    return v1
.end method

.method public final isNavCanMove()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    return p0
.end method

.method public final isTablet()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->rotation:I

    iget v1, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayId:I

    iget-object v2, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displaySize:Landroid/graphics/Point;

    iget-object v3, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->displayCutout:Landroid/view/DisplayCutout;

    iget-boolean v4, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isNavCanMove:Z

    iget-boolean p0, p0, Lcom/honeyspace/gesture/entity/DisplayInfo;->isTablet:Z

    const-string v5, "DisplayInfo(rotation="

    const-string v6, ", displayId="

    const-string v7, ", displaySize="

    invoke-static {v5, v0, v6, v1, v7}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", displayCutout="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isNavCanMove="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", isTablet="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
