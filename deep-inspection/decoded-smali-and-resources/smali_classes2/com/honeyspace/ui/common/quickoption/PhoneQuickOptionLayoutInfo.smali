.class public final Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo;
.super Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneTitleInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneTitleInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setTitleInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneGlobalOptionInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneGlobalOptionInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setGlobalOptionInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneDeepShortCutInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneDeepShortCutInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setDeepShortCutInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneNotificationInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneNotificationInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setNotificationInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneArrowInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/PhoneQuickOptionLayoutInfo$Companion$PhoneArrowInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setArrowInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;)V

    return-void
.end method


# virtual methods
.method public updateLayoutInfo(Landroid/content/Context;II)V
    .locals 2

    const-string v0, "context"

    const-string v1, "context.resources"

    invoke-static {p1, v0, v1}, Lcom/honeyspace/ui/common/parser/a;->e(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_popup_fraction_criteria_dp:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setCriteria(I)V

    invoke-super {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->updateLayoutInfo(Landroid/content/Context;II)V

    return-void
.end method
