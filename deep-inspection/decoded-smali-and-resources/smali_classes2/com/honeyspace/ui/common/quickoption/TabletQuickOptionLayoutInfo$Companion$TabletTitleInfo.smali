.class public final Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo$Companion$TabletTitleInfo;
.super Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/quickoption/TabletQuickOptionLayoutInfo$Companion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "TabletTitleInfo"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;-><init>()V

    return-void
.end method


# virtual methods
.method public updateLayoutInfo(Landroid/content/Context;II)V
    .locals 2

    const-string v0, "context"

    const-string v1, "context.resources"

    invoke-static {p1, v0, v1}, Lcom/honeyspace/ui/common/parser/a;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_title_container_height_dp_tablet:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->setContainerHeight(I)V

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_title_text_size_dp_tablet:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->setTextSize(F)V

    invoke-super {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->updateLayoutInfo(Landroid/content/Context;II)V

    return-void
.end method
