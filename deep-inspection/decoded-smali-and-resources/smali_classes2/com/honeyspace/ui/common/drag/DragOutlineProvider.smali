.class public final Lcom/honeyspace/ui/common/drag/DragOutlineProvider;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/drag/DragOutlineProvider$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/drag/DragOutlineProvider$Companion;

.field public static final DEFAULT_SIZE:I = 0x1

.field public static final INVALID_VALUE:I = -0x1


# instance fields
.field private final cellStartPoint:Landroid/graphics/Point;

.field private dragIconCenter:Landroid/graphics/Point;

.field private dragItemStyle:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

.field private dragOutlineBitmap:Landroid/graphics/Bitmap;

.field private hideOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

.field private final outlineCenter:Landroid/graphics/Point;

.field private showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

.field private final tag:Ljava/lang/String;

.field private targetCellHeight:I

.field private targetCellWidth:I

.field private targetSpanX:I

.field private targetSpanY:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->Companion:Lcom/honeyspace/ui/common/drag/DragOutlineProvider$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "DragOutlineProvider"

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->tag:Ljava/lang/String;

    new-instance v0, Landroid/graphics/Point;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragIconCenter:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->cellStartPoint:Landroid/graphics/Point;

    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->outlineCenter:Landroid/graphics/Point;

    const/4 v0, 0x1

    iput v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetCellWidth:I

    iput v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetCellHeight:I

    iput v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetSpanX:I

    iput v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetSpanY:I

    return-void
.end method

.method public static synthetic checkAndUpdateDragOutlinePosition$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/graphics/Point;IIIIZILjava/lang/Object;)V
    .locals 10

    and-int/lit8 v0, p8, 0x10

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    move v7, v1

    goto :goto_0

    :cond_0
    move v7, p5

    :goto_0
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_1

    move v8, v1

    goto :goto_1

    :cond_1
    move/from16 v8, p6

    :goto_1
    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move v9, v0

    goto :goto_2

    :cond_2
    move/from16 v9, p7

    :goto_2
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move v6, p4

    invoke-virtual/range {v2 .. v9}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->checkAndUpdateDragOutlinePosition(Landroid/content/Context;Landroid/graphics/Point;IIIIZ)V

    return-void
.end method

.method public static synthetic createDragOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;Landroid/content/Context;Landroid/view/View;IILum/a;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;ZILjava/lang/Object;)V
    .locals 9

    and-int/lit8 v0, p8, 0x40

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move v8, v0

    goto :goto_0

    :cond_0
    move/from16 v8, p7

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v1 .. v8}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->createDragOutline(Landroid/content/Context;Landroid/view/View;IILum/a;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Z)V

    return-void
.end method

