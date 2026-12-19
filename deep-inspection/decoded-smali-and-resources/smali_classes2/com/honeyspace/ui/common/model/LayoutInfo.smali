.class public Lcom/honeyspace/ui/common/model/LayoutInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final context:Landroid/content/Context;

.field private final height:I

.field private final hintPageWidth:I

.field private final hintPageWidthPadding:I

.field private final multiselectPanelButtonImageSize:I

.field private final multiselectPanelButtonTextMarginStart:I

.field private final multiselectPanelHeight:I

.field private final multiselectPanelHorizontalMargin:I

.field private final multiselectPanelTextSize:I

.field private final multiselectPanelTopMargin:I

.field private final width:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->context:Landroid/content/Context;

    iput p2, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->width:I

    iput p3, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->height:I

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_total_layout_height_ratio:I

    invoke-virtual {p0, v0, p3}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelHeight:I

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_button_sw_ratio:I

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelButtonImageSize:I

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_top_margin_ratio:I

    invoke-virtual {p0, v0, p3}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelTopMargin:I

    sget p3, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_horizontal_margin_ratio:I

    invoke-virtual {p0, p3, p2}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelHorizontalMargin:I

    sget p3, Lcom/honeyspace/ui/common/R$fraction;->hint_page_width_gap_fraction_ratio:I

    invoke-virtual {p0, p3, p2}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->hintPageWidth:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->hint_page_width_padding:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->hintPageWidthPadding:I

    sget p3, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_textview_start_margin_ratio:I

    invoke-virtual {p0, p3, p2}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelButtonTextMarginStart:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$dimen;->multi_select_panel_text_size:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelTextSize:I

    return-void
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->height:I

    return p0
.end method

.method public getHintPageWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->hintPageWidth:I

    return p0
.end method

.method public getHintPageWidthPadding()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->hintPageWidthPadding:I

    return p0
.end method

.method public getMultiselectPanelButtonImageSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelButtonImageSize:I

    return p0
.end method

.method public getMultiselectPanelButtonTextMarginStart()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelButtonTextMarginStart:I

    return p0
.end method

.method public getMultiselectPanelHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelHeight:I

    return p0
.end method

.method public getMultiselectPanelHorizontalMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelHorizontalMargin:I

    return p0
.end method

.method public getMultiselectPanelTextSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelTextSize:I

    return p0
.end method

.method public getMultiselectPanelTopMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->multiselectPanelTopMargin:I

    return p0
.end method

.method public final getValue(I)I
    .locals 0

    .line 2
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->context:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0
.end method

.method public final getValue(II)I
    .locals 1

    .line 1
    iget-object p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->context:Landroid/content/Context;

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

    iget p0, p0, Lcom/honeyspace/ui/common/model/LayoutInfo;->width:I

    return p0
.end method
