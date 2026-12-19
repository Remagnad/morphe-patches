.class public final Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final EXTENSION_SIZE:F = 10.0f

.field public static final INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

.field private static final SHADOW_POSITIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 5

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    const/4 v0, 0x5

    new-array v0, v0, [Landroid/graphics/PointF;

    new-instance v1, Landroid/graphics/PointF;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x0

    aput-object v1, v0, v3

    new-instance v1, Landroid/graphics/PointF;

    const/high16 v3, 0x40600000    # 3.5f

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {v1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x1

    aput-object v1, v0, v3

    new-instance v1, Landroid/graphics/PointF;

    const/high16 v3, -0x3fa00000    # -3.5f

    const/high16 v4, -0x3f800000    # -4.0f

    invoke-direct {v1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x2

    aput-object v1, v0, v3

    new-instance v1, Landroid/graphics/PointF;

    const/high16 v3, -0x3fe00000    # -2.5f

    const/high16 v4, 0x40900000    # 4.5f

    invoke-direct {v1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v3, 0x3

    aput-object v1, v0, v3

    new-instance v1, Landroid/graphics/PointF;

    const/high16 v3, -0x3ef80000    # -8.5f

    invoke-direct {v1, v3, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v2, 0x4

    aput-object v1, v0, v2

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->SHADOW_POSITIONS:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$toPx(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;FF)F
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->toPx(FF)F

    move-result p0

    return p0
.end method

.method public static synthetic createDragShadowBuilder$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;ZILjava/lang/Object;)Landroid/view/View$DragShadowBuilder;
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const/4 p4, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getShadowPosition$default(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;FFILjava/lang/Object;)Ljava/util/List;
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->getShadowPosition(FF)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private final toPx(FF)F
    .locals 0

    mul-float/2addr p1, p2

    float-to-double p0, p1

    invoke-static {p0, p1}, Ljava/lang/Math;->rint(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method


# virtual methods
.method public final createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/honeyspace/ui/common/drag/DragShadowInfo;",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;Z)",
            "Landroid/view/View$DragShadowBuilder;"
        }
    .end annotation

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "shadowInfo"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "dragItems"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;

    invoke-direct {p0, p1, p2, p4, p3}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;-><init>(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;ZLjava/util/List;)V

    return-object p0
.end method

.method public final getShadowPosition(FF)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->SHADOW_POSITIONS:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    new-instance v2, Landroid/graphics/PointF;

    sget-object v3, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    iget v4, v1, Landroid/graphics/PointF;->x:F

    add-float/2addr v4, p2

    invoke-direct {v3, v4, p1}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->toPx(FF)F

    move-result v4

    iget v1, v1, Landroid/graphics/PointF;->y:F

    add-float/2addr v1, p2

    invoke-direct {v3, v1, p1}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->toPx(FF)F

    move-result v1

    invoke-direct {v2, v4, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method
