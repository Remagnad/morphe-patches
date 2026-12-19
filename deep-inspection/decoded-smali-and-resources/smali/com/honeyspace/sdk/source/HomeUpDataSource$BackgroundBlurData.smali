.class public final Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/HomeUpDataSource$HomeUpData;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/HomeUpDataSource;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BackgroundBlurData"
.end annotation


# instance fields
.field private final enabled:Z

.field private final removeAllBlur:Z

.field private final scaleFactor:F


# direct methods
.method public constructor <init>(ZFZ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    iput p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;ZFZILjava/lang/Object;)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-boolean p1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->copy(ZFZ)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    return p0
.end method

.method public final copy(ZFZ)Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;
    .locals 0

    new-instance p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;-><init>(ZFZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;

    iget-boolean v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    iget-boolean v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    iget v3, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    iget-boolean p1, p1, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    if-eq p0, p1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    return p0
.end method

.method public final getRemoveAllBlur()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    return p0
.end method

.method public final getScaleFactor()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    return p0
.end method

.method public hashCode()I
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v0, v1

    :cond_0
    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    const/16 v3, 0x1f

    invoke-static {v2, v0, v3}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move v1, p0

    :goto_0
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget-boolean v0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->enabled:Z

    iget v1, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->scaleFactor:F

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/HomeUpDataSource$BackgroundBlurData;->removeAllBlur:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "BackgroundBlurData(enabled="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", scaleFactor="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", removeAllBlur="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-static {v2, p0, v0}, Lcom/honeyspace/ui/common/parser/a;->n(Ljava/lang/StringBuilder;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
