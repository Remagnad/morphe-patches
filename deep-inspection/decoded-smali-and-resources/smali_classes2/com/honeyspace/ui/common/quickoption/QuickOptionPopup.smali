.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;
.super Landroid/widget/LinearLayout;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$Companion;
    }
.end annotation


# static fields
.field private static final BORDER_SHADOW_PADDING_PX:I = 0x3

.field private static final BORDER_SHADOW_PADDING_PX_TASKBAR:F = 4.0f

.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$Companion;


# instance fields
.field private arrow:Lcom/honeyspace/ui/common/quickoption/ArrowView;

.field private backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

.field private deepShortcutCount:I

.field private globalOptionView:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

.field private globalSettingsDataSources:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private handleSoftKeyBoard:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final inflater:Landroid/view/LayoutInflater;

.field private lastTouchPoint:Landroid/graphics/PointF;

.field private final layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

.field private notificationList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/service/notification/StatusBarNotification;",
            ">;"
        }
    .end annotation
.end field

.field public originalItemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

.field public originalItemView:Landroid/view/View;

.field private final outLineProvider:Landroid/view/ViewOutlineProvider;

.field private popupMoveDistance:I

.field private popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

.field private quickOptionAccessibilityUtil:Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

.field private final quickOptionBg$delegate:Lmm/d;

.field public quickOptionColorUtils:Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private quickOptionContainer:Landroid/view/ViewGroup;

.field private quickOptionContentView:Landroid/view/ViewGroup;

.field private quickOptionRootView:Landroid/view/ViewGroup;

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public screen:Landroid/view/ViewGroup;

.field private final tag:Ljava/lang/String;

.field private titleView:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

.field private windowOptions:Lcom/honeyspace/ui/common/quickoption/WindowOptions;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7

    .line 1
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x6

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 7

    .line 2
    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x4

    const/4 v6, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string p2, "QuickOptionPopup"

    .line 5
    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->tag:Ljava/lang/String;

    .line 6
    new-instance p2, Landroid/graphics/PointF;

    invoke-direct {p2}, Landroid/graphics/PointF;-><init>()V

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->lastTouchPoint:Landroid/graphics/PointF;

    .line 7
    sget-object p2, Lnm/o;->e:Lnm/o;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->notificationList:Ljava/util/List;

    .line 8
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$quickOptionBg$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$quickOptionBg$2;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionBg$delegate:Lmm/d;

    .line 9
    sget-object p2, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$handleSoftKeyBoard$1;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$handleSoftKeyBoard$1;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->handleSoftKeyBoard:Lum/a;

    .line 10
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const-string p3, "from(context)"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inflater:Landroid/view/LayoutInflater;

    .line 11
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionAccessibilityUtil:Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

    .line 12
    sget-object p2, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    .line 13
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$1;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$1;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->outLineProvider:Landroid/view/ViewOutlineProvider;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;IILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_0

    const/4 p2, 0x0

    :cond_0
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_1

    const/4 p3, 0x0

    .line 3
    :cond_1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public static final synthetic access$getBackgroundUtils$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/sdk/BackgroundUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    return-object p0
.end method

.method public static final synthetic access$getDeepShortcutCount$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->deepShortcutCount:I

    return p0
.end method

.method public static final synthetic access$getGlobalOptionView$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalOptionView:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    return-object p0
.end method

