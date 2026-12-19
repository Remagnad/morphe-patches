.class public final Lcom/honeyspace/ui/common/taskScene/AutoFitType;
.super Lcom/honeyspace/ui/common/taskScene/FitType;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/taskScene/AutoFitType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/AutoFitType;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskScene/AutoFitType;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/AutoFitType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/AutoFitType;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/FitType;-><init>()V

    return-void
.end method


# virtual methods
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

    invoke-static {p5, p1, p0}, Lcom/honeyspace/ui/common/taskScene/FitTypeKt;->access$getStartOffset(ILandroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object p2

    iget p3, p1, Landroid/graphics/RectF;->left:F

    iget p4, p2, Landroid/graphics/PointF;->x:F

    add-float/2addr p3, p4

    iget p1, p1, Landroid/graphics/RectF;->top:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    add-float/2addr p1, p2

    invoke-virtual {p0, p3, p1}, Landroid/graphics/RectF;->offset(FF)V

    return-object p0
.end method
