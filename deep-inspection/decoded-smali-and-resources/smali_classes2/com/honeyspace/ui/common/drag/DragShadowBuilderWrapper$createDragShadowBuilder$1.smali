.class public final Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;
.super Landroid/view/View$DragShadowBuilder;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->createDragShadowBuilder(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;Ljava/util/List;Z)Landroid/view/View$DragShadowBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1$WhenMappings;
    }
.end annotation


# instance fields
.field final synthetic $dragItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $drawShadow:Z

.field final synthetic $shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

.field final synthetic $view:Landroid/view/View;

.field private final density:F

.field private final shadowPositions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/view/View;Lcom/honeyspace/ui/common/drag/DragShadowInfo;ZLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Lcom/honeyspace/ui/common/drag/DragShadowInfo;",
            "Z",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/drag/DragItem;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    iput-object p2, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    iput-boolean p3, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$drawShadow:Z

    iput-object p4, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$dragItems:Ljava/util/List;

    invoke-direct {p0, p1}, Landroid/view/View$DragShadowBuilder;-><init>(Landroid/view/View;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->density:F

    sget-object p2, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    const/high16 p3, 0x41200000    # 10.0f

    invoke-virtual {p2, p1, p3}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->getShadowPosition(FF)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->shadowPositions:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final getDensity()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->density:F

    return p0
.end method

.method public final getShadowPositions()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->shadowPositions:Ljava/util/List;

    return-object p0
.end method

.method public onDrawShadow(Landroid/graphics/Canvas;)V
    .locals 6

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$drawShadow:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getStyle()Lcom/honeyspace/ui/common/drag/DragShadowInfo$Style;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    invoke-super {p0, p1}, Landroid/view/View$DragShadowBuilder;->onDrawShadow(Landroid/graphics/Canvas;)V

    goto/16 :goto_1

    :cond_1
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getScaleY()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    instance-of v1, v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    if-eqz v1, :cond_2

    check-cast v0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->getOutlinePath()Landroid/graphics/Path;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    invoke-virtual {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getImages()Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Luh/a;->C(Ljava/util/Collection;)Lan/c;

    move-result-object v0

    iget v2, v0, Lan/a;->i:I

    neg-int v2, v2

    if-eqz v2, :cond_8

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_7

    iget v3, v0, Lan/a;->h:I

    iget v0, v0, Lan/a;->e:I

    invoke-static {v3, v0, v2}, Lzn/a;->A(III)I

    move-result v0

    iget-object v4, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    new-instance v5, Lan/b;

    invoke-direct {v5, v3, v0, v2}, Lan/b;-><init>(III)V

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v5}, Lnm/t;->a()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->shadowPositions:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->shadowPositions:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-interface {v4}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getImages()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_4

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_4
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$dragItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v1, :cond_6

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getBadgeUpdater()Lum/e;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$dragItems:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {v0, p1, p0}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    :goto_1
    return-void

    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Step must be greater than Int.MIN_VALUE to avoid overflow on negation."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Step must be non-zero."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V
    .locals 4

    const-string v0, "shadowSize"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shadowTouchPoint"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getStyle()Lcom/honeyspace/ui/common/drag/DragShadowInfo$Style;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-eq v0, v1, :cond_6

    if-eq v0, v2, :cond_0

    invoke-super {p0, p1, p2}, Landroid/view/View$DragShadowBuilder;->onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V

    goto/16 :goto_3

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getDiffPoint()Landroid/graphics/Point;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getScaleX()F

    move-result v1

    mul-float/2addr v1, v0

    float-to-int v0, v1

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$view:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getScaleY()F

    move-result v2

    mul-float/2addr v2, v1

    float-to-int v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Point;->set(II)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {p1}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getDiffPoint()Landroid/graphics/Point;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    iget p1, p1, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_1
    move p1, v0

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {p0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getDiffPoint()Landroid/graphics/Point;

    move-result-object p0

    if-eqz p0, :cond_2

    iget p0, p0, Landroid/graphics/Point;->y:I

    goto :goto_1

    :cond_2
    move p0, v0

    :goto_1
    if-gez p1, :cond_3

    move p1, v0

    :cond_3
    if-gez p0, :cond_4

    goto :goto_2

    :cond_4
    move v0, p0

    :goto_2
    invoke-virtual {p2, p1, v0}, Landroid/graphics/Point;->set(II)V

    goto :goto_3

    :cond_5
    invoke-super {p0, p1, p2}, Landroid/view/View$DragShadowBuilder;->onProvideShadowMetrics(Landroid/graphics/Point;Landroid/graphics/Point;)V

    goto :goto_3

    :cond_6
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->$shadowInfo:Lcom/honeyspace/ui/common/drag/DragShadowInfo;

    invoke-interface {v0}, Lcom/honeyspace/ui/common/drag/DragShadowInfo;->getImageSize()I

    move-result v0

    sget-object v1, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;

    const/high16 v3, 0x41200000    # 10.0f

    iget p0, p0, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper$createDragShadowBuilder$1;->density:F

    invoke-static {v1, v3, p0}, Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;->access$toPx(Lcom/honeyspace/ui/common/drag/DragShadowBuilderWrapper;FF)F

    move-result p0

    int-to-float v1, v2

    mul-float/2addr p0, v1

    float-to-int p0, p0

    add-int/2addr v0, p0

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Point;->set(II)V

    iget p0, p1, Landroid/graphics/Point;->x:I

    div-int/2addr p0, v2

    iget p1, p1, Landroid/graphics/Point;->y:I

    div-int/2addr p1, v2

    invoke-virtual {p2, p0, p1}, Landroid/graphics/Point;->set(II)V

    :goto_3
    return-void
.end method