.method public static final synthetic access$getNotificationList$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->notificationList:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getTitleView$p(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->titleView:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    return-object p0
.end method

.method private final addArrow()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getHeight()I

    move-result v0

    .line 2
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getWidth()I

    move-result v2

    .line 3
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    const/4 v7, 0x0

    const-string v8, "popupPosition"

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->getArrowXPosition()I

    move-result v4

    .line 4
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    .line 5
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isAboveAnchor()Z

    move-result v6

    move-object v1, p0

    move v3, v0

    .line 6
    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->addArrow(IIIIZ)V

    .line 7
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isAboveAnchor()Z

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->adjustBgMarginForArrow(IZ)V

    return-void

    :cond_0
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    .line 8
    :cond_1
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7

    .line 9
    :cond_2
    invoke-static {v8}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v7
.end method

.method private final addArrow(IIIIZ)V
    .locals 7

    .line 10
    new-instance v0, Lcom/honeyspace/ui/common/quickoption/ArrowView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/ArrowView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->arrow:Lcom/honeyspace/ui/common/quickoption/ArrowView;

    .line 11
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionColorUtils()Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    move-result-object v6

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    .line 12
    invoke-virtual/range {v0 .. v6}, Lcom/honeyspace/ui/common/quickoption/ArrowView;->initView(IIIIZLcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)V

    .line 13
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppOverlayWindow()Z

    move-result p1

    if-nez p1, :cond_0

    .line 14
    invoke-direct {p0, p5, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->adjustYPositionToAddArrow(ZI)V

    .line 15
    :cond_0
    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionRootView:Landroid/view/ViewGroup;

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->arrow:Lcom/honeyspace/ui/common/quickoption/ArrowView;

    if-eqz p0, :cond_1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_1
    const-string p0, "arrow"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2

    :cond_2
    const-string p0, "quickOptionRootView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p2
.end method

.method private final adjustBgMarginForArrow(IZ)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-static {p0, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p2, :cond_0

    iget p0, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    sub-int/2addr p0, p1

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    goto :goto_0

    :cond_0
    iget p2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    add-int/2addr p2, p1

    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget p2, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int/2addr p2, p1

    iput p2, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_0
    return-void

    :cond_1
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    const-string p0, "quickOptionContentView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final adjustMoveDistance(I)I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->arrow:Lcom/honeyspace/ui/common/quickoption/ArrowView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    sub-int/2addr p1, v0

    add-int/lit8 p1, p1, -0x3

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->quick_option_keyboard_bottom_margin:I

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    add-int/2addr p0, p1

    return p0

    :cond_0
    const-string p0, "arrow"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final adjustPopupPosition(I)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->setYPosition()V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getHeight()I

    move-result v2

    add-int/2addr v2, v0

    sub-int/2addr v1, v2

    if-le p1, v1, :cond_0

    sub-int/2addr p1, v1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->adjustMoveDistance(I)I

    move-result p1

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMoveDistance:I

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMove(Z)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMoveDistance:I

    :goto_0
    return-void

    :cond_1
    const-string p0, "popupPosition"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final adjustYPositionToAddArrow(ZI)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    add-int/2addr v0, p2

    invoke-virtual {p0, v0}, Landroid/view/View;->setMinimumHeight(I)V

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz p1, :cond_0

    iget p0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int/2addr p0, p2

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_0

    :cond_0
    iget p1, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    add-int/2addr p1, p2

    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_0
    return-void

    :cond_1
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final applyBackground()V
    .locals 8

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionBg()Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;

    move-result-object v2

    new-instance v3, Landroid/graphics/Rect;

    iget v4, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget v5, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-direct {p0, v5}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getBackgroundTopMargin(I)I

    move-result v5

    iget v6, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget v7, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    add-int/2addr v6, v7

    iget v0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getBackgroundTopMargin(I)I

    move-result v0

    add-int/2addr v0, v1

    invoke-direct {v3, v4, v5, v6, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isAboveAnchor()Z

    move-result p0

    invoke-virtual {v2, v3, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;->applyBackground(Landroid/graphics/Rect;Z)V

    return-void

    :cond_1
    const-string p0, "popupPosition"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final bringToFrontOfFolder()V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_popup_elevation_folder:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    return-void
.end method

.method public static synthetic close$default(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p2, p2, 0x1

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->close(Landroid/view/ViewGroup;)V

    return-void
.end method

.method public static synthetic composeChildViews$default(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/source/GlobalSettingsDataSource;ILcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lum/a;ZILjava/lang/Object;)V
    .locals 19

    move/from16 v0, p17

    and-int/lit8 v1, v0, 0x40

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    move-object v9, v1

    goto :goto_0

    :cond_0
    move-object/from16 v9, p7

    :goto_0
    and-int/lit16 v1, v0, 0x4000

    if-eqz v1, :cond_1

    sget-object v1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$composeChildViews$1;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$composeChildViews$1;

    move-object/from16 v17, v1

    goto :goto_1

    :cond_1
    move-object/from16 v17, p15

    :goto_1
    const v1, 0x8000

    and-int/2addr v0, v1

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move/from16 v18, v0

    goto :goto_2

    :cond_2
    move/from16 v18, p16

    :goto_2
    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v12, p10

    move-object/from16 v13, p11

    move/from16 v14, p12

    move-object/from16 v15, p13

    move-object/from16 v16, p14

    invoke-virtual/range {v2 .. v18}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->composeChildViews(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/source/GlobalSettingsDataSource;ILcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lum/a;Z)V

    return-void
.end method

.method private final getArrowXPosition(Landroid/view/View;)I
    .locals 0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/FrameLayout$LayoutParams;

    iget p0, p0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    div-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, -0x3

    return p0
.end method

.method private final getBackgroundTopMargin(I)I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    const/4 v1, 0x0

    const-string v2, "popupPosition"

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isLocatedUpAndDown()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isAboveAnchor()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getHeight()I

    move-result p0

    sub-int/2addr p1, p0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getHeight()I

    move-result p0

    add-int/2addr p1, p0

    goto :goto_0

    :cond_1
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    return p1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final getPaddingInDp()I
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {v0, v1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method private final getQuickOptionBg()Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionBg$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;

    return-object p0
.end method

.method private final isDefaultHome(Landroid/content/Context;)Z
    .locals 1

    invoke-static {}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/PackageManagerWrapper;

    move-result-object p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, v0}, Lcom/android/systemui/shared/system/PackageManagerWrapper;->getHomeActivities(Ljava/util/List;)Landroid/content/ComponentName;

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final isFullScreen()Z
    .locals 4

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getVisibleTasks()Ljava/util/List;

    move-result-object p0

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningTaskInfo;

    iget-boolean v2, v1, Landroid/app/ActivityManager$RunningTaskInfo;->isRunning:Z

    if-eqz v2, :cond_0

    iget-object v2, v1, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "this as java.lang.String).toLowerCase()"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    const-string v3, "com.sec.android.app.launcher"

    invoke-static {v2, v3, v0}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-direct {v2, v1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;-><init>(Landroid/app/TaskInfo;)V

    iget v1, v2, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->windowingMode:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_2

    const/4 v3, 0x6

    if-eq v1, v3, :cond_2

    goto :goto_0

    :cond_2
    return v2

    :cond_3
    return v0
.end method

.method private final onRemovedNotificationMainView()V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->getLocationRelativeToAnchor()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getViewHeight()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getDividerHeight()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {p0, v0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->updateLayoutParamOnNotificationRemoved(ZI)V

    invoke-direct {p0, v0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->updateArrowPosition(ZI)V

    return-void

    :cond_1
    const-string p0, "popupPosition"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static synthetic populateAndShow$default(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;ILjava/lang/Object;)V
    .locals 18

    move/from16 v0, p17

    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    move-object v10, v0

    goto :goto_0

    :cond_0
    move-object/from16 v10, p9

    :goto_0
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v11, p10

    move-object/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p13

    move-object/from16 v15, p14

    move-object/from16 v16, p15

    move-object/from16 v17, p16

    invoke-virtual/range {v1 .. v17}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->populateAndShow(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;)V

    return-void
.end method

.method private final popupMove(Z)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMoveDistance:I

    sub-int v3, v2, v3

    if-gez v3, :cond_0

    sub-int/2addr v2, v1

    iput v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMoveDistance:I

    :cond_0
    iget v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMoveDistance:I

    if-eqz p1, :cond_1

    neg-int v3, v3

    :cond_1
    add-int/2addr v2, v3

    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->arrow:Lcom/honeyspace/ui/common/quickoption/ArrowView;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_2

    const/4 v1, 0x4

    :cond_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isDockedTaskBarChild()Z

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->applyBackground()V

    :cond_3
    return-void

    :cond_4
    const-string p0, "arrow"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setEditFolderName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 1

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalOptionView:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->getFolderOption()Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.EditFolderName"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/common/quickoption/EditFolderName;

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$setEditFolderName$1;

    invoke-direct {v0, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$setEditFolderName$1;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->setFocusCallback(Lcom/honeyspace/ui/common/quickoption/EditFolderName$EditFolderFocusChangeListener;)V

    goto :goto_0

    :cond_0
    const-string p0, "globalOptionView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private final setElevation()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_popup_elevation:I

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setElevation(F)V

    return-void

    :cond_0
    const-string p0, "quickOptionContentView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setPaddingForShadow()V
    .locals 3

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    add-int/lit8 v1, v1, 0x6

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isLocatedUpAndDown()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/lit8 v1, v1, 0x6

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getHeight()I

    move-result v2

    add-int/2addr v2, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    add-int/lit8 v2, v1, 0x6

    :goto_0
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/4 v0, 0x3

    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    return-void

    :cond_1
    const-string p0, "popupPosition"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setShadow()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setPaddingForShadow()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setElevation()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->bringToFrontOfFolder()V

    return-void
.end method

.method private final setupContainerView()V
    .locals 6

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionRootView:Landroid/view/ViewGroup;

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionRootView:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    const-string v2, "quickOptionRootView"

    if-eqz v0, :cond_4

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionRootView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_3

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    const-string v3, "quickOptionContentView"

    if-eqz v2, :cond_2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionBg()Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;

    move-result-object v0

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v0, v2, v4, v5}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;->addToParentView(Landroid/view/ViewGroup;II)V

    sget v0, Lcom/honeyspace/ui/common/R$layout;->quickoption_container:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    invoke-virtual {p0, v0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inflateAndAdd(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionColorUtils()Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getBackgroundColor()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method private final setupDeepShortcutView(Ljava/util/List;ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;Z",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            ")V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->deepShortcutCount:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$layout;->deep_shortcut_container:I

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz v2, :cond_0

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/databinding/DeepShortcutContainerBinding;

    invoke-virtual {v0, p1}, Lcom/honeyspace/ui/common/databinding/DeepShortcutContainerBinding;->setDeepShortcuts(Ljava/util/List;)V

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.DeepShortcutContainer"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionColorUtils()Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    move-result-object p0

    invoke-virtual {p1, p2, p3, p0, p4}, Lcom/honeyspace/ui/common/quickoption/DeepShortcutContainer;->bindDeepShortcut(ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;Lcom/honeyspace/sdk/HoneySharedData;)V

    return-void

    :cond_0
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final setupNotificationView(Ljava/util/List;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/service/notification/StatusBarNotification;",
            ">;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    return-void

    :cond_0
    iput-object v1, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->notificationList:Ljava/util/List;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    sget v4, Lcom/honeyspace/ui/common/R$layout;->quickoption_notification:I

    iget-object v5, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    const/4 v6, 0x0

    if-eqz v5, :cond_4

    const/4 v7, 0x1

    invoke-static {v3, v4, v5, v7}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/ui/common/databinding/QuickoptionNotificationBinding;

    const/4 v4, 0x0

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/databinding/QuickoptionNotificationBinding;->setNotification(Landroid/service/notification/StatusBarNotification;)V

    invoke-virtual {v3}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v4

    instance-of v5, v4, Lcom/honeyspace/ui/common/quickoption/NotificationView;

    if-eqz v5, :cond_1

    move-object v6, v4

    check-cast v6, Lcom/honeyspace/ui/common/quickoption/NotificationView;

    :cond_1
    if-eqz v6, :cond_2

    invoke-virtual {v6, v2}, Lcom/honeyspace/ui/common/quickoption/NotificationView;->inject(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    :cond_2
    invoke-virtual {v3}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v3

    const-string v4, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.NotificationView"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/quickoption/NotificationView;

    invoke-direct {v0, v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->updateNotificationView(Lcom/honeyspace/ui/common/quickoption/NotificationView;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    const-string v3, "context"

    invoke-static {v9, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v4, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

    invoke-virtual {v4, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getScreenIdForQuickOptions(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "1021"

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    const/16 v17, 0x0

    invoke-static/range {v8 .. v17}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v7, :cond_3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-static {v9, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getScreenIdForQuickOptions(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "1022"

    const-wide/16 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x38

    const/16 v17, 0x0

    invoke-static/range {v8 .. v17}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    :cond_3
    return-void

    :cond_4
    const-string v0, "quickOptionContainer"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method

.method private final setupTitleView(Ljava/lang/String;IZ)V
    .locals 4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isFolderItem()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/honeyspace/ui/common/R$layout;->quickoption_folder_title:I

    goto :goto_0

    :cond_0
    sget v0, Lcom/honeyspace/ui/common/R$layout;->quickoption_title:I

    :goto_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_5

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inflateAndAdd(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->titleView:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    const-string v1, "titleView"

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v3

    invoke-virtual {v0, v3, p2, p1, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->init(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ILjava/lang/String;Z)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->titleView:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionColorUtils()Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getForegroundColor()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalOptionView:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    if-eqz p1, :cond_2

    iget-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->titleView:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p0

    invoke-virtual {p1, p2, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->addSideButton(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    return-void

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    const-string p0, "globalOptionView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_4
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method private final setupWindowOptions(Lcom/honeyspace/ui/common/quickoption/WindowOptions;)V
    .locals 2

    sget v0, Lcom/honeyspace/ui/common/R$layout;->window_options:I

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz v1, :cond_0

    invoke-virtual {p0, v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inflateAndAdd(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionColorUtils()Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getForegroundColor()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/quickoption/WindowOptions;->setupWindowOptions(Landroid/view/View;)V

    return-void

    :cond_0
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private final updateArrowPosition(ZI)V
    .locals 3

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->arrow:Lcom/honeyspace/ui/common/quickoption/ArrowView;

    const/4 v0, 0x0

    const-string v1, "arrow"

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const-string v2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    iget v2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int/2addr v2, p2

    iput v2, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->arrow:Lcom/honeyspace/ui/common/quickoption/ArrowView;

    if-eqz p0, :cond_0

    invoke-virtual {p0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    return-void
.end method

.method private final updateLayoutParamOnNotificationRemoved(ZI)V
    .locals 4

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-static {v2, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionRootView:Landroid/view/ViewGroup;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    const-string v1, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams"

    invoke-static {p0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/widget/LinearLayout$LayoutParams;

    iget v1, p0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    sub-int/2addr v1, p2

    iput v1, p0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    iget p0, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    sub-int/2addr p0, p2

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    iget p0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    sub-int/2addr p0, p2

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-eqz p1, :cond_0

    iget p0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    add-int/2addr p0, p2

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :cond_0
    return-void

    :cond_1
    const-string p0, "quickOptionRootView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_2
    const-string p0, "quickOptionContentView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method private final updateNotificationView(Lcom/honeyspace/ui/common/quickoption/NotificationView;)V
    .locals 7

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getViewHeight()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getLeftPadding()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getTopPadding()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getRightPadding()I

    move-result v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getBottomPadding()I

    move-result v3

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/view/View;->setPaddingRelative(IIII)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getIconSize()I

    move-result v2

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getTitleHeight()I

    move-result v3

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getContentHeight()I

    move-result v4

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getTitleTextSize()I

    move-result v5

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getNotificationInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$NotificationInfo;->getContentTextSize()I

    move-result v6

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Lcom/honeyspace/ui/common/quickoption/NotificationView;->updateViews(IIIII)V

    return-void
.end method


# virtual methods
.method public final addArrowForPanel(Landroid/view/View;)V
    .locals 7

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getHeight()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getWidth()I

    move-result v2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getArrowXPosition(Landroid/view/View;)I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v5

    const/4 v6, 0x1

    move-object v1, p0

    move v3, v0

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->addArrow(IIIIZ)V

    const/4 p1, 0x1

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->adjustBgMarginForArrow(IZ)V

    return-void
.end method

.method public final adjustCornerRadius()V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    const-string v1, "quickOptionContainer"

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/view/View;->setClipToOutline(Z)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    const-string v4, "quickOptionContentView"

    if-eqz v0, :cond_2

    invoke-virtual {v0, v3}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionBg()Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;

    move-result-object v0

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->outLineProvider:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v0, v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;->adjustCornerRadius(Landroid/view/ViewOutlineProvider;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->outLineProvider:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->outLineProvider:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    return-void

    :cond_0
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final animateOpen(Landroid/view/ViewGroup;Landroid/view/View;Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;)V
    .locals 1

    const-string v0, "root"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "quickOptionAccessibilityUtil"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppOverlayWindow()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_0
    sget-object p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;

    invoke-virtual {p1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAnimationCreator;->createOpenAnimation(Landroid/view/View;)Landroid/animation/AnimatorSet;

    move-result-object p1

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$animateOpen$1;

    invoke-direct {v0, p0, p3, p2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$animateOpen$1;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;Landroid/view/View;)V

    invoke-virtual {p1, v0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method public final close(Landroid/view/ViewGroup;)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v3

    if-eq v3, v2, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_3

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result p1

    if-eq p1, v2, :cond_2

    goto :goto_1

    :cond_2
    move v0, v1

    :goto_1
    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3
    :goto_2
    return-void
.end method

.method public final closeKeyboard()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->titleView:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->closeKeyboard()V

    return-void

    :cond_0
    const-string p0, "titleView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final composeChildViews(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/source/GlobalSettingsDataSource;ILcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lum/a;Z)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lum/a;",
            "Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/service/notification/StatusBarNotification;",
            ">;Z",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "I",
            "Lcom/honeyspace/sdk/BackgroundUtils;",
            "Landroid/view/ViewGroup;",
            "Lum/a;",
            "Z)V"
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move-object/from16 v11, p5

    move-object/from16 v12, p8

    move-object/from16 v13, p9

    move/from16 v14, p10

    move-object/from16 v0, p11

    move-object/from16 v1, p13

    move-object/from16 v2, p14

    move-object/from16 v15, p15

    const-string v3, "itemInfo"

    invoke-static {v9, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "honeyPot"

    invoke-static {v10, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "close"

    move-object/from16 v7, p3

    invoke-static {v7, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "disableCandidateAppCache"

    move-object/from16 v5, p4

    invoke-static {v5, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "honeySharedData"

    invoke-static {v11, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "scope"

    move-object/from16 v6, p6

    invoke-static {v6, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "deepShortcutList"

    invoke-static {v12, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "notification"

    invoke-static {v13, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "globalSettingsDataSource"

    invoke-static {v0, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "backgroundUtil"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "screenView"

    invoke-static {v2, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "handleSoftKeyBoard"

    invoke-static {v15, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v8, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalSettingsDataSources:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v1, v8, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    invoke-virtual {v8, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setScreen(Landroid/view/ViewGroup;)V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setupContainerView()V

    new-instance v4, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "context"

    invoke-static {v1, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v4

    move-object/from16 v2, p0

    move-object v9, v3

    move-object/from16 v3, p2

    move-object v15, v4

    move-object/from16 v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;-><init>(Landroid/content/Context;Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V

    iput-object v15, v8, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalOptionView:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    new-instance v6, Lcom/honeyspace/ui/common/quickoption/WindowOptions;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v6

    move-object/from16 v2, p5

    move-object/from16 v4, p1

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/quickoption/WindowOptions;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lum/a;)V

    iput-object v6, v8, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->windowOptions:Lcom/honeyspace/ui/common/quickoption/WindowOptions;

    move-object/from16 v0, p7

    move/from16 v1, p12

    move/from16 v2, p16

    invoke-direct {v8, v0, v1, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setupTitleView(Ljava/lang/String;IZ)V

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isApplicationItem()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->isMinimalBatteryUse()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v8, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->isDefaultHome(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isRunningTaskChild()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    invoke-direct {v8, v12, v14, v10, v11}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setupDeepShortcutView(Ljava/util/List;ZLcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;)V

    :cond_2
    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isRunningTaskItem()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    iget-object v0, v8, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->windowOptions:Lcom/honeyspace/ui/common/quickoption/WindowOptions;

    if-eqz v0, :cond_3

    invoke-direct {v8, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setupWindowOptions(Lcom/honeyspace/ui/common/quickoption/WindowOptions;)V

    goto :goto_0

    :cond_3
    const-string v0, "windowOptions"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_0
    if-nez v14, :cond_5

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isWidgetItem()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isStackedWidgetItem()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-direct {v8, v13, v10}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setupNotificationView(Ljava/util/List;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->isMinimalBatteryUse()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->isDefaultHome(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface/range {p1 .. p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isDockedTaskBarChild()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->isFullScreen()Z

    move-result v0

    if-nez v0, :cond_8

    :cond_6
    iget-object v0, v8, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalOptionView:Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;

    if-eqz v0, :cond_7

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->setupGlobalOptionContainer(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    goto :goto_1

    :cond_7
    const-string v0, "globalOptionView"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_8
    :goto_1
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setEditFolderName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    move-object/from16 v0, p15

    iput-object v0, v8, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->handleSoftKeyBoard:Lum/a;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getSaLogging()Lcom/honeyspace/common/log/SALogging;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->INSTANCE:Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;

    invoke-virtual {v2, v10}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getScreenId(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v4, p1

    invoke-virtual {v2, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLoggerHelper;->getEventId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x38

    const/4 v9, 0x0

    move-object/from16 p0, v0

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v2

    move-wide/from16 p4, v4

    move-object/from16 p6, v6

    move-object/from16 p7, v7

    move/from16 p8, v8

    move-object/from16 p9, v9

    invoke-static/range {p0 .. p9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final containsTouch(II)Z
    .locals 1

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p0

    return p0

    :cond_0
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getComponentName(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Landroid/content/ComponentName;
    .locals 1

    const-string p0, "itemInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    instance-of p1, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->originalItemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "originalItemInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getOriginalItemView()Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->originalItemView:Landroid/view/View;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "originalItemView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getQuickOptionColorUtils()Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionColorUtils:Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "quickOptionColorUtils"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getSaLogging()Lcom/honeyspace/common/log/SALogging;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getScreen()Landroid/view/ViewGroup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->screen:Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "screen"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getUserId(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Ljava/lang/Integer;
    .locals 1

    const-string p0, "itemInfo"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    instance-of p1, p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    check-cast p0, Lcom/honeyspace/sdk/source/entity/AppItem;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final inflateAndAdd(ILandroid/view/ViewGroup;)Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Landroid/view/View;",
            ">(I",
            "Landroid/view/ViewGroup;",
            ")TR;"
        }
    .end annotation

    const-string v0, "container"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inflater:Landroid/view/LayoutInflater;

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object p0
.end method

.method public final inject(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 2

    const-string v0, "honeyPot"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHiltComponent()Lcom/honeyspace/common/di/HoneyComponent;

    move-result-object v0

    if-eqz v0, :cond_0

    const-class v1, Lcom/honeyspace/ui/common/di/UiCommonEntryPoint;

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/di/UiCommonEntryPoint;

    invoke-interface {v0, p0}, Lcom/honeyspace/ui/common/di/UiCommonEntryPoint;->inject(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getDaggerComponent()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_2

    instance-of v0, p1, Lcom/honeyspace/ui/common/di/UiCommonInjector;

    if-eqz v0, :cond_1

    check-cast p1, Lcom/honeyspace/ui/common/di/UiCommonInjector;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_2

    invoke-interface {p1, p0}, Lcom/honeyspace/ui/common/di/UiCommonInjector;->inject(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;)V

    :cond_2
    return-void
.end method

.method public final isMinimalBatteryUse()Z
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalSettingsDataSources:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    const/4 v1, 0x0

    const-string v2, "globalSettingsDataSources"

    if-eqz v0, :cond_5

    sget-object v3, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getMINIMAL_BATTERY_USE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v0, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    const/4 v4, 0x1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v4, :cond_4

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalSettingsDataSources:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getEMERGENCY_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    if-ne p0, v4, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    :goto_2
    return v4

    :cond_5
    invoke-static {v2}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 3

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->isVisible(I)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    const-string v1, "insets.getInsets(WindowInsets.Type.ime())"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget v1, v0, Landroid/graphics/Insets;->bottom:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    if-ne v1, v2, :cond_0

    return-object p1

    :cond_0
    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->adjustPopupPosition(I)V

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMoveDistance:I

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMove(Z)V

    iput v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupMoveDistance:I

    :cond_2
    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->handleSoftKeyBoard:Lum/a;

    invoke-interface {p0}, Lum/a;->invoke()Ljava/lang/Object;

    return-object p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const-string p0, "event"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public final populateAndShow(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/quickoption/NotificationManager;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;)V
    .locals 25
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;",
            "Landroid/view/View;",
            "Landroid/view/ViewGroup;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lum/a;",
            "Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/content/pm/ShortcutInfo;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Landroid/service/notification/StatusBarNotification;",
            ">;Z",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            "Lcom/honeyspace/ui/common/quickoption/NotificationManager;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/sdk/BackgroundUtils;",
            ")V"
        }
    .end annotation

    move-object/from16 v15, p0

    move-object/from16 v12, p2

    move-object/from16 v13, p3

    move-object/from16 v11, p4

    move-object/from16 v10, p14

    move-object/from16 v9, p15

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v14, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object/from16 v7, p9

    move-object/from16 v8, p10

    move-object/from16 v19, v0

    move-object v0, v9

    move-object/from16 v9, p11

    move-object/from16 v20, v1

    move-object v1, v10

    move/from16 v10, p12

    move-object/from16 v21, v2

    move-object v2, v11

    move-object/from16 v11, p15

    move-object/from16 v22, v3

    move-object v3, v13

    move-object/from16 v13, p16

    move-object/from16 v23, v4

    const-string v4, "itemInfo"

    move-object/from16 v24, v5

    move-object/from16 v5, p1

    invoke-static {v5, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "itemView"

    invoke-static {v12, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "parent"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "honeyPot"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "close"

    move-object/from16 v2, p5

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "disableCandidateAppCache"

    move-object/from16 v4, p6

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "honeySharedData"

    move-object/from16 v4, p7

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "scope"

    move-object/from16 v4, p8

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "deepShortcutList"

    move-object/from16 v4, p10

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "notification"

    move-object/from16 v4, p11

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "quickOptionUtil"

    move-object/from16 v4, p13

    invoke-static {v4, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "notificationManager"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "globalSettingsDataSource"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "backgroundUtil"

    move-object/from16 v0, p16

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setOriginalItemInfo(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    invoke-virtual {v15, v12}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setOriginalItemView(Landroid/view/View;)V

    invoke-virtual {v15, v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setScreen(Landroid/view/ViewGroup;)V

    new-instance v0, Landroid/animation/LayoutTransition;

    invoke-direct {v0}, Landroid/animation/LayoutTransition;-><init>()V

    invoke-virtual {v15, v0}, Landroid/view/ViewGroup;->setLayoutTransition(Landroid/animation/LayoutTransition;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$dimen;->quick_option_large_width_dp:I

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, v15, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "context"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getWidth()I

    move-result v3

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getHeight()I

    move-result v5

    invoke-virtual {v0, v2, v3, v5}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->updateLayoutInfo(Landroid/content/Context;II)V

    invoke-interface/range {p13 .. p13}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->getTouchPoint()Landroid/graphics/PointF;

    move-result-object v0

    iput-object v0, v15, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->lastTouchPoint:Landroid/graphics/PointF;

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v12, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v0, 0x0

    move-object v2, v15

    move-object v15, v0

    const/16 v16, 0x0

    const v17, 0xc000

    const/16 v18, 0x0

    move-object/from16 v0, v19

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    move-object/from16 v4, v23

    move-object/from16 v5, v24

    invoke-static/range {v0 .. v18}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->composeChildViews$default(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/source/GlobalSettingsDataSource;ILcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lum/a;ZILjava/lang/Object;)V

    const/4 v0, 0x0

    move-object/from16 v1, p0

    invoke-virtual {v1, v0, v0}, Landroid/view/View;->measure(II)V

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->updatePopupHeight(I)V

    move-object/from16 v0, p15

    iput-object v0, v1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->globalSettingsDataSources:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setContainerSize()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setPopupPosition()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->applyBackground()V

    iget-object v0, v1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isLocatedUpAndDown()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->addArrow()V

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->adjustCornerRadius()V

    invoke-direct/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setShadow()V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v2, v1, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionAccessibilityUtil:Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

    invoke-virtual {v1, v0, v1, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->animateOpen(Landroid/view/ViewGroup;Landroid/view/View;Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;)V

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;

    move-object/from16 v2, p4

    invoke-direct {v0, v1, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$populateAndShow$1;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    move-object/from16 v1, p14

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;->onUpdateQuickOptionPopup(Lum/c;)V

    return-void

    :cond_1
    const-string v0, "popupPosition"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final setContainerSize()V
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionRootView:Landroid/view/ViewGroup;

    const-string v1, "quickOptionRootView"

    const/4 v2, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionRootView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContentView:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void

    :cond_0
    const-string p0, "quickOptionContentView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v1}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method

.method public final setOriginalItemInfo(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->originalItemInfo:Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    return-void
.end method

.method public final setOriginalItemView(Landroid/view/View;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->originalItemView:Landroid/view/View;

    return-void
.end method

.method public final setPopupPosition()V
    .locals 8

    new-instance v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v0, "context"

    invoke-static {v1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getScreen()Landroid/view/ViewGroup;

    move-result-object v2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getOriginalItemView()Landroid/view/View;

    move-result-object v4

    iget-object v6, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->lastTouchPoint:Landroid/graphics/PointF;

    move-object v0, v7

    move-object v5, p0

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/view/View;Landroid/view/View;Landroid/graphics/PointF;)V

    iput-object v7, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    return-void
.end method

.method public final setQuickOptionColorUtils(Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionColorUtils:Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    return-void
.end method

.method public final setQuickOptionWindowBackground()V
    .locals 3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Landroid/view/SemBlurInfo$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/view/SemBlurInfo$Builder;-><init>(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$integer;->panel_window_blur_radius:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/SemBlurInfo$Builder;->setRadius(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionColorUtils()Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionColorUtils;->getBackgroundColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/SemBlurInfo$Builder;->setBackgroundColor(I)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Lcom/honeyspace/ui/common/R$dimen;->quick_option_round_corner_radius:I

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/SemBlurInfo$Builder;->setBackgroundCornerRadius(F)Landroid/view/SemBlurInfo$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/SemBlurInfo$Builder;->build()Landroid/view/SemBlurInfo;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz p0, :cond_0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->semSetBlurInfo(Landroid/view/SemBlurInfo;)V

    goto :goto_0

    :cond_0
    const-string p0, "quickOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final setQuickOptionWindowBackgroundCapturedBlur(Landroid/graphics/Point;)V
    .locals 6

    const-string v0, "position"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CAPTURED_BLUR()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getQuickOptionBg()Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;

    move-result-object v0

    new-instance v1, Landroid/graphics/Rect;

    iget v2, p1, Landroid/graphics/Point;->x:I

    iget v3, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    add-int/2addr v4, v2

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    move-result v5

    sub-int/2addr v4, v5

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    iget v5, v5, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/2addr p1, v5

    iget-object v5, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getPopupGapBetweenIcon()I

    move-result v5

    sub-int/2addr p1, v5

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->popupPosition:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopupPosition;->isAboveAnchor()Z

    move-result p0

    invoke-virtual {v0, v1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionBackground;->applyBackground(Landroid/graphics/Rect;Z)V

    goto :goto_0

    :cond_0
    const-string p0, "popupPosition"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method public final setSaLogging(Lcom/honeyspace/common/log/SALogging;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->saLogging:Lcom/honeyspace/common/log/SALogging;

    return-void
.end method

.method public final setScreen(Landroid/view/ViewGroup;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->screen:Landroid/view/ViewGroup;

    return-void
.end method

.method public final setShadowForTaskBar(I)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->getPaddingInDp()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v1, p1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getArrowInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$ArrowInfo;->getHeight()I

    move-result v1

    add-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x6

    iput v1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setElevation()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->bringToFrontOfFolder()V

    return-void
.end method

.method public final showNextNotification(Landroid/service/notification/StatusBarNotification;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 7

    const-string v0, "sbn"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->notificationList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x0

    const/4 v4, -0x1

    if-ge v2, v0, :cond_2

    invoke-virtual {p1}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->notificationList:Ljava/util/List;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/service/notification/StatusBarNotification;

    if-eqz v6, :cond_0

    invoke-virtual {v6}, Landroid/service/notification/StatusBarNotification;->getKey()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_0
    move-object v6, v3

    :goto_1
    invoke-static {v5, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    add-int/lit8 v5, v2, 0x1

    iget-object v6, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->notificationList:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    move v5, v4

    :goto_2
    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    const-string v0, "quickOptionContainer"

    if-eqz p1, :cond_9

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x2

    invoke-static {p1, v2}, Lk9/a;->A(Landroid/view/ViewGroup;I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    if-eq v5, v4, :cond_7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    sget v2, Lcom/honeyspace/ui/common/R$layout;->quickoption_notification:I

    invoke-static {p1, v2, v3, v1}, Landroidx/databinding/DataBindingUtil;->inflate(Landroid/view/LayoutInflater;ILandroid/view/ViewGroup;Z)Landroidx/databinding/ViewDataBinding;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/databinding/QuickoptionNotificationBinding;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->notificationList:Ljava/util/List;

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/service/notification/StatusBarNotification;

    invoke-virtual {p1, v1}, Lcom/honeyspace/ui/common/databinding/QuickoptionNotificationBinding;->setNotification(Landroid/service/notification/StatusBarNotification;)V

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    instance-of v2, v1, Lcom/honeyspace/ui/common/quickoption/NotificationView;

    if-eqz v2, :cond_3

    check-cast v1, Lcom/honeyspace/ui/common/quickoption/NotificationView;

    goto :goto_3

    :cond_3
    move-object v1, v3

    :goto_3
    if-eqz v1, :cond_4

    invoke-virtual {v1, p2}, Lcom/honeyspace/ui/common/quickoption/NotificationView;->inject(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    :cond_4
    iget-object p2, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz p2, :cond_6

    invoke-virtual {p1}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object p1

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->quickOptionContainer:Landroid/view/ViewGroup;

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-virtual {p2, p1, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    goto :goto_4

    :cond_5
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_6
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_7
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->onRemovedNotificationMainView()V

    :goto_4
    return-void

    :cond_8
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3

    :cond_9
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v3
.end method

.method public final startPopupFolderTitleChangeFlow()V
    .locals 9

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->titleView:Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionTitle;->getFolderTitleText()Lcom/honeyspace/ui/common/quickoption/QuickOptionTitleEditText;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v2, 0x1

    :cond_0
    if-eqz v2, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    new-instance v6, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;

    invoke-direct {v6, p0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup$startPopupFolderTitleChangeFlow$1;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lkotlin/coroutines/Continuation;)V

    const/4 v7, 0x3

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_2
    const-string p0, "titleView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final updateLayoutInfo(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->updateLayoutInfo(Landroid/content/Context;II)V

    return-void
.end method

.method public final updatePopupHeight(I)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->layoutInfo:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->setHeight(I)V

    return-void
.end method
