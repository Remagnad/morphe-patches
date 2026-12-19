.class public final Lcom/honeyspace/ui/common/util/RangeMapperUtils;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final getProgress(FFF)F
    .locals 0

    sub-float/2addr p1, p2

    .line 2
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p0

    sub-float/2addr p3, p2

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    div-float/2addr p0, p1

    return p0
.end method

.method public final getProgress(FII)F
    .locals 1

    .line 1
    if-ne p2, p3, :cond_0

    return p1

    :cond_0
    int-to-float p0, p2

    cmpg-float v0, p1, p0

    if-gez v0, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    int-to-float v0, p3

    cmpl-float v0, p1, v0

    if-lez v0, :cond_2

    const/high16 p0, 0x3f800000    # 1.0f

    return p0

    :cond_2
    sub-float/2addr p1, p0

    sub-int/2addr p3, p2

    int-to-float p0, p3

    div-float/2addr p1, p0

    return p1
.end method

.method public final mapRange(FFF)F
    .locals 0

    .line 1
    const/4 p0, 0x1

    int-to-float p0, p0

    sub-float/2addr p0, p1

    mul-float/2addr p0, p2

    mul-float/2addr p3, p1

    add-float/2addr p3, p0

    return p3
.end method

.method public final mapRange(FFFFFLandroid/view/animation/Interpolator;)F
    .locals 1

    const-string v0, "interpolator"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    cmpl-float v0, p2, p3

    if-gez v0, :cond_3

    cmpl-float v0, p4, p5

    if-ltz v0, :cond_0

    goto :goto_0

    :cond_0
    cmpg-float v0, p1, p2

    if-gez v0, :cond_1

    return p4

    :cond_1
    cmpl-float v0, p1, p3

    if-lez v0, :cond_2

    return p5

    :cond_2
    sub-float/2addr p1, p2

    sub-float/2addr p3, p2

    div-float/2addr p1, p3

    .line 3
    invoke-interface {p6, p1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p1

    invoke-virtual {p0, p1, p4, p5}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result p0

    return p0

    :cond_3
    :goto_0
    return p4
.end method

.method public final mapRange(FII)I
    .locals 2

    .line 2
    const/4 p0, 0x0

    cmpg-float p0, p1, p0

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p0, :cond_0

    move p0, v1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-eqz p0, :cond_1

    return p2

    :cond_1
    const/high16 p0, 0x3f800000    # 1.0f

    cmpg-float p0, p1, p0

    if-nez p0, :cond_2

    move v0, v1

    :cond_2
    if-eqz v0, :cond_3

    return p3

    :cond_3
    int-to-float p0, p2

    int-to-float p2, v1

    sub-float/2addr p2, p1

    mul-float/2addr p2, p0

    int-to-float p0, p3

    mul-float/2addr p0, p1

    add-float/2addr p0, p2

    float-to-int p0, p0

    return p0
.end method

.method public final mapRange(FLandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;
    .locals 5

    const-string v0, "min"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "max"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    new-instance v0, Landroid/graphics/RectF;

    .line 11
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v2, p3, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, p1, v1, v2}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v1

    .line 12
    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget v3, p3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0, p1, v2, v3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v2

    .line 13
    iget v3, p2, Landroid/graphics/RectF;->right:F

    iget v4, p3, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0, p1, v3, v4}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v3

    .line 14
    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    iget p3, p3, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result p0

    .line 15
    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public final mapRange(FFLjava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF",
            "Ljava/util/List<",
            "[F>;)",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    const-string p0, "max"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 18
    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p3, v0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 19
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 20
    check-cast v0, [F

    .line 21
    sget-object v1, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-virtual {v1, p1, p2, v0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FF[F)[F

    move-result-object v0

    .line 22
    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public final mapRange(FLjava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    const-string p0, "min"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "max"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p0

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    if-eq p0, v0, :cond_0

    goto :goto_1

    .line 5
    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    const/16 v0, 0xa

    invoke-static {p2, v0}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 6
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v2, v0, 0x1

    if-ltz v0, :cond_1

    .line 7
    check-cast v1, Landroid/graphics/RectF;

    .line 8
    sget-object v3, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-interface {p3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/RectF;

    invoke-virtual {v3, p1, v1, v0}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FLandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object v0

    .line 9
    invoke-interface {p0, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v0, v2

    goto :goto_0

    :cond_1
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_2
    return-object p0

    :cond_3
    :goto_1
    return-object p2
.end method

.method public final mapRange(FLandroid/graphics/PointF;Landroid/graphics/PointF;)Lmm/f;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ")",
            "Lmm/f;"
        }
    .end annotation

    const-string v0, "min"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "max"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    iget v0, p2, Landroid/graphics/PointF;->x:F

    iget v1, p3, Landroid/graphics/PointF;->x:F

    invoke-virtual {p0, p1, v0, v1}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    iget p2, p2, Landroid/graphics/PointF;->y:F

    iget p3, p3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    .line 17
    new-instance p1, Lmm/f;

    invoke-direct {p1, v0, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final mapRange(FF[F)[F
    .locals 4

    const-string p0, "max"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    new-instance p0, Ljava/util/ArrayList;

    array-length v0, p3

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 24
    array-length v0, p3

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p3, v1

    .line 25
    sget-object v3, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/RangeMapperUtils;

    invoke-virtual {v3, p1, p2, v2}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    .line 26
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 27
    :cond_0
    invoke-static {p0}, Lnm/m;->U0(Ljava/util/ArrayList;)[F

    move-result-object p0

    return-object p0
.end method

.method public final mapStartToEndRange(FFFFFLandroid/view/animation/Interpolator;)F
    .locals 1

    const-string v0, "interpolator"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->progress(FFF)F

    move-result p1

    invoke-interface {p6, p1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p1

    invoke-virtual {p0, p1, p4, p5}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result p0

    return p0
.end method

.method public final mapToRange(FFFFFLandroid/view/animation/Interpolator;)F
    .locals 3

    const-string v0, "interpolator"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    cmpg-float v0, p2, p3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_3

    cmpg-float v0, p4, p5

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->getProgress(FFF)F

    move-result p1

    invoke-interface {p6, p1}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result p1

    invoke-virtual {p0, p1, p4, p5}, Lcom/honeyspace/ui/common/util/RangeMapperUtils;->mapRange(FFF)F

    move-result p0

    return p0

    :cond_3
    :goto_2
    return p4
.end method

.method public final progress(FFF)F
    .locals 2

    cmpg-float p0, p2, p3

    if-nez p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    return p1

    :cond_1
    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    if-gez p0, :cond_3

    cmpg-float p0, p1, p2

    if-gez p0, :cond_2

    return v1

    :cond_2
    cmpl-float p0, p1, p3

    if-lez p0, :cond_5

    return v0

    :cond_3
    cmpl-float p0, p1, p2

    if-lez p0, :cond_4

    return v1

    :cond_4
    cmpg-float p0, p1, p3

    if-gez p0, :cond_5

    return v0

    :cond_5
    sub-float/2addr p1, p2

    sub-float/2addr p3, p2

    div-float/2addr p1, p3

    return p1
.end method
