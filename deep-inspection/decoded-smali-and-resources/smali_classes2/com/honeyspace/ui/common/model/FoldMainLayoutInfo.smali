.class public final Lcom/honeyspace/ui/common/model/FoldMainLayoutInfo;
.super Lcom/honeyspace/ui/common/model/LayoutInfo;
.source "SourceFile"


# instance fields
.field private final multiselectPanelButtonImageSize:I


# direct methods
.method public constructor <init>(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/model/LayoutInfo;-><init>(Landroid/content/Context;II)V

    sget p1, Lcom/honeyspace/ui/common/R$fraction;->multi_select_panel_button_sw_ratio_fold_main:I

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/model/LayoutInfo;->getValue(II)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/model/FoldMainLayoutInfo;->multiselectPanelButtonImageSize:I

    return-void
.end method


# virtual methods
.method public getMultiselectPanelButtonImageSize()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/model/FoldMainLayoutInfo;->multiselectPanelButtonImageSize:I

    return p0
.end method
