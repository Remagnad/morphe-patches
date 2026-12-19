.class public final Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo$Companion$TabletDeepShortCutInfo;
.super Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TabletDeepShortCutInfo"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public updateInfo(Landroid/content/Context;II)V
    .locals 2

    const-string v0, "context"

    const-string v1, "context.resources"

    invoke-static {p1, v0, v1}, Lcom/honeyspace/ui/common/parser/a;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_deep_shortcut_height_dp_tablet:I

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->setHeight(I)V

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->deep_shortcut_padding_top_tablet:I

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->setTopPadding(I)V

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->deep_shortcut_padding_bottom_tablet:I

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->setBottompadding(I)V

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->deep_shortcut_padding_horizontal_tablet:I

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->setHorizontalPadding(I)V

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_deep_shortcut_text_size_dp_tablet:I

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->setTextSize(F)V

    return-void
.end method
