.class public final Lcom/honeyspace/ui/common/model/TabletLayoutInfo;
.super Lcom/honeyspace/ui/common/model/LayoutInfo;
.source "SourceFile"


# instance fields
.field private hintPageWidth:I

.field private hintPageWidthPadding:I

.field private multiselectPanelButtonImageSize:I

.field private multiselectPanelButtonTextMarginStart:I

.field private multiselectPanelHeight:I

.field private multiselectPanelHorizontalMargin:I

.field private multiselectPanelTextSize:I

.field private multiselectPanelTopMargin:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/model/LayoutInfo;-><init>(Landroid/content/Context;II)V

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_total_layout_height_ratio_tablet:I

    invoke-virtual {p0, v0, p3}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->max_multi_select_panel_total_layout_height_ratio:I

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(I)I

    move-result v1

    if-le v0, v1, :cond_0

    move v0, v1

    :cond_0
    iput v0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelHeight:I

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_button_sw_ratio_tablet:I

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelButtonImageSize:I

    sget v0, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_top_margin_ratio_tablet:I

    invoke-virtual {p0, v0, p3}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelTopMargin:I

    sget p3, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_horizontal_margin_ratio_tablet:I

    invoke-virtual {p0, p3, p2}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelHorizontalMargin:I

    sget p3, Lcom/honeyspace/ui/common/R$fraction;->hint_page_width_gap_fraction_ratio:I

    invoke-virtual {p0, p3, p2}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->hintPageWidth:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->hint_page_width_padding:I

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p3

    iput p3, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->hintPageWidthPadding:I

    sget p3, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_textview_start_margin_ratio:I

    invoke-virtual {p0, p3, p2}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p2

    iput p2, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelButtonTextMarginStart:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget p2, Lcom/honeyspace/ui/common/R$dimen;->multi_select_panel_text_size_tablet:I

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelTextSize:I

    return-void
.end method


# virtual methods
.method public getHintPageWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->hintPageWidth:I

    return p0
.end method

.method public getHintPageWidthPadding()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->hintPageWidthPadding:I

    return p0
.end method

.method public getMultiselectPanelButtonImageSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelButtonImageSize:I

    return p0
.end method

.method public getMultiselectPanelButtonTextMarginStart()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelButtonTextMarginStart:I

    return p0
.end method

.method public getMultiselectPanelHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelHeight:I

    return p0
.end method

.method public getMultiselectPanelHorizontalMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelHorizontalMargin:I

    return p0
.end method

.method public getMultiselectPanelTextSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelTextSize:I

    return p0
.end method

.method public getMultiselectPanelTopMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelTopMargin:I

    return p0
.end method

.method public setHintPageWidth(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->hintPageWidth:I

    return-void
.end method

.method public setHintPageWidthPadding(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->hintPageWidthPadding:I

    return-void
.end method

.method public setMultiselectPanelButtonImageSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelButtonImageSize:I

    return-void
.end method

.method public setMultiselectPanelButtonTextMarginStart(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelButtonTextMarginStart:I

    return-void
.end method

.method public setMultiselectPanelHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelHeight:I

    return-void
.end method

.method public setMultiselectPanelHorizontalMargin(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelHorizontalMargin:I

    return-void
.end method

.method public setMultiselectPanelTextSize(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelTextSize:I

    return-void
.end method

.method public setMultiselectPanelTopMargin(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/model/TabletLayoutInfo;->multiselectPanelTopMargin:I

    return-void
.end method
