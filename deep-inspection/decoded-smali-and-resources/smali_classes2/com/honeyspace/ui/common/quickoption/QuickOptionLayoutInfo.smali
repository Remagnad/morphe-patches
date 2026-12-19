.class public Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

.field private static instance:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;


# instance fields
.field public arrowInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

.field private criteria:I

.field public deepShortCutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

.field public globalOptionInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;

.field private height:I

.field public notificationInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

.field private popupBottomMinMargin:I

.field private popupGapBetweenIcon:I

.field private popupGapBetweenWidget:I

.field private popupHorizontalMinMargin:I

.field private popupTopMinMargin:I

.field public titleInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

.field private width:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getInstance$cp()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->instance:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    return-object v0
.end method

.method public static final synthetic access$setInstance$cp(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;)V
    .locals 0

    sput-object p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->instance:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    return-void
.end method


# virtual methods
.method public final getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->arrowInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "arrowInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getCriteria()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    return p0
.end method

.method public final getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->deepShortCutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "deepShortCutInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getGlobalOptionInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->globalOptionInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "globalOptionInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getHeight()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->height:I

    return p0
.end method

.method public final getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->notificationInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "notificationInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getPopupBottomMinMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupBottomMinMargin:I

    return p0
.end method

.method public final getPopupGapBetweenIcon()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupGapBetweenIcon:I

    return p0
.end method

.method public final getPopupGapBetweenWidget()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupGapBetweenWidget:I

    return p0
.end method

.method public final getPopupHorizontalMinMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupHorizontalMinMargin:I

    return p0
.end method

.method public final getPopupTopMinMargin()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupTopMinMargin:I

    return p0
.end method

.method public final getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->titleInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "titleInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getWidth()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->width:I

    return p0
.end method

.method public final setArrowInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->arrowInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    return-void
.end method

.method public final setCriteria(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    return-void
.end method

.method public final setDeepShortCutInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->deepShortCutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    return-void
.end method

.method public final setGlobalOptionInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->globalOptionInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;

    return-void
.end method

.method public final setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->height:I

    return-void
.end method

.method public final setNotificationInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->notificationInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    return-void
.end method

.method public final setPopupBottomMinMargin(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupBottomMinMargin:I

    return-void
.end method

.method public final setPopupGapBetweenIcon(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupGapBetweenIcon:I

    return-void
.end method

.method public final setPopupGapBetweenWidget(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupGapBetweenWidget:I

    return-void
.end method

.method public final setPopupHorizontalMinMargin(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupHorizontalMinMargin:I

    return-void
.end method

.method public final setPopupTopMinMargin(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupTopMinMargin:I

    return-void
.end method

.method public final setTitleInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->titleInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    return-void
.end method

.method public final setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->width:I

    return-void
.end method

.method public updateLayoutInfo(Landroid/content/Context;II)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-float v1, v1

    float-to-int v1, v1

    sget-object v2, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    sget v4, Lcom/honeyspace/ui/common/R$dimen;->quick_option_gap_between_popup_and_icon_dp:I

    invoke-virtual {v2, v0, v1, v3, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v3

    float-to-int v3, v3

    iput v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupGapBetweenIcon:I

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    sget v4, Lcom/honeyspace/ui/common/R$dimen;->quick_option_gap_between_popup_and_widget_dp:I

    invoke-virtual {v2, v0, v1, v3, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v3

    float-to-int v3, v3

    iput v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupGapBetweenWidget:I

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    sget v4, Lcom/honeyspace/ui/common/R$dimen;->quick_option_horizontal_minimum_margin:I

    invoke-virtual {v2, v0, v1, v3, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v3

    float-to-int v3, v3

    iput v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupHorizontalMinMargin:I

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    sget v4, Lcom/honeyspace/ui/common/R$dimen;->quick_option_top_minimum_margin:I

    invoke-virtual {v2, v0, v1, v3, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v3

    float-to-int v3, v3

    iput v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupTopMinMargin:I

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    sget v4, Lcom/honeyspace/ui/common/R$dimen;->quick_option_bottom_minimum_margin:I

    invoke-virtual {v2, v0, v1, v3, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getPxSizeInProportionToSw(Landroid/content/res/Resources;III)F

    move-result v0

    float-to-int v0, v0

    iput v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->popupBottomMinMargin:I

    iput p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->width:I

    iput p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->height:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object p2

    iget p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    invoke-virtual {p2, p1, v1, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->updateLayoutInfo(Landroid/content/Context;II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getGlobalOptionInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;

    move-result-object p2

    iget p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    invoke-virtual {p2, p1, v1, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;->updateInfo(Landroid/content/Context;II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getDeepShortCutInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;

    move-result-object p2

    iget p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    invoke-virtual {p2, p1, v1, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;->updateInfo(Landroid/content/Context;II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object p2

    iget p3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    invoke-virtual {p2, p1, v1, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->updateInfo(Landroid/content/Context;II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object p2

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->criteria:I

    invoke-virtual {p2, p1, v1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->updateInfo(Landroid/content/Context;II)V

    return-void
.end method
