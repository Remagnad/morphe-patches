.class public final Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/floating/FloatingIconView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ScreenProfile"
.end annotation


# instance fields
.field private final aspectRatio:F

.field private final height:I

.field private final isLandscape:Z

.field private final width:I


# direct methods
.method public constructor <init>(IIZF)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    iput p2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    iput-boolean p3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    iput p4, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;IIZFILjava/lang/Object;)Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-boolean p3, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->copy(IIZF)Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    return p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    return p0
.end method

.method public final component3()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    return p0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    return p0
.end method

.method public final copy(IIZF)Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;
    .locals 0

    new-instance p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;-><init>(IIZF)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    iget v3, p1, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    iget v3, p1, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-boolean v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    iget-boolean v3, p1, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    if-eq v1, v3, :cond_4

    return v2

    :cond_4
    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    iget p1, p1, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAspectRatio()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    return p0
.end method

.method public final getHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    return p0
.end method

.method public final getWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    :cond_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final isLandscape()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->width:I

    iget v1, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->height:I

    iget-boolean v2, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->isLandscape:Z

    iget p0, p0, Lcom/honeyspace/transition/floating/FloatingIconView$ScreenProfile;->aspectRatio:F

    const-string v3, "ScreenProfile(width="

    const-string v4, ", height="

    const-string v5, ", isLandscape="

    invoke-static {v3, v0, v4, v1, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", aspectRatio="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
