.class public abstract Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final availableHeight:I

.field private final availableWidth:I

.field private containerPaddingBottom:I

.field private containerPaddingEnd:I

.field private containerPaddingStart:I

.field private final context:Landroid/content/Context;

.field private final height:I

.field private final leftInset:I

.field private final rightInset:I

.field private final width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->context:Landroid/content/Context;

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->width:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->height:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Point;->x:I

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->availableWidth:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getBaseScreenSize()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    iput v0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->availableHeight:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->left:I

    iput v0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->leftInset:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsetsIgnoreCutout()Landroid/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Insets;->right:I

    iput v1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->rightInset:I

    sget v2, Lcom/honeyspace/ui/common/R$fraction;->container_padding_width:I

    invoke-virtual {p0, v2, p1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result v3

    add-int/2addr v3, v0

    iput v3, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingStart:I

    invoke-virtual {p0, v2, p1}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p1

    add-int/2addr p1, v1

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingEnd:I

    invoke-virtual {p2}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->bottom:I

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingBottom:I

    return-void
.end method


# virtual methods
.method public final getAvailableHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->availableHeight:I

    return p0
.end method

.method public final getAvailableWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->availableWidth:I

    return p0
.end method

.method public abstract getContainerHeight()I
.end method

.method public getContainerPaddingBottom()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingBottom:I

    return p0
.end method

.method public getContainerPaddingEnd()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingEnd:I

    return p0
.end method

.method public getContainerPaddingStart()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingStart:I

    return p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->height:I

    return p0
.end method

.method public abstract getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;
.end method

.method public final getLeftInset()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->leftInset:I

    return p0
.end method

.method public final getRightInset()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->rightInset:I

    return p0
.end method

.method public final getValue(II)I
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroid/content/res/Resources;->getFraction(III)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public final getWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->width:I

    return p0
.end method

.method public abstract setContainerHeight(I)V
.end method

.method public setContainerPaddingBottom(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingBottom:I

    return-void
.end method

.method public setContainerPaddingEnd(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingEnd:I

    return-void
.end method

.method public setContainerPaddingStart(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->containerPaddingStart:I

    return-void
.end method

.method public abstract setIconStyleInfo(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
.end method
