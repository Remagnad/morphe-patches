.class public abstract Lzk/b;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public a:F

.field public b:F

.field public c:F

.field public d:F

.field public e:F

.field public f:F

.field public g:F

.field public h:Z

.field public i:I

.field public final synthetic j:Lzk/g;


# direct methods
.method public constructor <init>(Lzk/g;)V
    .locals 0

    iput-object p1, p0, Lzk/b;->j:Lzk/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 p1, -0x40800000    # -1.0f

    iput p1, p0, Lzk/b;->b:F

    iput p1, p0, Lzk/b;->c:F

    iput p1, p0, Lzk/b;->d:F

    iput p1, p0, Lzk/b;->e:F

    const/4 p1, 0x0

    iput p1, p0, Lzk/b;->f:F

    iput p1, p0, Lzk/b;->g:F

    const/4 p1, 0x0

    iput-boolean p1, p0, Lzk/b;->h:Z

    const/4 p1, -0x1

    iput p1, p0, Lzk/b;->i:I

    return-void
.end method


# virtual methods
.method public final a(FF)Z
    .locals 4

    iget v0, p0, Lzk/b;->i:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget v0, p0, Lzk/b;->c:F

    goto :goto_0

    :cond_0
    iget v0, p0, Lzk/b;->d:F

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "is RevolveThreshold  mDir="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Lzk/b;->i:I

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " Move Length : "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p0, "    Threshold : "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Edge.CocktailBarGestureDetector"

    invoke-static {v0, p0}, Lcom/samsung/android/util/SemLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    cmpl-float p0, p0, p2

    if-ltz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    return v1
.end method

.method public final b(FF)V
    .locals 5

    iget v0, p0, Lzk/b;->a:F

    cmpl-float v1, v0, p1

    const/high16 v2, 0x40a00000    # 5.0f

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-lez v1, :cond_1

    iget v0, p0, Lzk/b;->i:I

    if-eq v0, v3, :cond_3

    iget v1, p0, Lzk/b;->d:F

    sub-float/2addr v1, p1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    if-ne v0, v4, :cond_0

    iput-boolean v4, p0, Lzk/b;->h:Z

    :cond_0
    iput v3, p0, Lzk/b;->i:I

    goto :goto_0

    :cond_1
    cmpg-float v0, v0, p1

    if-gez v0, :cond_3

    iget v0, p0, Lzk/b;->i:I

    if-eq v0, v4, :cond_3

    iget v1, p0, Lzk/b;->c:F

    sub-float v1, p1, v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    if-ne v0, v3, :cond_2

    iput-boolean v4, p0, Lzk/b;->h:Z

    :cond_2
    iput v4, p0, Lzk/b;->i:I

    :cond_3
    :goto_0
    iput p1, p0, Lzk/b;->a:F

    iget v0, p0, Lzk/b;->c:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_4

    iput p1, p0, Lzk/b;->c:F

    goto :goto_1

    :cond_4
    iget v0, p0, Lzk/b;->d:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_5

    iput p1, p0, Lzk/b;->d:F

    :cond_5
    :goto_1
    iget v0, p0, Lzk/b;->i:I

    if-ne v0, v4, :cond_6

    iget v0, p0, Lzk/b;->c:F

    goto :goto_2

    :cond_6
    iget v0, p0, Lzk/b;->d:F

    :goto_2
    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lzk/b;->f:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lzk/b;->f:F

    iget v0, p0, Lzk/b;->g:F

    iget v1, p0, Lzk/b;->e:F

    sub-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    iput p2, p0, Lzk/b;->g:F

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "_recordLongestGesture revolveAxis="

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string p1, ",mDir="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lzk/b;->i:I

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",mChangedDirection="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean p0, p0, Lzk/b;->h:Z

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Edge.CocktailBarGestureDetector"

    invoke-static {p1, p0}, Lcom/samsung/android/util/SemLog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final c(FF)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "_setInitStartPoint revolveAxis= "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", scrollAxis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Edge.CocktailBarGestureDetector"

    invoke-static {v1, v0}, Lcom/samsung/android/util/SemLog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lzk/b;->h:Z

    const/4 v0, -0x1

    iput v0, p0, Lzk/b;->i:I

    iput p1, p0, Lzk/b;->a:F

    iput p1, p0, Lzk/b;->b:F

    iput p1, p0, Lzk/b;->c:F

    iput p1, p0, Lzk/b;->d:F

    iput p2, p0, Lzk/b;->e:F

    const/4 p1, 0x0

    iput p1, p0, Lzk/b;->f:F

    iput p1, p0, Lzk/b;->g:F

    return-void
.end method

.method public final d(Landroid/view/MotionEvent;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Lzk/b;->h()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "To Main"

    goto :goto_0

    :cond_0
    const-string p0, "To Sub"

    :goto_0
    const-string p1, "Revolve Move Event "

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public final e()F
    .locals 1

    iget v0, p0, Lzk/b;->a:F

    iget p0, p0, Lzk/b;->b:F

    sub-float/2addr v0, p0

    return v0
.end method

.method public final f(Landroid/view/MotionEvent;)F
    .locals 1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getToolType(I)I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lzk/b;->h()Z

    move-result p0

    if-eqz p0, :cond_0

    sget p0, Lzk/g;->l:I

    goto :goto_0

    :cond_0
    sget p0, Lzk/g;->n:I

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lzk/b;->h()Z

    move-result p0

    if-eqz p0, :cond_2

    sget p0, Lzk/g;->k:I

    goto :goto_0

    :cond_2
    sget p0, Lzk/g;->m:I

    :goto_0
    int-to-float p0, p0

    const/high16 p1, 0x40400000    # 3.0f

    mul-float/2addr p0, p1

    return p0
.end method

.method public final g()F
    .locals 0

    iget-object p0, p0, Lzk/b;->j:Lzk/g;

    iget p0, p0, Lzk/g;->a:I

    int-to-float p0, p0

    return p0
.end method

.method public abstract h()Z
.end method
