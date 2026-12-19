.class public final Lcom/android/systemui/animation/back/BackTransformation;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private scale:F

.field private translateX:F

.field private translateY:F


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 1
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x7

    const/4 v5, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/systemui/animation/back/BackTransformation;-><init>(FFFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(FFF)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput p1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    .line 4
    iput p2, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    .line 5
    iput p3, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    return-void
.end method

.method public synthetic constructor <init>(FFFILkotlin/jvm/internal/f;)V
    .locals 1

    and-int/lit8 p5, p4, 0x1

    const/high16 v0, 0x7fc00000    # Float.NaN

    if-eqz p5, :cond_0

    move p1, v0

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    move p2, v0

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    move p3, v0

    .line 6
    :cond_2
    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/animation/back/BackTransformation;-><init>(FFF)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/android/systemui/animation/back/BackTransformation;FFFILjava/lang/Object;)Lcom/android/systemui/animation/back/BackTransformation;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget p3, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/systemui/animation/back/BackTransformation;->copy(FFF)Lcom/android/systemui/animation/back/BackTransformation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    return p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    return p0
.end method

.method public final copy(FFF)Lcom/android/systemui/animation/back/BackTransformation;
    .locals 0

    new-instance p0, Lcom/android/systemui/animation/back/BackTransformation;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/systemui/animation/back/BackTransformation;-><init>(FFF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/android/systemui/animation/back/BackTransformation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/android/systemui/animation/back/BackTransformation;

    iget v1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    iget v3, p1, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    iget v3, p1, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    iget p1, p1, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getScale()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    return p0
.end method

.method public final getTranslateX()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    return p0
.end method

.method public final getTranslateY()F
    .locals 0

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setScale(F)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    return-void
.end method

.method public final setTranslateX(F)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    return-void
.end method

.method public final setTranslateY(F)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateX:F

    iget v1, p0, Lcom/android/systemui/animation/back/BackTransformation;->translateY:F

    iget p0, p0, Lcom/android/systemui/animation/back/BackTransformation;->scale:F

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "BackTransformation(translateX="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", translateY="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ", scale="

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
