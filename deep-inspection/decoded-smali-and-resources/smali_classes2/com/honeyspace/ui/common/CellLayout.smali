.class public Lcom/honeyspace/ui/common/CellLayout;
.super Landroid/view/ViewGroup;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/CellLayout$Companion;,
        Lcom/honeyspace/ui/common/CellLayout$LayoutParams;
    }
.end annotation


# static fields
.field private static final BACKGROUND_ALPHA_DURATION_MS:J = 0x12cL

.field public static final Companion:Lcom/honeyspace/ui/common/CellLayout$Companion;

.field private static final EDIT_GUIDE_INVISIBLE_ALPHA:F = 0.0f

.field private static final EDIT_GUIDE_VISIBLE_ALPHA:F = 0.5f

.field private static final EDIT_GUIDE_VI_DURATION_MS:J = 0x12cL

.field public static final REORDER_ANIMATION_DURATION_MS:J = 0xe6L

.field public static final SCALE_DAMPING_VALUE:F = 0.78f

.field public static final SCALE_STIFFNESS_VALUE:F = 200.0f


# instance fields
.field private accessibilityMoveOperator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

.field private final accessibilityUtils$delegate:Lmm/d;

.field private final alphaAnimator:Landroid/util/IntProperty;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/IntProperty<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private cellHeight:I

.field private cellLayoutBackgroundAlpha:F

.field private cellLayoutHeight:I

.field private cellLayoutWidth:I

.field private cellWidth:I

.field private cellX:I

.field private cellY:I

.field private dragOutlineProvider:Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

.field private editGuideAlpha:F

.field private editGuideDrawable:Landroid/graphics/drawable/Drawable;

.field private isBounceNeeded:Z

.field private final isRtl:Z

.field private occupied:Lcom/honeyspace/ui/common/GridOccupancy;

.field private onDropViewToCellFinished:Lum/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/c;"
        }
    .end annotation
.end field

.field private final pageIndex:I

.field private final tag:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/CellLayout$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/CellLayout$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/CellLayout;->Companion:Lcom/honeyspace/ui/common/CellLayout$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/honeyspace/ui/common/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 3
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p2, "CellLayout"

    .line 4
    iput-object p2, p0, Lcom/honeyspace/ui/common/CellLayout;->tag:Ljava/lang/String;

    const/4 p2, 0x4

    .line 5
    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    const/4 v0, 0x5

    .line 6
    iput v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellY:I

    const/16 v1, 0x64

    .line 7
    iput v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    .line 8
    iput v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    .line 9
    new-instance v1, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-direct {v1, p2, v0}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    iput-object v1, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    .line 10
    new-instance p2, Lcom/honeyspace/ui/common/CellLayout$alphaAnimator$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/CellLayout$alphaAnimator$1;-><init>(Lcom/honeyspace/ui/common/CellLayout;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/CellLayout;->alphaAnimator:Landroid/util/IntProperty;

    .line 11
    new-instance p2, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    invoke-direct {p2}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/CellLayout;->dragOutlineProvider:Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    .line 12
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Configuration;->getLayoutDirection()I

    move-result p2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-ne p2, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput-boolean v1, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    .line 13
    new-instance p2, Lcom/honeyspace/ui/common/CellLayout$accessibilityUtils$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/CellLayout$accessibilityUtils$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout;->accessibilityUtils$delegate:Lmm/d;

    .line 14
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$drawable;->bg_celllayout:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 15
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 16
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 17
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$drawable;->edit_guide:I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v1}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 18
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :cond_1
    if-nez v1, :cond_2

    goto :goto_1

    .line 19
    :cond_2
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    .line 20
    :goto_1
    iput-object v1, p0, Lcom/honeyspace/ui/common/CellLayout;->editGuideDrawable:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 2
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static synthetic a(Landroid/view/View;FFLandroidx/dynamicanimation/animation/k;FF)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/ui/common/CellLayout;->dropViewToCell$lambda$12$lambda$10(Landroid/view/View;FFLandroidx/dynamicanimation/animation/k;FF)V

    return-void
.end method

.method public static final synthetic access$getCellLayoutBackgroundAlpha$p(Lcom/honeyspace/ui/common/CellLayout;)F
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutBackgroundAlpha:F

    return p0
.end method

.method public static final synthetic access$isBounceNeeded$p(Lcom/honeyspace/ui/common/CellLayout;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isBounceNeeded:Z

    return p0
.end method

.method public static synthetic addItem$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;IIIIILjava/lang/Object;)V
    .locals 7

    if-nez p7, :cond_2

    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x1

    if-eqz p7, :cond_0

    move v5, v0

    goto :goto_0

    :cond_0
    move v5, p4

    :goto_0
    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    move v6, v0

    goto :goto_1

    :cond_1
    move v6, p5

    :goto_1
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;IIII)V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: addItem"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic addViewToCellWithAnimation$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;FFIIIIZILjava/lang/Object;)V
    .locals 12

    move/from16 v0, p9

    if-nez p10, :cond_3

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v9, v2

    goto :goto_0

    :cond_0
    move/from16 v9, p6

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    move v10, v2

    goto :goto_1

    :cond_1
    move/from16 v10, p7

    :goto_1
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move v11, v0

    goto :goto_2

    :cond_2
    move/from16 v11, p8

    :goto_2
    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    invoke-virtual/range {v3 .. v11}, Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation(Landroid/view/View;FFIIIIZ)V

    return-void

    :cond_3
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: addViewToCellWithAnimation"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static synthetic b(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/honeyspace/ui/common/CellLayout;->dropViewToCell$lambda$12$lambda$11(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void
.end method

