.class public Lcom/honeyspace/ui/common/model/LayoutStyle;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;,
        Lcom/honeyspace/ui/common/model/LayoutStyle$WhenMappings;
    }
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final cutout:Landroid/graphics/Rect;

.field private final deviceType:Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;

.field private height:I

.field private final insets:Landroid/graphics/Insets;

.field private final isLandscape:Z

.field private final isMainDisplay:Z

.field private layoutInfo:Lcom/honeyspace/ui/common/model/LayoutInfo;

.field private width:I

.field private final windowBounds$delegate:Lmm/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->context:Landroid/content/Context;

    new-instance v0, Lcom/honeyspace/ui/common/model/LayoutStyle$windowBounds$2;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/model/LayoutStyle$windowBounds$2;-><init>(Lcom/honeyspace/ui/common/model/LayoutStyle;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->windowBounds$delegate:Lmm/d;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getCutout()Landroid/graphics/Rect;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->cutout:Landroid/graphics/Rect;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result v1

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->isLandscape:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->height:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/common/ui/window/WindowBounds;->getWidth()I

    move-result v1

    iget v0, v0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->width:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/model/LayoutStyle;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->insets:Landroid/graphics/Insets;

    sget-object v0, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    const-string v2, "context.resources.configuration"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lcom/honeyspace/common/utils/SemWrapper;->isMainDisplay(Landroid/content/res/Configuration;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->isMainDisplay:Z

    sget-object v1, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v0, Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;->TABLET:Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v1

    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;->FOLD_MAIN:Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;->PHONE:Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;

    :goto_0
    iput-object v0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->deviceType:Lcom/honeyspace/ui/common/model/LayoutStyle$DeviceType;

    sget-object v1, Lcom/honeyspace/ui/common/model/LayoutStyle$WhenMappings;->$EnumSwitchMapping$0:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v0, v1, v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_3

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    new-instance v0, Lcom/honeyspace/ui/common/model/FoldMainLayoutInfo;

    iget v1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->width:I

    iget v2, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->height:I

    invoke-direct {v0, p1, v1, v2}, Lcom/honeyspace/ui/common/model/FoldMainLayoutInfo;-><init>(Landroid/content/Context;II)V

    goto :goto_1

    :cond_2
    new-instance p0, Landroidx/fragment/app/y;

    invoke-direct {p0}, Landroidx/fragment/app/y;-><init>()V

    throw p0

    :cond_3
    new-instance v0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;

    iget v1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->width:I

    iget v2, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->height:I

    invoke-direct {v0, p1, v1, v2}, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;-><init>(Landroid/content/Context;II)V

    goto :goto_1

    :cond_4
    new-instance v0, Lcom/honeyspace/ui/common/model/LayoutInfo;

    iget v1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->width:I

    iget v2, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->height:I

    invoke-direct {v0, p1, v1, v2}, Lcom/honeyspace/ui/common/model/LayoutInfo;-><init>(Landroid/content/Context;II)V

    :goto_1
    iput-object v0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->layoutInfo:Lcom/honeyspace/ui/common/model/LayoutInfo;

    return-void
.end method

.method private final getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->windowBounds$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getCutout()Landroid/graphics/Rect;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->cutout:Landroid/graphics/Rect;

    return-object p0
.end method

.method public final getInsets()Landroid/graphics/Insets;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->insets:Landroid/graphics/Insets;

    return-object p0
.end method

.method public final getLayoutInfo()Lcom/honeyspace/ui/common/model/LayoutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->layoutInfo:Lcom/honeyspace/ui/common/model/LayoutInfo;

    return-object p0
.end method

.method public final isLandscape()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->isLandscape:Z

    return p0
.end method

.method public final setLayoutInfo(Lcom/honeyspace/ui/common/model/LayoutInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/LayoutStyle;->layoutInfo:Lcom/honeyspace/ui/common/model/LayoutInfo;

    return-void
.end method
