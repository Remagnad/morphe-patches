.class public final Lcom/honeyspace/ui/common/taskScene/CenterType;
.super Lcom/honeyspace/ui/common/taskScene/FitType;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/taskScene/CenterType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/CenterType;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskScene/CenterType;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/CenterType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/CenterType;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/FitType;-><init>()V

    return-void
.end method


# virtual methods
.method public getDestFullCropBounds(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;
    .locals 9

    const-string v0, "splitRegion"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isNarrowerThan(Landroid/graphics/RectF;F)Lum/a;

    move-result-object v4

    const/4 v6, 0x0

    const/16 v7, 0x10

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v5, p3

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/taskScene/FitType;->getFitBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FLum/a;FIILjava/lang/Object;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getDestShrinkCropBounds(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;
    .locals 9

    const-string v0, "splitRegion"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isNarrowerThan(Landroid/graphics/RectF;F)Lum/a;

    move-result-object v4

    const/4 v6, 0x0

    const/16 v7, 0x10

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v5, p3

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/taskScene/FitType;->getFitBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FLum/a;FIILjava/lang/Object;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getFitBounds(Landroid/graphics/RectF;FLum/a;FI)Landroid/graphics/RectF;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/RectF;",
            "F",
            "Lum/a;",
            "FI)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    const-string p0, "srcBound"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "comparator"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p3}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p1, p0, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFitSize(Landroid/graphics/RectF;ZF)Landroid/graphics/RectF;

    move-result-object p0

    invoke-static {p0, p4}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->scaling(Landroid/graphics/RectF;F)Landroid/graphics/RectF;

    move-result-object p0

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result p3

    sub-float/2addr p2, p3

    const/high16 p3, 0x40000000    # 2.0f

    div-float/2addr p2, p3

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p4

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result p5

    sub-float/2addr p4, p5

    div-float/2addr p4, p3

    iget p3, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr p3, p2

    iget p1, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr p1, p4

    invoke-virtual {p0, p3, p1}, Landroid/graphics/RectF;->offsetTo(FF)V

    return-object p0
.end method

.method public getSrcFullCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;I)Landroid/graphics/RectF;
    .locals 0

    const-string p0, "thumbnailSize"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "splitRegion"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public getSrcShrinkCropBounds(Landroid/graphics/RectF;FI)Landroid/graphics/RectF;
    .locals 0

    const-string p0, "thumbnailBound"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method
