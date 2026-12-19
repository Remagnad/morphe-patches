.class public final Lcom/honeyspace/ui/common/CellLayout$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/CellLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LayoutParams"
.end annotation


# instance fields
.field private cellHSpan:I

.field private cellVSpan:I

.field private cellX:I

.field private cellY:I

.field private inset:Landroid/graphics/Rect;

.field private isLockedToGrid:Z

.field private isNonOccupancy:Z

.field private resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

.field private tmpCellX:I

.field private tmpCellY:I

.field private x:I

.field private y:I


# direct methods
.method public constructor <init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;Z)V
    .locals 1

    const/4 v0, -0x1

    .line 13
    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    const/4 v0, 0x1

    .line 14
    iput-boolean v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isLockedToGrid:Z

    .line 15
    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellX:I

    .line 16
    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellY:I

    .line 17
    iput p3, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellHSpan:I

    .line 18
    iput p4, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellVSpan:I

    .line 19
    iput-object p5, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

    .line 20
    iput-object p6, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->inset:Landroid/graphics/Rect;

    .line 21
    iput-boolean p7, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isNonOccupancy:Z

    return-void
.end method

.method public synthetic constructor <init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;ZILkotlin/jvm/internal/f;)V
    .locals 10

    and-int/lit8 v0, p8, 0x10

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v7, v1

    goto :goto_0

    :cond_0
    move-object v7, p5

    :goto_0
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_1

    move-object v8, v1

    goto :goto_1

    :cond_1
    move-object/from16 v8, p6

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

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    .line 12
    invoke-direct/range {v2 .. v9}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;-><init>(IIIILcom/honeyspace/ui/common/widget/ResizeResult;Landroid/graphics/Rect;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/common/CellLayout$LayoutParams;)V
    .locals 1

    const-string v0, "source"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$MarginLayoutParams;)V

    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellHSpan:I

    .line 3
    iput v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellVSpan:I

    .line 4
    iput-boolean v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isLockedToGrid:Z

    .line 5
    iget v0, p1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellX:I

    iput v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellX:I

    .line 6
    iget v0, p1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellY:I

    iput v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellY:I

    .line 7
    iget v0, p1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellHSpan:I

    iput v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellHSpan:I

    .line 8
    iget v0, p1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellVSpan:I

    iput v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellVSpan:I

    .line 9
    iget-object v0, p1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

    iput-object v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

    .line 10
    iget-object v0, p1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->inset:Landroid/graphics/Rect;

    iput-object v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->inset:Landroid/graphics/Rect;

    .line 11
    iget-boolean p1, p1, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isNonOccupancy:Z

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isNonOccupancy:Z

    return-void
.end method


# virtual methods
.method public final getCellHSpan()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellHSpan:I

    return p0
.end method

.method public final getCellVSpan()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellVSpan:I

    return p0
.end method

.method public final getCellX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellX:I

    return p0
.end method

.method public final getCellY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellY:I

    return p0
.end method

.method public final getInset()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->inset:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getResizeResult()Lcom/honeyspace/ui/common/widget/ResizeResult;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

    return-object p0
.end method

.method public final getTmpCellX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->tmpCellX:I

    return p0
.end method

.method public final getTmpCellY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->tmpCellY:I

    return p0
.end method

.method public final getX()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->x:I

    return p0
.end method

.method public final getY()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->y:I

    return p0
.end method

.method public final isLockedToGrid()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isLockedToGrid:Z

    return p0
.end method

.method public final isNonOccupancy()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isNonOccupancy:Z

    return p0
.end method

.method public final setCellHSpan(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellHSpan:I

    return-void
.end method

.method public final setCellVSpan(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellVSpan:I

    return-void
.end method

.method public final setCellX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellX:I

    return-void
.end method

.method public final setCellY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellY:I

    return-void
.end method

.method public final setInset(Landroid/graphics/Rect;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->inset:Landroid/graphics/Rect;

    return-void
.end method

.method public final setLockedToGrid(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isLockedToGrid:Z

    return-void
.end method

.method public final setNonOccupancy(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isNonOccupancy:Z

    return-void
.end method

.method public final setResizeResult(Lcom/honeyspace/ui/common/widget/ResizeResult;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

    return-void
.end method

.method public final setTmpCellX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->tmpCellX:I

    return-void
.end method

.method public final setTmpCellY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->tmpCellY:I

    return-void
.end method

.method public final setX(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->x:I

    return-void
.end method

.method public final setY(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->y:I

    return-void
.end method

.method public final setup(IIIZ)V
    .locals 6

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->isLockedToGrid:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellHSpan:I

    iget v1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellVSpan:I

    iget v2, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellX:I

    iget v3, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->cellY:I

    if-eqz p4, :cond_1

    sub-int/2addr p3, v2

    sub-int v2, p3, v0

    :cond_1
    mul-int p3, v0, p1

    add-int/lit8 v0, v0, -0x1

    add-int/2addr p3, v0

    iget p4, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sub-int/2addr p3, p4

    iget v4, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    sub-int/2addr p3, v4

    iput p3, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    mul-int p3, v1, p2

    add-int/lit8 v1, v1, -0x1

    add-int/2addr p3, v1

    iget v4, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sub-int/2addr p3, v4

    iget v5, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    sub-int/2addr p3, v5

    iput p3, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    mul-int/2addr v2, p1

    add-int/2addr v2, p4

    iput v2, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->x:I

    mul-int/2addr v3, p2

    add-int/2addr v3, v4

    iput v3, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->y:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getWidth()I

    move-result p1

    add-int/2addr p1, v0

    iget p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sub-int/2addr p1, p2

    iget p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    sub-int/2addr p1, p2

    iput p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->resizeResult:Lcom/honeyspace/ui/common/widget/ResizeResult;

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/widget/ResizeResult;->getHeight()I

    move-result p1

    add-int/2addr p1, v1

    iget p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sub-int/2addr p1, p2

    iget p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    sub-int/2addr p1, p2

    iput p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    :cond_2
    iget-object p1, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->inset:Landroid/graphics/Rect;

    if-eqz p1, :cond_3

    iget p2, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->x:I

    iget p3, p1, Landroid/graphics/Rect;->left:I

    sub-int/2addr p2, p3

    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->x:I

    iget p2, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->y:I

    iget p4, p1, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p4

    iput p2, p0, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->y:I

    iget p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget v0, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr p3, v0

    add-int/2addr p3, p2

    iput p3, p0, Landroid/view/ViewGroup$MarginLayoutParams;->width:I

    iget p2, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr p4, p1

    add-int/2addr p4, p2

    iput p4, p0, Landroid/view/ViewGroup$MarginLayoutParams;->height:I

    :cond_3
    return-void
.end method
