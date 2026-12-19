.class public final Landroidx/dynamicanimation/animation/m;
.super Landroidx/dynamicanimation/animation/k;
.source "SourceFile"


# instance fields
.field public final s:Landroidx/dynamicanimation/animation/l;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroidx/dynamicanimation/animation/k;-><init>(Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;)V

    new-instance p1, Landroidx/dynamicanimation/animation/l;

    invoke-direct {p1}, Landroidx/dynamicanimation/animation/l;-><init>()V

    iput-object p1, p0, Landroidx/dynamicanimation/animation/m;->s:Landroidx/dynamicanimation/animation/l;

    iget p0, p0, Landroidx/dynamicanimation/animation/k;->j:F

    const/high16 p2, 0x3f400000    # 0.75f

    mul-float/2addr p0, p2

    const/high16 p2, 0x427a0000    # 62.5f

    mul-float/2addr p0, p2

    iput p0, p1, Landroidx/dynamicanimation/animation/l;->b:F

    return-void
.end method


# virtual methods
.method public final h(F)V
    .locals 1

    const/high16 v0, 0x427a0000    # 62.5f

    mul-float/2addr p1, v0

    iget-object p0, p0, Landroidx/dynamicanimation/animation/m;->s:Landroidx/dynamicanimation/animation/l;

    iput p1, p0, Landroidx/dynamicanimation/animation/l;->b:F

    return-void
.end method

.method public final j(J)Z
    .locals 8

    iget v0, p0, Landroidx/dynamicanimation/animation/k;->b:F

    iget v1, p0, Landroidx/dynamicanimation/animation/k;->a:F

    float-to-double v2, v1

    long-to-float p1, p1

    const/high16 p2, 0x447a0000    # 1000.0f

    div-float v4, p1, p2

    iget-object v5, p0, Landroidx/dynamicanimation/animation/m;->s:Landroidx/dynamicanimation/animation/l;

    iget v6, v5, Landroidx/dynamicanimation/animation/l;->a:F

    mul-float/2addr v4, v6

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->exp(D)D

    move-result-wide v6

    mul-double/2addr v6, v2

    double-to-float v2, v6

    iget-object v3, v5, Landroidx/dynamicanimation/animation/l;->c:Landroidx/dynamicanimation/animation/g;

    iput v2, v3, Landroidx/dynamicanimation/animation/g;->b:F

    iget v2, v5, Landroidx/dynamicanimation/animation/l;->a:F

    div-float/2addr v1, v2

    sub-float/2addr v0, v1

    float-to-double v6, v0

    float-to-double v0, v1

    mul-float/2addr v2, p1

    div-float/2addr v2, p2

    float-to-double p1, v2

    invoke-static {p1, p2}, Ljava/lang/Math;->exp(D)D

    move-result-wide p1

    mul-double/2addr p1, v0

    add-double/2addr p1, v6

    double-to-float p1, p1

    iput p1, v3, Landroidx/dynamicanimation/animation/g;->a:F

    iget p1, v3, Landroidx/dynamicanimation/animation/g;->b:F

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, v5, Landroidx/dynamicanimation/animation/l;->b:F

    cmpg-float p1, p1, p2

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-gez p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    if-eqz p1, :cond_1

    const/4 p1, 0x0

    iput p1, v3, Landroidx/dynamicanimation/animation/g;->b:F

    :cond_1
    iget p1, v3, Landroidx/dynamicanimation/animation/g;->a:F

    iput p1, p0, Landroidx/dynamicanimation/animation/k;->b:F

    iget v1, v3, Landroidx/dynamicanimation/animation/g;->b:F

    iput v1, p0, Landroidx/dynamicanimation/animation/k;->a:F

    iget v2, p0, Landroidx/dynamicanimation/animation/k;->h:F

    cmpg-float v3, p1, v2

    if-gez v3, :cond_2

    iput v2, p0, Landroidx/dynamicanimation/animation/k;->b:F

    return p2

    :cond_2
    iget v2, p0, Landroidx/dynamicanimation/animation/k;->g:F

    cmpl-float p1, p1, v2

    if-lez p1, :cond_3

    iput v2, p0, Landroidx/dynamicanimation/animation/k;->b:F

    return p2

    :cond_3
    if-gez p1, :cond_6

    if-lez v3, :cond_6

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    iget p1, v5, Landroidx/dynamicanimation/animation/l;->b:F

    cmpg-float p0, p0, p1

    if-gez p0, :cond_4

    move p0, p2

    goto :goto_1

    :cond_4
    move p0, v0

    :goto_1
    if-eqz p0, :cond_5

    goto :goto_2

    :cond_5
    move p0, v0

    goto :goto_3

    :cond_6
    :goto_2
    move p0, p2

    :goto_3
    if-eqz p0, :cond_7

    return p2

    :cond_7
    return v0
.end method
