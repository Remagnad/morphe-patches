.class public final Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;
.super Landroid/view/View$AccessibilityDelegate;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final accessibilityUtils$delegate:Lmm/d;

.field private final actions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;",
            ">;"
        }
    .end annotation
.end field

.field private final commonDataSource$delegate:Lmm/d;

.field private final context:Landroid/content/Context;

.field private final disableCandidateAppCache$delegate:Lmm/d;

.field private final honeySharedData$delegate:Lmm/d;

.field public scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final target:Lcom/honeyspace/ui/common/iconview/IconView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/iconview/IconView;)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "target"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Landroid/view/View$AccessibilityDelegate;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->target:Lcom/honeyspace/ui/common/iconview/IconView;

    const-string p2, "HoneyAccessibilityDelegate"

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->tag:Ljava/lang/String;

    new-instance p2, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$accessibilityUtils$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$accessibilityUtils$2;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->accessibilityUtils$delegate:Lmm/d;

    const/4 p2, 0x7

    new-array p2, p2, [Lmm/f;

    sget-object v0, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE()I

    move-result v3

    sget v4, Lcom/honeyspace/ui/common/R$string;->action_move:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    new-instance v3, Lmm/f;

    invoke-direct {v3, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x0

    aput-object v3, p2, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getREMOVE_FROM_HOME()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getREMOVE_FROM_HOME()I

    move-result v3

    sget v4, Lcom/honeyspace/ui/common/R$string;->action_remove_from_home:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    new-instance v3, Lmm/f;

    invoke-direct {v3, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x1

    aput-object v3, p2, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getADD_TO_HOME_SCREEN()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getADD_TO_HOME_SCREEN()I

    move-result v3

    sget v4, Lcom/honeyspace/ui/common/R$string;->action_add_to_workspace:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    new-instance v3, Lmm/f;

    invoke-direct {v3, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x2

    aput-object v3, p2, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getDISABLE()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getDISABLE()I

    move-result v3

    sget v4, Lcom/honeyspace/ui/common/R$string;->action_disable:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    new-instance v3, Lmm/f;

    invoke-direct {v3, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    aput-object v3, p2, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getUNINSTALL()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getUNINSTALL()I

    move-result v3

    sget v4, Lcom/honeyspace/ui/common/R$string;->action_uninstall:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    new-instance v3, Lmm/f;

    invoke-direct {v3, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x4

    aput-object v3, p2, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_HOME()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_HOME()I

    move-result v3

    sget v4, Lcom/honeyspace/ui/common/R$string;->action_move_to_workspace:I

    invoke-virtual {p1, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    new-instance v3, Lmm/f;

    invoke-direct {v3, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x5

    aput-object v3, p2, v1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_APPLIST()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_APPLIST()I

    move-result v0

    sget v3, Lcom/honeyspace/ui/common/R$string;->action_move_to_apps:I

    invoke-virtual {p1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v0, p1}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    new-instance p1, Lmm/f;

    invoke-direct {p1, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x6

    aput-object p1, p2, v0

    invoke-static {p2}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->actions:Ljava/util/Map;

    new-instance p1, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$disableCandidateAppCache$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$disableCandidateAppCache$2;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->disableCandidateAppCache$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$honeySharedData$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$honeySharedData$2;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->honeySharedData$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$commonDataSource$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$commonDataSource$2;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->commonDataSource$delegate:Lmm/d;

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)V
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->addCustomActions$lambda$2(Lum/c;Ljava/lang/Object;)V

    return-void
.end method

.method public static final synthetic access$getAccessibilityUtils(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getActions$p(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->actions:Ljava/util/Map;

    return-object p0
.end method

.method public static final synthetic access$getHoneySharedData(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getPreferenceDataSource(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method

.method private final addCustomActions(Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 4

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getUniversalSwitchInfo()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/iconview/IconView;->getUniversalSwitchInfo()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.common.universalswitch.UniversalSwitchInfo"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppListItem()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    const-string v1, "pref_lock_screen_layout"

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppListItem()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isItemInFolder()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAppScreenViewTypeSupplier()Lum/a;

    move-result-object v0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;->ALPHABETIC_GRID:Lcom/honeyspace/sdk/source/PreferenceDataSource$SortType;

    invoke-virtual {v1}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->actions:Ljava/util/Map;

    sget-object v1, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isItemInFolder()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppListItem()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->actions:Ljava/util/Map;

    sget-object v1, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_APPLIST()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    goto :goto_0

    :cond_4
    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->actions:Ljava/util/Map;

    sget-object v1, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_HOME()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    :cond_5
    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getSupportedGlobalOptions()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$1;

    invoke-direct {v1, p0, p1}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$1;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;)V

    new-instance v2, Lu4/o0;

    const/16 v3, 0x1a

    invoke-direct {v2, v3, v1}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v0, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;

    invoke-direct {v1, p1, p2, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$addCustomActions$2;-><init>(Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;Landroid/view/accessibility/AccessibilityNodeInfo;Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;)V

    new-instance p0, Lu4/p0;

    const/4 p1, 0x4

    invoke-direct {p0, p1, v1}, Lu4/p0;-><init>(ILum/c;)V

    invoke-interface {v0, p0}, Ljava/util/stream/Stream;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private static final addCustomActions$lambda$1(Lum/c;Ljava/lang/Object;)Z
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method private static final addCustomActions$lambda$2(Lum/c;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static synthetic b(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->addCustomActions$lambda$1(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->accessibilityUtils$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method private final getHoneySharedData()Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->honeySharedData$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method private final getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method

.method private final getSupportedGlobalOptions()Ljava/util/stream/Stream;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/stream/Stream<",
            "Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;",
            ">;"
        }
    .end annotation

    const/4 p0, 0x4

    new-array p0, p0, [Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->Companion:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;->getREMOVE_FROM_HOME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/AddToHome;->Companion:Lcom/honeyspace/ui/common/quickoption/AddToHome$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/AddToHome$Companion;->getADD_TO_HOME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/Disable;->Companion:Lcom/honeyspace/ui/common/quickoption/Disable$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/Disable$Companion;->getDISABLE()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/Uninstall;->Companion:Lcom/honeyspace/ui/common/quickoption/Uninstall$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/Uninstall$Companion;->getUNINSTALL()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, p0, v1

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    return-object p0
.end method

.method private final uninstall(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroid/os/UserHandle;Landroid/content/ComponentName;)V
    .locals 8

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    const-string v1, "pref_lock_screen_layout"

    invoke-interface {v0, v1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppListItem()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v1, Lcom/honeyspace/ui/common/util/EditLockPopup;->INSTANCE:Lcom/honeyspace/ui/common/util/EditLockPopup;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string p0, "honeyPot.getView().context"

    invoke-static {v2, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getView()Landroid/view/View;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v3

    const-string p0, "honeyPot.getView().rootView"

    invoke-static {v3, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v6, 0xc

    const/4 v7, 0x0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/util/EditLockPopup;->createAndShow$default(Lcom/honeyspace/ui/common/util/EditLockPopup;Landroid/content/Context;Landroid/view/View;ZLcom/honeyspace/sdk/source/entity/BaseItem;ILjava/lang/Object;)V

    return-void

    :cond_0
    sget-object p2, Lcom/honeyspace/ui/common/DualAppUtils;->INSTANCE:Lcom/honeyspace/ui/common/DualAppUtils;

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    invoke-virtual {p2, v0}, Lcom/honeyspace/ui/common/DualAppUtils;->supportDualApp(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "componentName.packageName"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3, v0}, Lcom/honeyspace/ui/common/DualAppUtils;->isDualApp(Landroid/os/UserHandle;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p3, v0}, Lcom/honeyspace/ui/common/DualAppUtils;->hasDualApp(Landroid/os/UserHandle;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    invoke-virtual {p4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2, p0, p1, p3}, Lcom/honeyspace/ui/common/DualAppUtils;->uninstallOrDisableDualApp(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    goto :goto_0

    :cond_2
    sget-object p2, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    sget-object p3, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p3, p1, v2, v0, v1}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getUserHandle$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {p2, p0, p4, p1}, Lcom/honeyspace/ui/common/util/PackageUtils;->startUninstallActivity(Landroid/content/Context;Landroid/content/ComponentName;Landroid/os/UserHandle;)Z

    :goto_0
    return-void
.end method


# virtual methods
.method public final getCommonDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->commonDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    return-object p0
.end method

.method public final getDisableCandidateAppCache()Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->disableCandidateAppCache$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    return-object p0
.end method

.method public final getScope()Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->scope:Lkotlinx/coroutines/CoroutineScope;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "scope"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTarget()Lcom/honeyspace/ui/common/iconview/IconView;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->target:Lcom/honeyspace/ui/common/iconview/IconView;

    return-object p0
.end method

.method public onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .locals 1

    const-string v0, "host"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "info"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->setScope(Lkotlinx/coroutines/CoroutineScope;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->target:Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-direct {p0, v0, p2}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->addCustomActions(Lcom/honeyspace/ui/common/iconview/IconView;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    invoke-super {p0, p1, p2}, Landroid/view/View$AccessibilityDelegate;->onInitializeAccessibilityNodeInfo(Landroid/view/View;Landroid/view/accessibility/AccessibilityNodeInfo;)V

    return-void
.end method

.method public performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const-string v3, "host"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Lcom/honeyspace/ui/common/CellLayout;

    const/4 v5, 0x0

    if-eqz v4, :cond_0

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout;

    goto :goto_0

    :cond_0
    move-object v3, v5

    :goto_0
    move-object v4, v1

    check-cast v4, Lcom/honeyspace/ui/common/iconview/IconView;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/iconview/IconView;->getUniversalSwitchInfo()Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;

    move-result-object v6

    if-eqz v6, :cond_8

    if-eqz v3, :cond_8

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getAnchorInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v8

    sget-object v9, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;

    const/4 v10, 0x0

    const/4 v11, 0x2

    invoke-static {v9, v7, v10, v11, v5}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getUserHandle$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/os/UserHandle;

    move-result-object v14

    invoke-static {v9, v7, v10, v11, v5}, Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;->getComponentName$default(Lcom/honeyspace/ui/common/util/PopupAnchorInfoUtils;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;ZILjava/lang/Object;)Landroid/content/ComponentName;

    move-result-object v9

    sget-object v11, Lcom/honeyspace/ui/common/accessibility/CustomAction;->INSTANCE:Lcom/honeyspace/ui/common/accessibility/CustomAction;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE()I

    move-result v12

    const/4 v15, 0x1

    if-ne v2, v12, :cond_2

    invoke-virtual {v3, v4}, Lcom/honeyspace/ui/common/CellLayout;->initAccessibilityMoveOperator(Lcom/honeyspace/ui/common/iconview/IconView;)V

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout;->getAccessibilityMoveOperator()Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/accessibility/AccessibilityMoveOperator;->startMoveItem()V

    :cond_1
    return v15

    :cond_2
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getREMOVE_FROM_HOME()I

    move-result v12

    if-ne v2, v12, :cond_3

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    new-instance v2, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$performAccessibilityAction$1;

    invoke-direct {v2, v7, v0, v1, v5}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$performAccessibilityAction$1;-><init>(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v19, v2

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v15

    :cond_3
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getADD_TO_HOME_SCREEN()I

    move-result v12

    if-ne v2, v12, :cond_4

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    new-instance v1, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$performAccessibilityAction$2;

    invoke-direct {v1, v0, v8, v5}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate$performAccessibilityAction$2;-><init>(Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;Lcom/honeyspace/sdk/source/entity/BaseItem;Lkotlin/coroutines/Continuation;)V

    const/16 v20, 0x3

    const/16 v21, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v16 .. v21}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return v15

    :cond_4
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getDISABLE()I

    move-result v5

    if-ne v2, v5, :cond_5

    sget-object v12, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog;->Companion:Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;

    iget-object v1, v0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    const-string v2, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v13, v1

    check-cast v13, Landroid/app/Activity;

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v7}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.IconItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/entity/IconItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    invoke-virtual {v2}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v16

    iget-object v0, v0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->context:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v17

    const/16 v18, 0x0

    move v5, v15

    move-object v15, v1

    invoke-virtual/range {v12 .. v18}, Lcom/honeyspace/ui/common/util/DisableAppConfirmationDialog$Companion;->createAndShow(Landroid/app/Activity;Landroid/os/UserHandle;Ljava/lang/String;Ljava/lang/String;Landroid/app/FragmentManager;Ljava/lang/Runnable;)V

    return v5

    :cond_5
    move v5, v15

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getUNINSTALL()I

    move-result v8

    if-ne v2, v8, :cond_6

    invoke-virtual {v6}, Lcom/honeyspace/ui/common/universalswitch/UniversalSwitchInfo;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v1

    invoke-direct {v0, v7, v1, v14, v9}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->uninstall(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Landroid/os/UserHandle;Landroid/content/ComponentName;)V

    return v5

    :cond_6
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_HOME()I

    move-result v6

    if-ne v2, v6, :cond_7

    invoke-virtual {v3, v4, v5}, Lcom/honeyspace/ui/common/CellLayout;->moveToOutside(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    return v5

    :cond_7
    invoke-virtual {v11}, Lcom/honeyspace/ui/common/accessibility/CustomAction;->getMOVE_TO_APPLIST()I

    move-result v6

    if-ne v2, v6, :cond_8

    invoke-virtual {v3, v4, v10}, Lcom/honeyspace/ui/common/CellLayout;->moveToOutside(Lcom/honeyspace/ui/common/iconview/IconView;Z)V

    return v5

    :cond_8
    invoke-super/range {p0 .. p3}, Landroid/view/View$AccessibilityDelegate;->performAccessibilityAction(Landroid/view/View;ILandroid/os/Bundle;)Z

    move-result v0

    return v0
.end method

.method public final setScope(Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method
