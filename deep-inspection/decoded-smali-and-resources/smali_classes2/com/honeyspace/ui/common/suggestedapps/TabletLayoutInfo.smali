.class public final Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;
.super Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;
.source "SourceFile"


# instance fields
.field private containerHeight:I

.field private containerPaddingBottom:I

.field private containerPaddingEnd:I

.field private containerPaddingStart:I

.field private final extraPadding:I

.field private iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    invoke-direct {v0, p1}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    new-instance v1, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;

    invoke-direct {v1, p1}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/iconview/style/TabletIconStyleFactory;->isLargeTablet()Z

    move-result p1

    const/4 v1, 0x5

    if-eqz p1, :cond_0

    new-instance p1, Landroid/graphics/Point;

    const/16 v2, 0x8

    invoke-direct {p1, v2, v1}, Landroid/graphics/Point;-><init>(II)V

    goto :goto_0

    :cond_0
    new-instance p1, Landroid/graphics/Point;

    const/4 v2, 0x6

    invoke-direct {p1, v2, v1}, Landroid/graphics/Point;-><init>(II)V

    :goto_0
    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    sget p1, Lcom/honeyspace/ui/common/R$fraction;->panel_layout_side_padding_for_tablet:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getWidth()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->extraPadding:I

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->container_height_tablet:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getHeight()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerHeight:I

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->container_padding_width_tablet:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result v1

    add-int/2addr v1, p1

    iput v1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingStart:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getWidth()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result v0

    add-int/2addr v0, p1

    iput v0, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingEnd:I

    if-eqz p3, :cond_1

    sget p1, Lcom/honeyspace/ui/common/R$fraction;->container_padding_bottom_new_dex:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getHeight()I

    move-result p3

    invoke-virtual {p0, p1, p3}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p1

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object p2

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    add-int/2addr p1, p2

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    :goto_1
    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingBottom:I

    return-void
.end method


# virtual methods
.method public getContainerHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerHeight:I

    return p0
.end method

.method public getContainerPaddingBottom()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingBottom:I

    return p0
.end method

.method public getContainerPaddingEnd()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingEnd:I

    return p0
.end method

.method public getContainerPaddingStart()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingStart:I

    return p0
.end method

.method public getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-object p0
.end method

.method public setContainerHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerHeight:I

    return-void
.end method

.method public setContainerPaddingBottom(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingBottom:I

    return-void
.end method

.method public setContainerPaddingEnd(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingEnd:I

    return-void
.end method

.method public setContainerPaddingStart(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->containerPaddingStart:I

    return-void
.end method

.method public setIconStyleInfo(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method
