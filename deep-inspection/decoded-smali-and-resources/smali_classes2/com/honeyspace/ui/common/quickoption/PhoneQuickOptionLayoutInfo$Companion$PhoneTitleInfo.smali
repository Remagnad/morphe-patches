.class public final Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneTitleInfo;
.super Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PhoneTitleInfo"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public updateLayoutInfo(Landroid/content/Context;II)V
    .locals 3

    const-string v0, "context"

    const-string v1, "context.resources"

    invoke-static {p1, v0, v1}, Lcom/honeyspace/ui/common/parser/a;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->quick_option_title_container_height_dp:I

    invoke-virtual {v1, v0, p2, p3, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->setContainerHeight(I)V

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->quick_option_title_text_size_dp:I

    invoke-virtual {v1, v0, p2, p3, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->setTextSize(F)V

    invoke-super {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->updateLayoutInfo(Landroid/content/Context;II)V

    return-void
.end method
