.class public final Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;
.super Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;
.source "SourceFile"


# instance fields
.field private containerHeight:I

.field private iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "windowBounds"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    new-instance p2, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Point;

    const/4 v0, 0x4

    const/4 v1, 0x5

    invoke-direct {p1, v0, v1}, Landroid/graphics/Point;-><init>(II)V

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getIconStyle(Landroid/graphics/Point;I)Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    sget p1, Lcom/honeyspace/ui/common/R$fraction;->container_height_fold_front:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getAvailableHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;->getValue(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;->containerHeight:I

    return-void
.end method


# virtual methods
.method public getContainerHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;->containerHeight:I

    return p0
.end method

.method public getIconStyleInfo()Lcom/honeyspace/sdk/source/entity/IconStyle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-object p0
.end method

.method public setContainerHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;->containerHeight:I

    return-void
.end method

.method public setIconStyleInfo(Lcom/honeyspace/sdk/source/entity/IconStyle;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;->iconStyleInfo:Lcom/honeyspace/sdk/source/entity/IconStyle;

    return-void
.end method
