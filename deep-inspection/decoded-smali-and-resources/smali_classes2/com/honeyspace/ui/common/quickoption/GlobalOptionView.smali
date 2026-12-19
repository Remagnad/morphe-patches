.class public final Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final ALPHA_GLOBAL_ICON_DIMMED:F

.field private final close:Lum/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lum/a;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

.field private folderOption:Lcom/honeyspace/ui/common/quickoption/GlobalOption;

.field private globalOptionContainer:Landroid/view/ViewGroup;

.field private globalOptions:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Lcom/honeyspace/ui/common/quickoption/GlobalOption;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final popup:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;Lcom/honeyspace/ui/common/entity/HoneyPot;Lum/a;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;",
            "Lcom/honeyspace/ui/common/entity/HoneyPot;",
            "Lum/a;",
            "Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lkotlinx/coroutines/CoroutineScope;",
            ")V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "popup"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyPot"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "close"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "disableCandidateAppCache"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySharedData"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->popup:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    iput-object p3, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->close:Lum/a;

    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    iput-object p6, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object p7, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->scope:Lkotlinx/coroutines/CoroutineScope;

    const p1, 0x3ee66666    # 0.45f

    iput p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->ALPHA_GLOBAL_ICON_DIMMED:F

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->getSupportedGlobalOptions()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$1;-><init>(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)V

    new-instance p3, Lu4/o0;

    const/16 p4, 0x1d

    invoke-direct {p3, p4, p2}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object p1

    new-instance p2, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView$2;-><init>(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)V

    new-instance p3, Lcom/honeyspace/ui/common/quickoption/c;

    const/4 p4, 0x0

    invoke-direct {p3, p4, p2}, Lcom/honeyspace/ui/common/quickoption/c;-><init>(ILum/c;)V

    invoke-interface {p1, p3}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object p1

    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object p1

    const-string p2, "getSupportedGlobalOption\u2026lect(Collectors.toList())"

    invoke-static {p1, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/util/List;

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptions:Ljava/util/List;

    return-void
.end method

.method private static final _init_$lambda$0(Lum/c;Ljava/lang/Object;)Z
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

.method private static final _init_$lambda$1(Lum/c;Ljava/lang/Object;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    return-object p0
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->_init_$lambda$0(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$getClose$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lum/a;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->close:Lum/a;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDisableCandidateAppCache$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    return-object p0
.end method

.method public static final synthetic access$getHoneyPot$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/entity/HoneyPot;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    return-object p0
.end method

.method public static final synthetic access$getHoneySharedData$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static final synthetic access$getPopup$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->popup:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    return-object p0
.end method

.method public static final synthetic access$getScope$p(Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method private final addAppInfoButton(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 9

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->initSideButton(Landroid/view/ViewGroup;)Landroid/widget/ImageView;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;->getGLOBAL_OPTION_APP_INFO()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    const/4 v4, 0x0

    iget-object v6, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v7, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v8, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->scope:Lkotlinx/coroutines/CoroutineScope;

    move-object v5, p2

    invoke-interface/range {v2 .. v8}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;->getOption(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p2

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->close:Lum/a;

    invoke-virtual {p2, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setClose(Lum/a;)V

    const/4 p0, 0x0

    invoke-virtual {p2, v0, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setIconAndLabel(Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getLabelResId()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getLabelResId()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private final addEditFolderNameButton(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 9

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->initSideButton(Landroid/view/ViewGroup;)Landroid/widget/ImageView;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->Companion:Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;->getEDIT_FOLDER_NAME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    const/4 v4, 0x0

    iget-object v6, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeyPot:Lcom/honeyspace/ui/common/entity/HoneyPot;

    iget-object v7, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    iget-object v8, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->scope:Lkotlinx/coroutines/CoroutineScope;

    move-object v5, p2

    invoke-interface/range {v2 .. v8}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;->getOption(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->folderOption:Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->getFolderOption()Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p2

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setIconAndLabel(Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->getFolderOption()Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getLabelResId()I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->getFolderOption()Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getLabelResId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->getFolderOption()Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public static synthetic b(Ljava/lang/Object;Lum/c;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->_init_$lambda$1(Lum/c;Ljava/lang/Object;)Lcom/honeyspace/ui/common/quickoption/GlobalOption;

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

    const/16 p0, 0x10

    new-array p0, p0, [Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/SelectItems;->Companion:Lcom/honeyspace/ui/common/quickoption/SelectItems$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/SelectItems$Companion;->getSELECT_ITEMS()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/LocatedApp;->Companion:Lcom/honeyspace/ui/common/quickoption/LocatedApp$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/LocatedApp$Companion;->getLOCATED_APP()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/GameLauncherLocatedApp;->Companion:Lcom/honeyspace/ui/common/quickoption/GameLauncherLocatedApp$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/GameLauncherLocatedApp$Companion;->getGAME_LAUNCHER_LOCATED_APP()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/CreateStackedWidget;->Companion:Lcom/honeyspace/ui/common/quickoption/CreateStackedWidget$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/CreateStackedWidget$Companion;->getCREATE_STACKED_WIDGET()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/EditStackedWidget;->Companion:Lcom/honeyspace/ui/common/quickoption/EditStackedWidget$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/EditStackedWidget$Companion;->getEDIT_STACKED_WIDGET()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x4

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->Companion:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;->getREMOVE_FROM_HOME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/AddToHome;->Companion:Lcom/honeyspace/ui/common/quickoption/AddToHome$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/AddToHome$Companion;->getADD_TO_HOME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/Uninstall;->Companion:Lcom/honeyspace/ui/common/quickoption/Uninstall$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/Uninstall$Companion;->getUNINSTALL()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/4 v1, 0x7

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/Disable;->Companion:Lcom/honeyspace/ui/common/quickoption/Disable$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/Disable$Companion;->getDISABLE()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0x8

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/FolderLock;->Companion:Lcom/honeyspace/ui/common/quickoption/FolderLock$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/FolderLock$Companion;->getFOLDER_LOCK()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0x9

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/FolderUnlock;->Companion:Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/FolderUnlock$Companion;->getFOLDER_UNLOCK()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0xa

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/DeleteFolder;->Companion:Lcom/honeyspace/ui/common/quickoption/DeleteFolder$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/DeleteFolder$Companion;->getDELETE_FOLDER()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0xb

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromApp;->Companion:Lcom/honeyspace/ui/common/quickoption/RemoveFromApp$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromApp$Companion;->getREMOVE_FROM_APP()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0xc

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/WidgetSetting;->Companion:Lcom/honeyspace/ui/common/quickoption/WidgetSetting$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/WidgetSetting$Companion;->getWIDGET_SETTING()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0xd

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->Companion:Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion;->getSTACKED_WIDGET_SETTING()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0xe

    aput-object v0, p0, v1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/Widget;->Companion:Lcom/honeyspace/ui/common/quickoption/Widget$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/Widget$Companion;->getWIDGET()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v0

    const/16 v1, 0xf

    aput-object v0, p0, v1

    invoke-static {p0}, Ljava/util/stream/Stream;->of([Ljava/lang/Object;)Ljava/util/stream/Stream;

    move-result-object p0

    const-string v0, "of(\n            SELECT_I\u2026         WIDGET\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method private final initSideButton(Landroid/view/ViewGroup;)Landroid/widget/ImageView;
    .locals 2

    sget v0, Lcom/honeyspace/ui/common/R$id;->quickoption_side_button:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-string v0, "titleView.findViewById(R\u2026.quickoption_side_button)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/ImageView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    const-string v1, "sideButton.layoutParams"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getAppInfoContainerWidth()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getTitleInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$TitleInfo;->getAppInfoContainerHeight()I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-object p1
.end method

.method private final initializeGlobalOption(Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/quickoption/GlobalOption;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->popup:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    sget v1, Lcom/honeyspace/ui/common/R$layout;->global_option_item:I

    invoke-virtual {v0, v1, p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inflateAndAdd(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    sget v1, Lcom/honeyspace/ui/common/R$id;->global_option_icon:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "view.findViewById(R.id.global_option_icon)"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/ImageView;

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->updateIconLayout(Landroid/widget/ImageView;)V

    sget v2, Lcom/honeyspace/ui/common/R$id;->global_option_label:I

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "view.findViewById(R.id.global_option_label)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getLabelResId()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v4, Lcom/honeyspace/ui/common/R$string;->accessibility_button:I

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    sget-object p1, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getGlobalOptionInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;->getTextSize()F

    move-result p1

    const/4 v0, 0x0

    invoke-virtual {v2, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p2, v1, v2}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setIconAndLabel(Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-virtual {p2, p3}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->isDisableOption(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->ALPHA_GLOBAL_ICON_DIMMED:F

    invoke-virtual {v1, p1}, Landroid/view/View;->setAlpha(F)V

    iget p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->ALPHA_GLOBAL_ICON_DIMMED:F

    invoke-virtual {v2, p0}, Landroid/view/View;->setAlpha(F)V

    :cond_0
    return-void
.end method

.method private final isAppInfoSupported(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z
    .locals 8

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;->getGLOBAL_OPTION_APP_INFO()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory$DefaultImpls;->isSupported$default(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/di/HoneySpaceInfo;ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final isFolderEditSupported(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z
    .locals 8

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/EditFolderName;->Companion:Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/quickoption/EditFolderName$Companion;->getEDIT_FOLDER_NAME()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->disableCandidateAppCache:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v3, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory$DefaultImpls;->isSupported$default(Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lcom/honeyspace/common/di/HoneySpaceInfo;ILjava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private final updateGlobalOptionLayoutSize()V
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptionContainer:Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getGlobalOptionInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;->getHeight()I

    move-result p0

    iput p0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_0

    :cond_0
    const-string p0, "globalOptionContainer"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private final updateIconLayout(Landroid/widget/ImageView;)V
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    const-string v0, "globalOptionIcon.layoutParams"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->context:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion;->getInstance(Landroid/content/Context;)Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo;->getGlobalOptionInfo$uicommon_release()Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionLayoutInfo$Companion$GlobalOptionInfo;->getIconSize()I

    move-result p0

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_0
    return-void
.end method


# virtual methods
.method public final addSideButton(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 1

    const-string v0, "titleView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemInfo"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->isAppInfoSupported(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->addAppInfoButton(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->isFolderEditSupported(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->addEditFolderNameButton(Landroid/view/ViewGroup;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final getFolderOption()Lcom/honeyspace/ui/common/quickoption/GlobalOption;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->folderOption:Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "folderOption"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getGlobalOptionCount()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptions:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    return p0
.end method

.method public final setupGlobalOptionContainer(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V
    .locals 5

    const-string v0, "originalItemInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->popup:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    sget v1, Lcom/honeyspace/ui/common/R$id;->quickoption_container:I

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "popup.findViewById(R.id.quickoption_container)"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptions:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->popup:Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;

    sget v2, Lcom/honeyspace/ui/common/R$layout;->global_option_container:I

    invoke-virtual {v1, v2, v0}, Lcom/honeyspace/ui/common/quickoption/QuickOptionPopup;->inflateAndAdd(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptionContainer:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptions:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "globalOptionContainer"

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/quickoption/GlobalOption;

    iget-object v4, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptionContainer:Landroid/view/ViewGroup;

    if-eqz v4, :cond_0

    invoke-direct {p0, v4, v1, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->initializeGlobalOption(Landroid/view/ViewGroup;Lcom/honeyspace/ui/common/quickoption/GlobalOption;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)V

    goto :goto_0

    :cond_0
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_1
    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptionContainer:Landroid/view/ViewGroup;

    if-eqz p1, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->globalOptionContainer:Landroid/view/ViewGroup;

    if-eqz p1, :cond_2

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    goto :goto_1

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionView;->updateGlobalOptionLayoutSize()V

    goto :goto_2

    :cond_4
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_5
    :goto_2
    return-void
.end method
