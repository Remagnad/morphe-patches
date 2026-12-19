.class public final Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;
.super Lcom/honeyspace/common/ui/window/AlignedPanelWindow;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;
    }
.end annotation


# instance fields
.field private final align:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

.field private final backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

.field private final disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field public info:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

.field private final inputMethodManager$delegate:Lmm/d;

.field private layoutBounds:I

.field private mainView:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

.field private final notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

.field private quickOptionAccessibilityUtil:Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final screenView:Landroid/view/ViewGroup;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/quickoption/NotificationManager;)V
    .locals 17

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    move-object/from16 v11, p4

    move-object/from16 v12, p5

    move-object/from16 v13, p6

    move-object/from16 v14, p7

    move-object/from16 v15, p8

    move-object/from16 v6, p9

    const-string v0, "context"

    invoke-static {v8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {v9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "disableCandidateAppCache"

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "align"

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {v13, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "backgroundUtils"

    invoke-static {v14, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenView"

    invoke-static {v15, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "notificationManager"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/16 v5, 0xa

    const/16 v16, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p4

    move-object v8, v6

    move-object/from16 v6, v16

    .line 3
    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;ZILkotlin/jvm/internal/f;)V

    .line 4
    iput-object v9, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    .line 5
    iput-object v10, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    .line 6
    iput-object v11, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->align:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    .line 7
    iput-object v12, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 8
    iput-object v13, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    .line 9
    iput-object v14, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    .line 10
    iput-object v15, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->screenView:Landroid/view/ViewGroup;

    .line 11
    iput-object v8, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    .line 12
    new-instance v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$inputMethodManager$2;

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$inputMethodManager$2;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->inputMethodManager$delegate:Lmm/d;

    .line 13
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->quick_option_large_width_dp:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, v7, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->layoutBounds:I

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/quickoption/NotificationManager;ILkotlin/jvm/internal/f;)V
    .locals 11

    and-int/lit8 v0, p10, 0x8

    if-eqz v0, :cond_0

    .line 1
    sget-object v0, Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;->CENTER_TOP:Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, p4

    :goto_0
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    .line 2
    invoke-direct/range {v1 .. v10}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/ui/window/AlignedPanelWindow$Align;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/quickoption/NotificationManager;)V

    return-void
.end method

.method public static final synthetic access$updatePanelOnSoftKeyBoard(Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;)V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->updatePanelOnSoftKeyBoard()V

    return-void
.end method

.method private final getInputMethodManager()Landroid/view/inputmethod/InputMethodManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->inputMethodManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    return-object p0
.end method

.method private final getPopupPosition(Landroid/view/View;)Landroid/graphics/Point;
    .locals 6

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const/4 v1, 0x2

    new-array v2, v1, [I

    new-instance v3, Landroid/graphics/Point;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v2, v2, v4

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getAnchorView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    div-int/2addr v4, v1

    add-int/2addr v4, v2

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    div-int/2addr v2, v1

    sub-int/2addr v4, v2

    iput v4, v3, Landroid/graphics/Point;->x:I

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getXMargin()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    sub-int/2addr v1, v2

    iget v2, v3, Landroid/graphics/Point;->x:I

    if-le v2, v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result p1

    if-ge v2, p1, :cond_1

    move v2, p1

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getDisplayHeight()I

    move-result p0

    iget p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    sub-int/2addr p0, p1

    new-instance p1, Landroid/graphics/Point;

    invoke-direct {p1, v2, p0}, Landroid/graphics/Point;-><init>(II)V

    return-object p1

    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Required value was null."

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private final updatePanelOnSoftKeyBoard()V
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->updatePosition()V

    return-void
.end method


# virtual methods
.method public final completeFolderTitleEdit()V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->mainView:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->startPopupFolderTitleChangeFlow()V

    return-void

    :cond_0
    const-string p0, "mainView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getAnchorView()Landroid/view/View;
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getItemView()Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method public final getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->info:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "info"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getLayoutParams()Landroid/view/WindowManager$LayoutParams;
    .locals 2

    invoke-super {p0}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->getLayoutParams()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    const/high16 v1, 0x40000

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/4 v1, -0x2

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInputMethodManager()Landroid/view/inputmethod/InputMethodManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/inputmethod/InputMethodManager;->semIsInputMethodShown()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsTypes(I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/view/WindowManager$LayoutParams;->setFitInsetsIgnoringVisibility(Z)V

    :cond_0
    return-object v0
.end method

.method public onCreate(Landroid/view/ViewGroup;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "root"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super/range {p0 .. p1}, Lcom/honeyspace/common/ui/window/AlignedPanelWindow;->onCreate(Landroid/view/ViewGroup;)V

    new-instance v2, Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/common/ui/window/PanelWindow;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->quickOptionAccessibilityUtil:Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

    invoke-static/range {p0 .. p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$layout;->popup_container:I

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v1, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.ui.common.quickoption.QuickOptionPopup"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v2

    check-cast v3, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    move-object v5, v3

    iput-object v3, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->mainView:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inject(Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setOriginalItemInfo(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getItemView()Landroid/view/View;

    move-result-object v6

    invoke-virtual {v3, v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setOriginalItemView(Landroid/view/View;)V

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    const-string v7, "context"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-virtual {v3, v6, v7, v8}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->updateLayoutInfo(Landroid/content/Context;II)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v7

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v7

    new-instance v9, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$onCreate$1$1$1;

    move-object v8, v9

    invoke-direct {v9, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$onCreate$1$1$1;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;)V

    iget-object v9, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iget-object v10, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v11, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->scope:Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v12

    invoke-virtual {v12}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getLabel()Ljava/lang/String;

    move-result-object v12

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v13

    invoke-virtual {v13}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getDeepShortcutList()Ljava/util/List;

    move-result-object v13

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getInfo()Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    move-result-object v14

    invoke-virtual {v14}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;->getNotification()Ljava/util/List;

    move-result-object v14

    const/4 v15, 0x0

    iget-object v4, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-object/from16 v16, v4

    iget v4, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->layoutBounds:I

    move/from16 v17, v4

    iget-object v4, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->backgroundUtils:Lcom/honeyspace/sdk/BackgroundUtils;

    move-object/from16 v18, v4

    iget-object v4, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->screenView:Landroid/view/ViewGroup;

    move-object/from16 v19, v4

    new-instance v4, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$onCreate$1$1$2;

    move-object/from16 v20, v4

    invoke-direct {v4, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$onCreate$1$1$2;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;)V

    const/16 v21, 0x1

    invoke-virtual/range {v5 .. v21}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->composeChildViews(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Ljava/util/List;Ljava/util/List;ZLcom/honeyspace/sdk/source/GlobalSettingsDataSource;ILcom/honeyspace/sdk/BackgroundUtils;Landroid/view/ViewGroup;Lum/a;Z)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->adjustCornerRadius()V

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4}, Landroid/view/View;->measure(II)V

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->updatePopupHeight(I)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setContainerSize()V

    iget v4, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->layoutBounds:I

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setShadowForTaskBar(I)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setPopupPosition()V

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->addArrowForPanel(Landroid/view/View;)V

    iget-object v4, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->quickOptionAccessibilityUtil:Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;

    const/4 v5, 0x0

    if-eqz v4, :cond_4

    invoke-virtual {v3, v1, v2, v4}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->animateOpen(Landroid/view/ViewGroup;Landroid/view/View;Lcom/honeyspace/ui/common/quickoption/QuickOptionAccessibilityUtil;)V

    iget-object v4, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->notificationManager:Lcom/honeyspace/ui/common/quickoption/NotificationManager;

    new-instance v6, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$onCreate$1$1$3;

    invoke-direct {v6, v3, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$onCreate$1$1$3;-><init>(Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;)V

    invoke-virtual {v4, v6}, Lcom/honeyspace/ui/common/quickoption/NotificationManager;->onUpdateQuickOptionPopup(Lum/c;)V

    sget-object v4, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_REALTIME_BLUR()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setQuickOptionWindowBackground()V

    goto :goto_0

    :cond_0
    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CAPTURED_BLUR()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-direct {v0, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->getPopupPosition(Landroid/view/View;)Landroid/graphics/Point;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->setQuickOptionWindowBackgroundCapturedBlur(Landroid/graphics/Point;)V

    :cond_1
    :goto_0
    iget-object v2, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->mainView:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    const-string v3, "mainView"

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    iget-object v0, v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->mainView:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    if-eqz v0, :cond_2

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5

    :cond_4
    const-string v0, "quickOptionAccessibilityUtil"

    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v5
.end method

.method public final setInfo(Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow;->info:Lcom/honeyspace/ui/common/quickoption/QuickOptionPanelWindow$QuickOptionInfo;

    return-void
.end method