.method public static synthetic calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V
    .locals 0

    if-nez p4, :cond_2

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result p2

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize(II)V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: calculateCellSize"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final canDragToLeftPage(IILcom/honeyspace/ui/common/FastRecyclerView;)Z
    .locals 2

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    sub-int/2addr p2, v1

    if-ge p1, p2, :cond_1

    :goto_0
    move v0, v1

    goto :goto_1

    :cond_0
    if-lez p1, :cond_1

    sub-int/2addr p1, v1

    invoke-virtual {p3, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isVisibleScreen(I)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method private final canDragToRightPage(IILcom/honeyspace/ui/common/FastRecyclerView;)Z
    .locals 2

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    if-lez p1, :cond_1

    :goto_0
    move v0, v1

    goto :goto_1

    :cond_0
    sub-int/2addr p2, v1

    if-ge p1, p2, :cond_1

    add-int/2addr p1, v1

    invoke-virtual {p3, p1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isVisibleScreen(I)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method public static synthetic createLayoutParams$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;IIIIILjava/lang/Object;)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;
    .locals 7

    if-nez p7, :cond_2

    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x1

    if-eqz p7, :cond_0

    move v5, v0

    goto :goto_0

    :cond_0
    move v5, p4

    :goto_0
    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    move v6, v0

    goto :goto_1

    :cond_1
    move v6, p5

    :goto_1
    move-object v1, p0

    move-object v2, p1

    move v3, p2

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/CellLayout;->createLayoutParams(Landroid/view/View;IIII)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: createLayoutParams"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final drawEditGuideView(Landroid/graphics/Canvas;)V
    .locals 12

    iget-object v0, p0, Lcom/honeyspace/ui/common/CellLayout;->editGuideDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    iget v3, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    const/4 v4, 0x1

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_2

    iget v6, p0, Lcom/honeyspace/ui/common/CellLayout;->cellY:I

    move v7, v4

    :goto_1
    if-ge v7, v6, :cond_1

    iget v8, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    mul-int/2addr v8, v5

    iget v9, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    mul-int/2addr v9, v7

    add-int v10, v8, v1

    add-int v11, v9, v2

    invoke-virtual {v0, v8, v9, v10, v11}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    if-eqz p1, :cond_0

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static synthetic dropViewToCell$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;FFIIIILandroid/graphics/Point;ILjava/lang/Object;)V
    .locals 12

    move/from16 v0, p9

    if-nez p10, :cond_3

    and-int/lit8 v1, v0, 0x20

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    move v9, v2

    goto :goto_0

    :cond_0
    move/from16 v9, p6

    :goto_0
    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_1

    move v10, v2

    goto :goto_1

    :cond_1
    move/from16 v10, p7

    :goto_1
    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move-object v11, v0

    goto :goto_2

    :cond_2
    move-object/from16 v11, p8

    :goto_2
    move-object v3, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    invoke-virtual/range {v3 .. v11}, Lcom/honeyspace/ui/common/CellLayout;->dropViewToCell(Landroid/view/View;FFIIIILandroid/graphics/Point;)V

    return-void

    :cond_3
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Super calls with default arguments not supported in this target, function: dropViewToCell"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static final dropViewToCell$lambda$12$lambda$10(Landroid/view/View;FFLandroidx/dynamicanimation/animation/k;FF)V
    .locals 0

    const-string p3, "$view"

    invoke-static {p0, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    mul-float/2addr p1, p4

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationX(F)V

    mul-float/2addr p2, p4

    invoke-virtual {p0, p2}, Landroid/view/View;->setTranslationY(F)V

    return-void
.end method

.method private static final dropViewToCell$lambda$12$lambda$11(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$view"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->onDropViewToCellFinished:Lum/c;

    if-eqz p0, :cond_0

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method private final getIconCenterPoint(Lcom/honeyspace/ui/common/iconview/IconView;II)Landroid/graphics/Point;
    .locals 2

    sget-object p0, Lcom/honeyspace/ui/common/iconview/IconView;->Companion:Lcom/honeyspace/ui/common/iconview/IconView$Companion;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "context"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getIconStyle()Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    invoke-virtual {p0, v0, p2, p3, p1}, Lcom/honeyspace/ui/common/iconview/IconView$Companion;->getIconCenterPosition(Landroid/content/Context;IILcom/honeyspace/sdk/source/entity/IconStyle;)Landroid/graphics/Point;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic isOccupied$default(Lcom/honeyspace/ui/common/CellLayout;IIIIILjava/lang/Object;)Z
    .locals 1

    if-nez p6, :cond_2

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x1

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/CellLayout;->isOccupied(IIII)Z

    move-result p0

    return p0

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: isOccupied"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final measureChild(Landroid/view/View;)V
    .locals 4

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iget v2, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    iget v3, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    iget p0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    const/high16 v1, 0x40000000    # 2.0f

    invoke-static {p0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p0

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    invoke-static {v0, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-virtual {p1, p0, v0}, Landroid/view/View;->measure(II)V

    return-void
.end method

.method public static synthetic pullNextPage$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/DragEvent;Landroid/graphics/Point;ILjava/lang/Object;)Lmm/n;
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    new-instance p2, Landroid/graphics/Point;

    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result p3

    float-to-int p3, p3

    invoke-virtual {p1}, Landroid/view/DragEvent;->getY()F

    move-result p4

    float-to-int p4, p4

    invoke-direct {p2, p3, p4}, Landroid/graphics/Point;-><init>(II)V

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->pullNextPage(Landroid/view/DragEvent;Landroid/graphics/Point;)Lmm/n;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: pullNextPage"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic removeItem$default(Lcom/honeyspace/ui/common/CellLayout;IIIIILjava/lang/Object;)V
    .locals 1

    if-nez p6, :cond_2

    and-int/lit8 p6, p5, 0x4

    const/4 v0, 0x1

    if-eqz p6, :cond_0

    move p3, v0

    :cond_0
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_1

    move p4, v0

    :cond_1
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/CellLayout;->removeItem(IIII)V

    return-void

    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: removeItem"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic setBackgroundAlpha$default(Lcom/honeyspace/ui/common/CellLayout;FZILjava/lang/Object;)Lmm/n;
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->setBackgroundAlpha(FZ)Lmm/n;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: setBackgroundAlpha"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static synthetic setEditGuideVisible$default(Lcom/honeyspace/ui/common/CellLayout;IZILjava/lang/Object;)Lmm/n;
    .locals 0

    if-nez p4, :cond_1

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->setEditGuideVisible(IZ)Lmm/n;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Super calls with default arguments not supported in this target, function: setEditGuideVisible"

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public final addItem(Landroid/view/View;I)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    rem-int v3, p2, v0

    div-int v4, p2, v0

    const/4 v5, 0x1

    const/4 v6, 0x1

    move-object v1, p0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;IIII)V

    return-void
.end method

.method public addItem(Landroid/view/View;IIII)V
    .locals 9

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutWidth:I

    .line 3
    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutHeight:I

    const-string v2, "addItem width = "

    const-string v3, ", height = "

    const-string v4, ", ("

    .line 4
    invoke-static {v2, v0, v3, v1, v4}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    const-string v2, ") spanX = "

    .line 5
    invoke-static {v0, p2, v1, p3, v2}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    const-string v2, ", spanY = "

    const-string v3, "view = "

    invoke-static {v0, p4, v2, p5, v3}, Li4/e;->u(Ljava/lang/StringBuilder;ILjava/lang/String;ILjava/lang/String;)V

    .line 6
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 7
    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0xc

    const/4 v8, 0x0

    move-object v2, p0

    move v3, p2

    move v4, p3

    .line 8
    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/common/CellLayout;->isOccupied$default(Lcom/honeyspace/ui/common/CellLayout;IIIIILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 9
    :try_start_0
    invoke-virtual/range {p0 .. p5}, Lcom/honeyspace/ui/common/CellLayout;->createLayoutParams(Landroid/view/View;IIII)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {p0, p1, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    const-string p1, "addItem = ("

    const-string v0, ")"

    .line 10
    invoke-static {p1, p2, v1, p3, v0}, Landroid/support/v4/media/e;->n(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 11
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 12
    iget-object v0, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    const/4 v5, 0x1

    move v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    goto :goto_0

    :catch_0
    move-exception p2

    .line 13
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "addItem "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p1, "addItem already occupied"

    .line 14
    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final addViewToCellWithAnimation(Landroid/view/View;FFI)V
    .locals 12

    const-string v0, "view"

    move-object v2, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    .line 1
    iget v1, v0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    rem-int v5, p4, v1

    .line 2
    div-int v6, p4, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0xe0

    const/4 v11, 0x0

    move-object v1, p0

    move v3, p2

    move v4, p3

    .line 3
    invoke-static/range {v1 .. v11}, Lcom/honeyspace/ui/common/CellLayout;->addViewToCellWithAnimation$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;FFIIIIZILjava/lang/Object;)V

    return-void
.end method

.method public final addViewToCellWithAnimation(Landroid/view/View;FFIIIIZ)V
    .locals 14

    move-object v6, p0

    move-object v7, p1

    move/from16 v8, p4

    move/from16 v9, p6

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    move/from16 v5, p7

    .line 4
    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;IIII)V

    .line 5
    iget-boolean v0, v6, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    const-wide/high16 v1, 0x3fe0000000000000L    # 0.5

    if-eqz v0, :cond_0

    .line 6
    iget v0, v6, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    int-to-double v3, v0

    iget v0, v6, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    sub-int/2addr v0, v8

    sub-int/2addr v0, v9

    int-to-double v10, v0

    goto :goto_0

    .line 7
    :cond_0
    iget v0, v6, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    int-to-double v3, v0

    int-to-double v10, v8

    :goto_0
    int-to-double v12, v9

    mul-double/2addr v12, v1

    add-double/2addr v12, v10

    mul-double/2addr v12, v3

    double-to-int v0, v12

    int-to-float v0, v0

    sub-float v0, p2, v0

    .line 8
    iget v3, v6, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    int-to-double v3, v3

    move/from16 v5, p5

    int-to-double v9, v5

    move/from16 v11, p7

    int-to-double v11, v11

    mul-double/2addr v11, v1

    add-double/2addr v11, v9

    mul-double/2addr v11, v3

    double-to-int v1, v11

    int-to-float v1, v1

    sub-float v1, p3, v1

    const/4 v2, 0x0

    .line 9
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    const/4 v3, 0x2

    new-array v4, v3, [Landroid/animation/PropertyValuesHolder;

    .line 10
    sget-object v9, Landroid/view/View;->TRANSLATION_X:Landroid/util/Property;

    new-array v10, v3, [F

    aput v0, v10, v2

    const/4 v0, 0x1

    const/4 v11, 0x0

    aput v11, v10, v0

    invoke-static {v9, v10}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v9

    aput-object v9, v4, v2

    .line 11
    sget-object v9, Landroid/view/View;->TRANSLATION_Y:Landroid/util/Property;

    new-array v3, v3, [F

    aput v1, v3, v2

    aput v11, v3, v0

    invoke-static {v9, v3}, Landroid/animation/PropertyValuesHolder;->ofFloat(Landroid/util/Property;[F)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    aput-object v1, v4, v0

    .line 12
    invoke-static {p1, v4}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v9

    const-wide/16 v0, 0xe6

    .line 13
    invoke-virtual {v9, v0, v1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 14
    new-instance v10, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;

    move-object v0, v10

    move/from16 v1, p8

    move-object v2, p0

    move-object v3, p1

    move/from16 v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/CellLayout$addViewToCellWithAnimation$1;-><init>(ZLcom/honeyspace/ui/common/CellLayout;Landroid/view/View;II)V

    invoke-virtual {v9, v10}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 15
    invoke-virtual {v9}, Landroid/animation/ObjectAnimator;->start()V

    return-void
.end method

.method public calculateCellSize(II)V
    .locals 1

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutWidth:I

    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutHeight:I

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    div-int/2addr p1, v0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iget p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellY:I

    div-int/2addr p2, p1

    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    return-void
.end method

.method public final createDropView(Landroid/graphics/drawable/Drawable;Landroid/view/DragEvent;I[I)Landroid/widget/ImageView;
    .locals 3

    const-string v0, "event"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "locationOnScreen"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 p0, 0x0

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v2, 0x7

    invoke-static {p1, p0, p0, v2}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getColorFilter()Landroid/graphics/ColorFilter;

    move-result-object v1

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setColorFilter(Landroid/graphics/ColorFilter;)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getX()F

    move-result p1

    aget p0, p4, p0

    int-to-float p0, p0

    add-float/2addr p1, p0

    div-int/lit8 p3, p3, 0x2

    int-to-float p0, p3

    sub-float/2addr p1, p0

    invoke-virtual {v0, p1}, Landroid/view/View;->setX(F)V

    invoke-virtual {p2}, Landroid/view/DragEvent;->getY()F

    move-result p1

    const/4 p2, 0x1

    aget p2, p4, p2

    int-to-float p2, p2

    add-float/2addr p1, p2

    sub-float/2addr p1, p0

    invoke-virtual {v0, p1}, Landroid/view/View;->setY(F)V

    return-object v0
.end method

.method public createLayoutParams(Landroid/view/View;IIII)Lcom/honeyspace/ui/common/CellLayout$LayoutParams;
    .locals 12

    move-object v0, p0

    const-string v1, "view"

    move-object v2, p1

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0x70

    const/4 v11, 0x0

    move-object v2, v1

    move v3, p2

    move v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    invoke-direct/range {v2 .. v11}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;-><init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;ZILkotlin/jvm/internal/f;)V

    iget v2, v0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iget v3, v0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    iget v4, v0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    iget-boolean v0, v0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    return-object v1
.end method

.method public final dropViewToCell(Landroid/view/View;FFI)V
    .locals 12

    const-string v0, "view"

    move-object v2, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    .line 1
    iget v1, v0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    rem-int v5, p4, v1

    .line 2
    div-int v6, p4, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v10, 0xe0

    const/4 v11, 0x0

    move-object v1, p0

    move v3, p2

    move v4, p3

    .line 3
    invoke-static/range {v1 .. v11}, Lcom/honeyspace/ui/common/CellLayout;->dropViewToCell$default(Lcom/honeyspace/ui/common/CellLayout;Landroid/view/View;FFIIIILandroid/graphics/Point;ILjava/lang/Object;)V

    return-void
.end method

.method public final dropViewToCell(Landroid/view/View;FFIIIILandroid/graphics/Point;)V
    .locals 6

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, p0

    move-object v1, p1

    move v2, p4

    move v3, p5

    move v4, p6

    move v5, p7

    .line 4
    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/ui/common/CellLayout;->addItem(Landroid/view/View;IIII)V

    .line 5
    new-instance p7, Landroid/graphics/Point;

    .line 6
    instance-of v0, p1, Lcom/honeyspace/ui/common/iconview/IconView;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v2, p1

    check-cast v2, Lcom/honeyspace/ui/common/iconview/IconView;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    if-eqz v2, :cond_1

    iget v3, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iget v4, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    invoke-direct {p0, v2, v3, v4}, Lcom/honeyspace/ui/common/CellLayout;->getIconCenterPoint(Lcom/honeyspace/ui/common/iconview/IconView;II)Landroid/graphics/Point;

    move-result-object v2

    if-eqz v2, :cond_1

    iget v2, v2, Landroid/graphics/Point;->x:I

    goto :goto_1

    .line 7
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    :goto_1
    if-eqz v0, :cond_2

    .line 8
    move-object v1, p1

    check-cast v1, Lcom/honeyspace/ui/common/iconview/IconView;

    :cond_2
    if-eqz v1, :cond_3

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iget v3, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    invoke-direct {p0, v1, v0, v3}, Lcom/honeyspace/ui/common/CellLayout;->getIconCenterPoint(Lcom/honeyspace/ui/common/iconview/IconView;II)Landroid/graphics/Point;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v0, v0, Landroid/graphics/Point;->y:I

    goto :goto_2

    .line 9
    :cond_3
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 10
    :goto_2
    invoke-direct {p7, v2, v0}, Landroid/graphics/Point;-><init>(II)V

    .line 11
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    if-eqz v0, :cond_5

    .line 12
    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    sub-int/2addr v1, p4

    sub-int/2addr v1, p6

    mul-int/2addr v1, v0

    if-eqz p8, :cond_4

    .line 13
    iget p4, p8, Landroid/graphics/Point;->x:I

    goto :goto_3

    :cond_4
    iget p4, p7, Landroid/graphics/Point;->x:I

    :goto_3
    add-int/2addr v1, p4

    int-to-float p4, v1

    goto :goto_5

    .line 14
    :cond_5
    iget p6, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    mul-int/2addr p6, p4

    if-eqz p8, :cond_6

    iget p4, p8, Landroid/graphics/Point;->x:I

    goto :goto_4

    :cond_6
    iget p4, p7, Landroid/graphics/Point;->x:I

    :goto_4
    add-int/2addr p6, p4

    int-to-float p4, p6

    :goto_5
    sub-float/2addr p2, p4

    .line 15
    iget p4, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    mul-int/2addr p4, p5

    if-eqz p8, :cond_7

    iget p5, p8, Landroid/graphics/Point;->y:I

    goto :goto_6

    :cond_7
    iget p5, p7, Landroid/graphics/Point;->y:I

    :goto_6
    add-int/2addr p4, p5

    int-to-float p4, p4

    sub-float/2addr p3, p4

    const/4 p4, 0x0

    .line 16
    invoke-virtual {p1, p4}, Landroid/view/View;->setVisibility(I)V

    .line 17
    new-instance p5, Landroidx/dynamicanimation/animation/q;

    new-instance p6, Landroidx/dynamicanimation/animation/p;

    invoke-direct {p6}, Landroidx/dynamicanimation/animation/p;-><init>()V

    invoke-direct {p5, p6}, Landroidx/dynamicanimation/animation/q;-><init>(Landroidx/dynamicanimation/animation/p;)V

    .line 18
    new-instance p6, Landroidx/dynamicanimation/animation/r;

    invoke-direct {p6}, Landroidx/dynamicanimation/animation/r;-><init>()V

    const/high16 p7, 0x43480000    # 200.0f

    .line 19
    invoke-virtual {p6, p7}, Landroidx/dynamicanimation/animation/r;->b(F)V

    const p7, 0x3f47ae14    # 0.78f

    .line 20
    invoke-virtual {p6, p7}, Landroidx/dynamicanimation/animation/r;->a(F)V

    .line 21
    iput-object p6, p5, Landroidx/dynamicanimation/animation/q;->s:Landroidx/dynamicanimation/animation/r;

    const p6, 0x3b03126f    # 0.002f

    .line 22
    invoke-virtual {p5, p6}, Landroidx/dynamicanimation/animation/k;->e(F)V

    .line 23
    new-instance p6, Lcom/honeyspace/ui/common/b;

    invoke-direct {p6, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/b;-><init>(Ljava/lang/Object;FFI)V

    invoke-virtual {p5, p6}, Landroidx/dynamicanimation/animation/k;->b(Landroidx/dynamicanimation/animation/i;)V

    .line 24
    new-instance p2, Lcom/honeyspace/ui/common/c;

    invoke-direct {p2, p0, p1, p4}, Lcom/honeyspace/ui/common/c;-><init>(Landroid/view/View;Landroid/view/View;I)V

    invoke-virtual {p5, p2}, Landroidx/dynamicanimation/animation/k;->a(Landroidx/dynamicanimation/animation/h;)V

    const/high16 p0, 0x3f800000    # 1.0f

    .line 25
    invoke-virtual {p5, p0}, Landroidx/dynamicanimation/animation/k;->g(F)V

    const/4 p0, 0x0

    .line 26
    invoke-virtual {p5, p0}, Landroidx/dynamicanimation/animation/q;->k(F)V

    return-void
.end method

.method public final findCellCoordinate(II)Landroid/graphics/Point;
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    if-lez v0, :cond_1

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    if-lez v0, :cond_1

    new-instance v0, Landroid/graphics/Point;

    iget-boolean v1, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    sub-int p1, v1, p1

    :cond_0
    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    div-int/2addr p1, v1

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    div-int/2addr p2, p0

    invoke-direct {v0, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_1
    new-instance v0, Landroid/graphics/Point;

    const/4 p0, 0x0

    invoke-direct {v0, p0, p0}, Landroid/graphics/Point;-><init>(II)V

    :goto_0
    return-object v0
.end method

.method public final findChildByCoordinate(II)Landroid/view/View;
    .locals 0

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->findCellCoordinate(II)Landroid/graphics/Point;

    move-result-object p1

    iget p2, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, p2, p1}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final getAccessibilityMoveOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->accessibilityMoveOperator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    return-object p0
.end method

.method public final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->accessibilityUtils$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method public final getCellHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    return p0
.end method

.method public final getCellLayoutHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutHeight:I

    return p0
.end method

.method public final getCellLayoutWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutWidth:I

    return p0
.end method

.method public final getCellSize()Landroid/graphics/Point;
    .locals 2

    new-instance v0, Landroid/graphics/Point;

    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellY:I

    invoke-direct {v0, v1, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object v0
.end method

.method public final getCellWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    return p0
.end method

.method public final getCellX()I
    .locals 0

    .line 1
    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    return p0
.end method

.method public final getCellX(Landroid/view/View;)I
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result p0

    return p0
.end method

.method public final getCellY()I
    .locals 0

    .line 1
    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellY:I

    return p0
.end method

.method public final getCellY(Landroid/view/View;)I
    .locals 0

    const-string p0, "view"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result p0

    return p0
.end method

.method public final getChildAt(II)Landroid/view/View;
    .locals 4

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/ui/common/CellLayout$getChildAt$1;->INSTANCE:Lcom/honeyspace/ui/common/CellLayout$getChildAt$1;

    invoke-static {p0, v0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    new-instance v0, Lcn/f;

    invoke-direct {v0, p0}, Lcn/f;-><init>(Lcn/g;)V

    :cond_0
    invoke-virtual {v0}, Lcn/f;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    if-lt p1, v2, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v3

    add-int/2addr v3, v2

    const/4 v2, 0x1

    sub-int/2addr v3, v2

    if-gt p1, v3, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v3

    if-lt p2, v3, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v3

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v1

    add-int/2addr v1, v3

    sub-int/2addr v1, v2

    if-gt p2, v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    check-cast p0, Landroid/view/View;

    return-object p0
.end method

.method public final getChildWithId(I)Landroid/view/View;
    .locals 3

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    invoke-virtual {p0}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Landroid/view/View;

    instance-of v2, v1, Lcom/honeyspace/sdk/transition/SearchableView;

    if-eqz v2, :cond_1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/transition/SearchableView;

    invoke-interface {v2}, Lcom/honeyspace/sdk/transition/SearchableView;->getItemId()I

    move-result v2

    if-eq v2, p1, :cond_2

    :cond_1
    instance-of v2, v1, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    if-eqz v2, :cond_3

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;

    invoke-interface {v1}, Lcom/honeyspace/ui/common/widget/WidgetDropAcceptable;->getContainerId()I

    move-result v1

    if-ne v1, p1, :cond_3

    :cond_2
    const/4 v1, 0x1

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public final getChildWithRank(I)Landroid/view/View;
    .locals 2

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    rem-int v1, p1, v0

    div-int/2addr p1, v0

    invoke-virtual {p0, v1, p1}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final getDragOutlineProvider()Lcom/honeyspace/ui/common/drag/DragOutlineProvider;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->dragOutlineProvider:Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    return-object p0
.end method

.method public final getFolderChildAt(II)Lcom/honeyspace/ui/common/iconview/FolderIconView;
    .locals 4

    invoke-static {p0}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$$inlined$filterIsInstance$1;->INSTANCE:Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$$inlined$filterIsInstance$1;

    invoke-static {p0, v0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;->INSTANCE:Lcom/honeyspace/ui/common/CellLayout$getFolderChildAt$1;

    invoke-static {p0, v0}, Lcn/m;->z0(Lcn/j;Lum/c;)Lcn/g;

    move-result-object p0

    new-instance v0, Lcn/f;

    invoke-direct {v0, p0}, Lcn/f;-><init>(Lcn/g;)V

    :cond_0
    invoke-virtual {v0}, Lcn/f;->hasNext()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v0}, Lcn/f;->next()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v2

    if-ne v2, p1, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v1

    if-ne v1, p2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    const/4 p0, 0x0

    :goto_1
    check-cast p0, Lcom/honeyspace/ui/common/iconview/FolderIconView;

    return-object p0
.end method

.method public final getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_0
    if-eqz p0, :cond_1

    instance-of v0, p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/honeyspace/ui/common/FastRecyclerView;

    return-object p0

    :cond_0
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public final getOccupied()Lcom/honeyspace/ui/common/GridOccupancy;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    return-object p0
.end method

.method public final getOnDropViewToCellFinished()Lum/c;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lum/c;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->onDropViewToCellFinished:Lum/c;

    return-object p0
.end method

.method public getPageIndex()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->pageIndex:I

    return p0
.end method

.method public final getRank(Landroid/view/View;)I
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    mul-int/2addr v0, p0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public initAccessibilityMoveOperator(Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 0

    const-string p0, "iconView"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public final isOccupied(IIII)Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/GridOccupancy;->isOccupied(IIII)Z

    move-result p0

    return p0
.end method

.method public final isRtl()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    return p0
.end method

.method public final layoutChild(Landroid/view/View;)V
    .locals 4

    const-string v0, "child"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iget v2, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    iget v3, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    invoke-virtual {v0, v1, v2, v3, p0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->setup(IIIZ)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getX()I

    move-result p0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getY()I

    move-result v1

    iget v2, v0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    add-int/2addr v2, p0

    iget v0, v0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    add-int/2addr v0, v1

    invoke-virtual {p1, p0, v1, v2, v0}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method public moveToOutside(Lcom/honeyspace/ui/common/iconview/IconView;Z)V
    .locals 0

    const-string p0, "iconView"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onDrag(Landroid/view/DragEvent;Landroid/graphics/Point;)V
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "diffPoint"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/CellLayout;->editGuideDrawable:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getAlpha()I

    move-result v0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_2

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->editGuideAlpha:F

    const/4 v3, 0x0

    cmpg-float v0, v0, v3

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    if-nez v1, :cond_2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/CellLayout;->drawEditGuideView(Landroid/graphics/Canvas;)V

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/CellLayout;->dragOutlineProvider:Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->getShowOutlinePresenter()Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->update(Landroid/graphics/Canvas;)V

    :cond_3
    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout;->dragOutlineProvider:Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/drag/DragOutlineProvider;->getHideOutlinePresenter()Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/DragOutlinePresenter;->update(Landroid/graphics/Canvas;)V

    :cond_4
    return-void
.end method

.method public onLayout(ZIIII)V
    .locals 0

    const/4 p1, 0x3

    const/4 p2, 0x0

    const/4 p3, 0x0

    invoke-static {p0, p3, p3, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    :goto_0
    if-ge p3, p1, :cond_1

    invoke-virtual {p0, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p4

    const/16 p5, 0x8

    if-eq p4, p5, :cond_0

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/common/CellLayout;->layoutChild(Landroid/view/View;)V

    :cond_0
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onMeasure(II)V
    .locals 3

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    add-int/2addr v1, v0

    sub-int/2addr p1, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    add-int/2addr v1, v0

    sub-int/2addr p2, v1

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutWidth:I

    if-ne v0, p1, :cond_0

    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutHeight:I

    if-eq v0, p2, :cond_1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize(II)V

    :cond_1
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_3

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-eq v1, v2, :cond_2

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->measureChild(Landroid/view/View;)V

    :cond_2
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method public final pullNextPage(Landroid/view/DragEvent;Landroid/graphics/Point;)Lmm/n;
    .locals 7

    const-string v0, "event"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "point"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getFrViewTypeParent()Lcom/honeyspace/ui/common/FastRecyclerView;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/CellLayout;->getPageIndex()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget v4, Lcom/honeyspace/ui/common/R$dimen;->hint_page_scroll_zone:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v3

    mul-float/2addr v3, v2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isNextPageValid()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->isNextPageValid()Z

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "pullNextPage() return by "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->isVisibleScreen(I)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->animatePullingPages(I)V

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result v2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v4, v3

    cmpl-float v2, v2, v4

    const/4 v4, -0x1

    const/4 v5, 0x1

    if-gtz v2, :cond_2

    iget v2, p2, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v6

    int-to-float v6, v6

    sub-float/2addr v6, v3

    cmpl-float v2, v2, v6

    if-lez v2, :cond_4

    :cond_2
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result v2

    invoke-direct {p0, v1, v2, v0}, Lcom/honeyspace/ui/common/CellLayout;->canDragToRightPage(IILcom/honeyspace/ui/common/FastRecyclerView;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    move v4, v5

    :goto_0
    add-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->animatePullingPages(I)V

    goto :goto_1

    :cond_4
    invoke-virtual {p1}, Landroid/view/DragEvent;->getX()F

    move-result p1

    cmpg-float p1, p1, v3

    if-ltz p1, :cond_5

    iget p1, p2, Landroid/graphics/Point;->x:I

    int-to-float p1, p1

    cmpg-float p1, p1, v3

    if-gez p1, :cond_7

    :cond_5
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/FastRecyclerView;->getPageCount()I

    move-result p1

    invoke-direct {p0, v1, p1, v0}, Lcom/honeyspace/ui/common/CellLayout;->canDragToLeftPage(IILcom/honeyspace/ui/common/FastRecyclerView;)Z

    move-result p1

    if-eqz p1, :cond_7

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout;->isRtl:Z

    if-eqz p0, :cond_6

    move v4, v5

    :cond_6
    add-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/FastRecyclerView;->animatePullingPages(I)V

    :cond_7
    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_2

    :cond_8
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method public final removeItem(IIII)V
    .locals 7

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xc

    const/4 v6, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/ui/common/CellLayout;->isOccupied$default(Lcom/honeyspace/ui/common/CellLayout;IIIIILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->getChildAt(II)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/CellLayout;->removeView(Landroid/view/View;)V

    iget-object v1, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    const/4 v6, 0x0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    :cond_0
    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .locals 8

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_0

    instance-of v1, v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    if-eqz v1, :cond_0

    check-cast v0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isNonOccupancy()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v4

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellHSpan()I

    move-result v5

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellVSpan()I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/honeyspace/ui/common/GridOccupancy;->markCells(IIIIZ)V

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    const-string v3, "removeView = ("

    const-string v4, ","

    const-string v5, ") id= "

    invoke-static {v3, v1, v4, v0, v5}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public final setAccessibilityMoveOperator(Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout;->accessibilityMoveOperator:Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    return-void
.end method

.method public final setBackgroundAlpha(FZ)Lmm/n;
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_3

    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutBackgroundAlpha:F

    cmpg-float v1, v1, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutBackgroundAlpha:F

    const/16 v1, 0xff

    int-to-float v1, v1

    mul-float/2addr p1, v1

    float-to-int p1, p1

    if-nez p2, :cond_2

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_1

    :cond_2
    sget-object p2, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/LauncherAnimUtils;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/util/LauncherAnimUtils;->getDRAWABLE_ALPHA()Landroid/util/IntProperty;

    move-result-object p2

    new-array v1, v2, [I

    aput p1, v1, v3

    invoke-static {v0, p2, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    const-wide/16 v1, 0x12c

    invoke-virtual {p1, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    new-instance p2, Lcom/honeyspace/ui/common/CellLayout$setBackgroundAlpha$lambda$16$lambda$15$$inlined$doOnEnd$1;

    invoke-direct {p2, v0, p0}, Lcom/honeyspace/ui/common/CellLayout$setBackgroundAlpha$lambda$16$lambda$15$$inlined$doOnEnd$1;-><init>(Landroid/graphics/drawable/Drawable;Lcom/honeyspace/ui/common/CellLayout;)V

    invoke-virtual {p1, p2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->start()V

    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_2

    :cond_3
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method public final setCellHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    return-void
.end method

.method public final setCellLayoutHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutHeight:I

    return-void
.end method

.method public final setCellLayoutWidth(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellLayoutWidth:I

    return-void
.end method

.method public final setCellSize(II)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout;->cellHeight:I

    return-void
.end method

.method public final setCellWidth(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellWidth:I

    return-void
.end method

.method public final setCellX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    return-void
.end method

.method public final setCellY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellY:I

    return-void
.end method

.method public final setDragOutlineProvider(Lcom/honeyspace/ui/common/drag/DragOutlineProvider;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout;->dragOutlineProvider:Lcom/honeyspace/ui/common/drag/DragOutlineProvider;

    return-void
.end method

.method public final setEditGuideVisible(IZ)Lmm/n;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/CellLayout;->editGuideDrawable:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    const/high16 p1, 0x3f000000    # 0.5f

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout;->editGuideAlpha:F

    cmpg-float v1, v1, p1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->editGuideAlpha:F

    const/16 v1, 0xff

    int-to-float v1, v1

    mul-float/2addr p1, v1

    float-to-int p1, p1

    if-nez p2, :cond_3

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    goto :goto_2

    :cond_3
    iget-object p2, p0, Lcom/honeyspace/ui/common/CellLayout;->alphaAnimator:Landroid/util/IntProperty;

    new-array v1, v2, [I

    aput p1, v1, v3

    invoke-static {v0, p2, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Landroid/util/Property;[I)Landroid/animation/ObjectAnimator;

    move-result-object p2

    const-string v1, "setEditGuideVisible$lambda$19$lambda$18"

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;

    invoke-direct {v1, v0, p1, p0}, Lcom/honeyspace/ui/common/CellLayout$setEditGuideVisible$lambda$19$lambda$18$$inlined$doOnEnd$1;-><init>(Landroid/graphics/drawable/Drawable;ILcom/honeyspace/ui/common/CellLayout;)V

    invoke-virtual {p2, v1}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const-wide/16 p0, 0x12c

    invoke-virtual {p2, p0, p1}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    invoke-virtual {p2}, Landroid/animation/ObjectAnimator;->start()V

    :goto_2
    sget-object p0, Lmm/n;->a:Lmm/n;

    goto :goto_3

    :cond_4
    const/4 p0, 0x0

    :goto_3
    return-object p0
.end method

.method public final setGridSize(II)V
    .locals 1

    if-lez p1, :cond_1

    if-gtz p2, :cond_0

    goto :goto_0

    :cond_0
    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout;->cellX:I

    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout;->cellY:I

    new-instance v0, Lcom/honeyspace/ui/common/GridOccupancy;

    invoke-direct {v0, p1, p2}, Lcom/honeyspace/ui/common/GridOccupancy;-><init>(II)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    const/4 p1, 0x3

    const/4 p2, 0x0

    const/4 v0, 0x0

    invoke-static {p0, v0, v0, p1, p2}, Lcom/honeyspace/ui/common/CellLayout;->calculateCellSize$default(Lcom/honeyspace/ui/common/CellLayout;IIILjava/lang/Object;)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final setIsBounceNeeded(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/CellLayout;->isBounceNeeded:Z

    return-void
.end method

.method public final setOccupied(Lcom/honeyspace/ui/common/GridOccupancy;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout;->occupied:Lcom/honeyspace/ui/common/GridOccupancy;

    return-void
.end method

.method public final setOnDropViewToCellFinished(Lum/c;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/c;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout;->onDropViewToCellFinished:Lum/c;

    return-void
.end method
