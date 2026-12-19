.class public abstract Lcom/honeyspace/ui/common/taskScene/FitType;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskScene/FitType$Companion;
    }
.end annotation


# static fields
.field public static final APP_LOCK_SCALE:F = 0.781f

.field public static final Companion:Lcom/honeyspace/ui/common/taskScene/FitType$Companion;

.field public static final DEFAULT_FREEFORM_LIMIT_SCALE:F = 0.8f

.field public static final PHONE_PORT_FREEFORM_LIMIT_SCALE:F = 0.86f


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/FitType$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskScene/FitType$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/FitType;->Companion:Lcom/honeyspace/ui/common/taskScene/FitType$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic getFitBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FLum/a;FIILjava/lang/Object;)Landroid/graphics/RectF;
    .locals 6

    if-nez p7, :cond_2

    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    const/high16 p4, 0x3f800000    # 1.0f

    :cond_0
    move v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    const/4 p5, 0x0

    :cond_1
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/taskScene/FitType;->getFitBounds(Landroid/graphics/RectF;FLum/a;FI)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: getFitBounds"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic getSrcFullCropBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;Landroid/graphics/RectF;IILjava/lang/Object;)Landroid/graphics/RectF;
    .locals 0

    if-nez p5, :cond_1

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskScene/FitType;->getSrcFullCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: getSrcFullCropBounds"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic getSrcShrinkCropBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FIILjava/lang/Object;)Landroid/graphics/RectF;
    .locals 0

    if-nez p5, :cond_1

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/taskScene/FitType;->getSrcShrinkCropBounds(Landroid/graphics/RectF;FI)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: getSrcShrinkCropBounds"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public getDestFullCropBounds(Landroid/graphics/RectF;FF)Landroid/graphics/RectF;
    .locals 9

    const-string v0, "splitRegion"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isWiderThan(Landroid/graphics/RectF;F)Lum/a;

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

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isWiderThan(Landroid/graphics/RectF;F)Lum/a;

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

.method public abstract getFitBounds(Landroid/graphics/RectF;FLum/a;FI)Landroid/graphics/RectF;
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
.end method

.method public getSrcFullCropBounds(Landroid/graphics/RectF;Landroid/graphics/RectF;I)Landroid/graphics/RectF;
    .locals 9

    const-string v0, "thumbnailSize"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "splitRegion"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getRatio(Landroid/graphics/RectF;)F

    move-result v3

    invoke-static {p2, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isWiderThan(Landroid/graphics/RectF;Landroid/graphics/RectF;)Lum/a;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move v6, p3

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/taskScene/FitType;->getFitBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FLum/a;FIILjava/lang/Object;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public getSrcShrinkCropBounds(Landroid/graphics/RectF;FI)Landroid/graphics/RectF;
    .locals 9

    const-string v0, "thumbnailBound"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2, p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isWiderThan(FLandroid/graphics/RectF;)Lum/a;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v6, p3

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/taskScene/FitType;->getFitBounds$default(Lcom/honeyspace/ui/common/taskScene/FitType;Landroid/graphics/RectF;FLum/a;FIILjava/lang/Object;)Landroid/graphics/RectF;

    move-result-object p0

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