.method private final createDragOutlineBitmapWithPendingItem(Landroid/widget/ImageView;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;IILandroid/content/Context;Z)V
    .locals 9

    invoke-virtual {p1}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const-string v0, "dragView.drawable"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->getPendingItemPreview(Landroid/graphics/drawable/Drawable;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;II)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "context.resources"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getColor()I

    move-result v1

    invoke-direct {p0, v0, p1, v1}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->getSourceBitmapFromImageView(Landroid/content/res/Resources;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;

    move-result-object v4

    move-object v2, p0

    move-object v3, p2

    move-object v5, p5

    move v6, p3

    move v7, p4

    move v8, p6

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->prepareOutline(Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Landroid/graphics/Bitmap;Landroid/content/Context;IIZ)V

    :cond_0
    return-void
.end method

.method private final createDragOutlineBitmapWithProvider(Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Landroid/content/Context;IIZ)V
    .locals 8

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->isTargetSizeNeeded()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanX()I

    move-result v0

    mul-int/2addr v0, p4

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanY()I

    move-result v1

    mul-int/2addr v1, p5

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getColor()I

    move-result v2

    invoke-interface {p1, v0, v1, v2}, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;->getRequestedSizeOutlineBitmap(III)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_1

    move-object v1, p0

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->prepareOutline(Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Landroid/graphics/Bitmap;Landroid/content/Context;IIZ)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getColor()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;->getOutlineBitmap(I)Landroid/graphics/Bitmap;

    move-result-object v3

    if-eqz v3, :cond_1

    move-object v1, p0

    move-object v2, p2

    move-object v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->prepareOutline(Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Landroid/graphics/Bitmap;Landroid/content/Context;IIZ)V

    :cond_1
    :goto_0
    return-void
.end method

.method private final getPendingItemPreview(Landroid/graphics/drawable/Drawable;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;II)Landroid/graphics/Bitmap;
    .locals 2

    instance-of v0, p1, Landroid/graphics/drawable/BitmapDrawable;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    check-cast p1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "drawable.bitmap"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanX()I

    move-result p1

    mul-int/2addr p1, p3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanY()I

    move-result p2

    mul-int/2addr p2, p4

    invoke-static {p0, p1, p2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string p1, "createScaledBitmap(this, width, height, filter)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    instance-of v0, p1, Landroid/graphics/drawable/VectorDrawable;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    instance-of v1, p1, Landroid/graphics/drawable/DrawableWrapper;

    :goto_0
    if-eqz v1, :cond_2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanX()I

    move-result p0

    mul-int/2addr p0, p3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanY()I

    move-result p2

    mul-int/2addr p2, p4

    sget-object p3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p2, p3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    new-instance p2, Landroid/graphics/Canvas;

    invoke-direct {p2, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {p2}, Landroid/graphics/Canvas;->getWidth()I

    move-result p3

    invoke-virtual {p2}, Landroid/graphics/Canvas;->getHeight()I

    move-result p4

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p3, p4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    goto :goto_1

    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Pending Item\'s drawable type is not handled!> "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private final getSourceBitmapFromImageView(Landroid/content/res/Resources;Landroid/graphics/Bitmap;I)Landroid/graphics/Bitmap;
    .locals 1

    sget-object p0, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->INSTANCE:Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->app_widget_drag_preview_radius:I

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p0, p3, v0, p1, p2}, Lcom/honeyspace/ui/common/drag/DragOutlineGenerator;->createWidgetDragOutline(IIFLandroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic hideCurrentOutline$default(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;ZILjava/lang/Object;)V
    .locals 0

    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    move p1, p3

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideCurrentOutline(Z)V

    return-void
.end method

.method private final hidePreviousOutline()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->clone()Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    move-result-object v0

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    if-eqz v0, :cond_2

    const/4 p0, 0x0

    const/4 v2, 0x1

    invoke-static {v0, p0, v2, v1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->hide$default(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;ZILjava/lang/Object;)V

    :cond_2
    return-void
.end method

.method private final prepareOutline(Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Landroid/graphics/Bitmap;Landroid/content/Context;IIZ)V
    .locals 9

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    const-string v1, "createScaledBitmap(this, width, height, filter)"

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconStyle;->getIconSize()I

    move-result p1

    invoke-static {p2, p1, p1, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    iget-object v4, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragItemStyle:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    if-eqz v4, :cond_1

    move-object v2, p0

    move-object v3, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateIconRelativeCenter(Landroid/content/Context;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;IIZ)V

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanX()I

    move-result v0

    mul-int v6, v0, p4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanY()I

    move-result p1

    mul-int v7, p1, p5

    invoke-static {p2, v6, v7, v2}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    iget-object v5, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragItemStyle:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    if-eqz v5, :cond_1

    move-object v3, p0

    move-object v4, p3

    move v8, p6

    invoke-direct/range {v3 .. v8}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateIconRelativeCenter(Landroid/content/Context;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;IIZ)V

    :cond_1
    :goto_0
    return-void
.end method

.method private final resizeOutlineBitmapIfNeeded(IIII)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetSpanX:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetSpanY:I

    if-ne v0, p2, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetCellWidth:I

    if-ne v0, p3, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetCellHeight:I

    if-eq v0, p4, :cond_2

    :cond_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    mul-int/2addr p3, p1

    mul-int/2addr p4, p2

    const/4 p1, 0x1

    invoke-static {v0, p3, p4, p1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    const-string p2, "createScaledBitmap(this, width, height, filter)"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    :cond_2
    return-void
.end method

.method private final showDragOutline()Lmm/n;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->outlineCenter:Landroid/graphics/Point;

    const/4 v3, 0x0

    const/4 v4, 0x4

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->show$default(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;Landroid/graphics/Bitmap;Landroid/graphics/Point;ZILjava/lang/Object;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method private final updateCellStartPoint(Landroid/graphics/Point;II)V
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->cellStartPoint:Landroid/graphics/Point;

    iget v0, p1, Landroid/graphics/Point;->x:I

    mul-int/2addr v0, p2

    iget p1, p1, Landroid/graphics/Point;->y:I

    mul-int/2addr p1, p3

    invoke-virtual {p0, v0, p1}, Landroid/graphics/Point;->set(II)V

    return-void
.end method

.method private final updateIconAbsoluteCenter()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->outlineCenter:Landroid/graphics/Point;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->cellStartPoint:Landroid/graphics/Point;

    iget v2, v1, Landroid/graphics/Point;->x:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragIconCenter:Landroid/graphics/Point;

    iget v3, p0, Landroid/graphics/Point;->x:I

    add-int/2addr v2, v3

    iget v1, v1, Landroid/graphics/Point;->y:I

    iget p0, p0, Landroid/graphics/Point;->y:I

    add-int/2addr v1, p0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Point;->set(II)V

    return-void
.end method

.method private final updateIconRelativeCenter(Landroid/content/Context;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;IIZ)V
    .locals 2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/honeyspace/ui/common/iconview/IconView;->Companion:Lcom/honeyspace/ui/common/iconview/IconView$Companion;

    invoke-virtual {v1, p1, p3, p4, v0}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getIconCenterPosition(Landroid/content/Context;IILcom/honeyspace/sdk/source/entity/IconStyle;)Landroid/graphics/Point;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Landroid/graphics/Point;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanX()I

    move-result v1

    mul-int/2addr v1, p3

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanY()I

    move-result p3

    mul-int/2addr p3, p4

    div-int/lit8 p3, p3, 0x2

    invoke-direct {v0, v1, p3}, Landroid/graphics/Point;-><init>(II)V

    :cond_1
    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragIconCenter:Landroid/graphics/Point;

    if-eqz p5, :cond_4

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p2

    if-eqz p2, :cond_2

    sget-object p3, Lcom/honeyspace/ui/common/iconview/IconView;->Companion:Lcom/honeyspace/ui/common/iconview/IconView$Companion;

    const/4 p5, 0x0

    invoke-virtual {p3, p1, p4, p2, p5}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getPaddingForIcon(Landroid/content/Context;ILcom/honeyspace/sdk/source/entity/IconStyle;F)Landroid/graphics/Rect;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragIconCenter:Landroid/graphics/Point;

    iget p2, p0, Landroid/graphics/Point;->y:I

    if-eqz p1, :cond_3

    iget p1, p1, Landroid/graphics/Rect;->top:I

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    add-int/2addr p2, p1

    iput p2, p0, Landroid/graphics/Point;->y:I

    :cond_4
    return-void
.end method

.method private final updateTargetOutline(Landroid/content/Context;Landroid/graphics/Point;IIIIZ)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragItemStyle:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->isSpannable()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_1

    invoke-direct {p0, p5, p6, p3, p4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->resizeOutlineBitmapIfNeeded(IIII)V

    :cond_1
    invoke-direct {p0, p5, p6, p3, p4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateTargetOutlineSize(IIII)V

    invoke-direct {p0, p2, p3, p4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateCellStartPoint(Landroid/graphics/Point;II)V

    iget-object v4, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragItemStyle:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    if-eqz v4, :cond_2

    move-object v2, p0

    move-object v3, p1

    move v5, p3

    move v6, p4

    move v7, p7

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateIconRelativeCenter(Landroid/content/Context;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;IIZ)V

    :cond_2
    invoke-direct {p0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateIconAbsoluteCenter()V

    return-void
.end method

.method private final updateTargetOutlineSize(IIII)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetSpanX:I

    iput p2, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetSpanY:I

    iput p3, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetCellWidth:I

    iput p4, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->targetCellHeight:I

    return-void
.end method


# virtual methods
.method public final checkAndUpdateDragOutlinePosition(Landroid/content/Context;Landroid/graphics/Point;IIIIZ)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cellPosition"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->cellStartPoint:Landroid/graphics/Point;

    new-instance v1, Landroid/graphics/Point;

    iget v2, p2, Landroid/graphics/Point;->x:I

    mul-int/2addr v2, p3

    iget v3, p2, Landroid/graphics/Point;->y:I

    mul-int/2addr v3, p4

    invoke-direct {v1, v2, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->isShown()Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hidePreviousOutline()V

    invoke-direct/range {p0 .. p7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateTargetOutline(Landroid/content/Context;Landroid/graphics/Point;IIIIZ)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showDragOutline()Lmm/n;

    return-void
.end method

.method public final clearDragOutline()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->hide(Z)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->clear()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    iget-object v2, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->hide(Z)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->clear()V

    :cond_1
    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->outlineCenter:Landroid/graphics/Point;

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Point;->set(II)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->cellStartPoint:Landroid/graphics/Point;

    invoke-virtual {v1, v2, v2}, Landroid/graphics/Point;->set(II)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_2
    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragItemStyle:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    return-void
.end method

.method public final createDragOutline(Landroid/content/Context;Landroid/view/View;IILum/a;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/View;",
            "II",
            "Lum/a;",
            "Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;",
            "Z)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "invalidate"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->clearDragOutline()V

    if-eqz p6, :cond_2

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanX()I

    move-result v0

    invoke-virtual {p6}, Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;->getSpanY()I

    move-result v1

    invoke-direct {p0, v0, v1, p3, p4}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->updateTargetOutlineSize(IIII)V

    iput-object p6, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragItemStyle:Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;

    instance-of v0, p2, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    move-object v2, p2

    check-cast v2, Landroid/widget/ImageView;

    move-object v1, p0

    move-object v3, p6

    move v4, p3

    move v5, p4

    move-object v6, p1

    move v7, p7

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->createDragOutlineBitmapWithPendingItem(Landroid/widget/ImageView;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;IILandroid/content/Context;Z)V

    goto :goto_0

    :cond_0
    instance-of v0, p2, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;

    if-eqz v0, :cond_1

    move-object v2, p2

    check-cast v2, Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;

    move-object v1, p0

    move-object v3, p6

    move-object v4, p1

    move v5, p3

    move v6, p4

    move v7, p7

    invoke-direct/range {v1 .. v7}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->createDragOutlineBitmapWithProvider(Lcom/honeyspace/ui/common/drag/OutlineBitmapProvider;Lcom/honeyspace/ui/common/drag/OutlineStyleProvider;Landroid/content/Context;IIZ)V

    goto :goto_0

    :cond_1
    const-string p1, "DragView type is abnormal!!"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    :goto_0
    new-instance p1, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    iget-object p2, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->dragOutlineBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, p5, p2}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;-><init>(Lum/a;Landroid/graphics/Bitmap;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    return-void
.end method

.method public final getHideOutlinePresenter()Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    return-object p0
.end method

.method public final getShowOutlinePresenter()Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final hideCurrentOutline(Z)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->hide(Z)V

    :cond_0
    return-void
.end method

.method public final setHideOutlinePresenter(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->hideOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    return-void
.end method

.method public final setShowOutlinePresenter(Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->showOutlinePresenter:Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    return-void
.end method
