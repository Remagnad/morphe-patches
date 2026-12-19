.class public final Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout;
.super Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout;->Companion:Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;-><init>()V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldTitleInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldTitleInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setTitleInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldGlobalOptionInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldGlobalOptionInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setGlobalOptionInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldDeepShortCutInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldDeepShortCutInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setDeepShortCutInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$DeepShortcutInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldNotificationInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldNotificationInfo;-><init>()V

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setNotificationInfo$uicommon_release(Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldArrowInfo;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/FoldQuickOptionLayout$Companion$FoldArrowInfo;-><init>()V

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

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_popup_fraction_criteria_dp_winner:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setCriteria(I)V

    invoke-super {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->updateLayoutInfo(Landroid/content/Context;II)V

    return-void
.end method
