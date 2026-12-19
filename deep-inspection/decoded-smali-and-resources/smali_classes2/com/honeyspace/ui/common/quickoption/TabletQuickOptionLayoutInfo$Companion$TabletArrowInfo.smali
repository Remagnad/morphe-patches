.class public final Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo$Companion$TabletArrowInfo;
.super Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TabletArrowInfo"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;-><init>()V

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

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->popup_arrow_width_dp_tablet:I

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->setWidth(I)V

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->popup_arrow_height_dp_tablet:I

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->setHeight(I)V

    return-void
.end method
