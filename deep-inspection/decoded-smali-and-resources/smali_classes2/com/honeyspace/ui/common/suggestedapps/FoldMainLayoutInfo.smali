.class public final Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;
.super Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;
.source "SourceFile"


# instance fields
.field private containerHeight:I

.field private containerPaddingEnd:I

.field private containerPaddingStart:I

.field private iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;-><init>(Landroid/content/Context;)V

    if-eqz p3, :cond_0

    new-instance p1, Landroid/graphics/Point;

    const/4 p3, 0x4

    invoke-direct {p1, p3, p3}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/graphics/Point;

    const/4 p3, 0x6

    const/4 v0, 0x5

    invoke-direct {p1, p3, v0}, Landroid/graphics/Point;-><init>(II)V

    :goto_0
    const/4 p3, 0x0

    invoke-virtual {p2, p1, p3}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    sget p1, Lcom/honeyspace/ui/common/R$fraction;->container_height_fold_main:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getAvailableHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerHeight:I

    sget p1, Lcom/honeyspace/ui/common/R$fraction;->container_padding_width_fold_main:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getAvailableWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getLeftInset()I

    move-result p3

    add-int/2addr p3, p2

    iput p3, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerPaddingStart:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getAvailableWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getRightInset()I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerPaddingEnd:I

    return-void
.end method


# virtual methods
.method public getContainerHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerHeight:I

    return p0
.end method

.method public getContainerPaddingEnd()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerPaddingEnd:I

    return p0
.end method

.method public getContainerPaddingStart()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerPaddingStart:I

    return p0
.end method

.method public getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-object p0
.end method

.method public setContainerHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerHeight:I

    return-void
.end method

.method public setContainerPaddingEnd(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerPaddingEnd:I

    return-void
.end method

.method public setContainerPaddingStart(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->containerPaddingStart:I

    return-void
.end method

.method public setIconStyleInfo(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method
