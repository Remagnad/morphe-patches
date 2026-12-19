.class public final Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;
.super Lcom/honeyspace/ui/common/quickoption/GlobalOption;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;

.field private static final REMOVE_FROM_HOME:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

.field private static final SA_LOGGING_DETAIL_VALUE:Ljava/lang/String; = "2"


# instance fields
.field private final accessibilityUtils$delegate:Lmm/d;

.field private final generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation
.end field

.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

.field private final honeySpaceComponentEntryPoint:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

.field private final preferenceDataSource$delegate:Lmm/d;

.field private final resizableFrameHolder$delegate:Lmm/d;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->Companion:Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion$REMOVE_FROM_HOME$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$Companion$REMOVE_FROM_HOME$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->REMOVE_FROM_HOME:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 6

    .line 2
    sget v1, Lcom/honeyspace/ui/common/R$drawable;->quick_option_ic_remove:I

    .line 3
    invoke-interface {p2}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isStackedWidgetItem()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/honeyspace/ui/common/R$string;->quick_option_remove_all:I

    goto :goto_0

    .line 4
    :cond_0
    sget v0, Lcom/honeyspace/ui/common/R$string;->quick_option_remove_shortcut:I

    :goto_0
    move v2, v0

    move-object v0, p0

    move-object v3, p2

    move-object v4, p1

    move-object v5, p3

    .line 5
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;-><init>(IILcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    .line 6
    iput-object p4, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    .line 7
    iput-object p5, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->scope:Lkotlinx/coroutines/CoroutineScope;

    .line 8
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$accessibilityUtils$2;

    invoke-direct {p2, p1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$accessibilityUtils$2;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->accessibilityUtils$delegate:Lmm/d;

    .line 9
    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 10
    invoke-static {p2, p3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 11
    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    .line 12
    invoke-virtual {p1}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p3}, Landroid/view/Display;->getDisplayId()I

    move-result p3

    goto :goto_1

    :cond_1
    const/4 p3, 0x0

    .line 13
    :goto_1
    invoke-interface {p2, p3}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p2

    const-class p3, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 14
    invoke-static {p2, p3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    const-string p3, "get(\n        generatedCo\u2026ryPoint::class.java\n    )"

    invoke-static {p2, p3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->honeySpaceComponentEntryPoint:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    .line 15
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$preferenceDataSource$2;

    invoke-direct {p2, p0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$preferenceDataSource$2;-><init>(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->preferenceDataSource$delegate:Lmm/d;

    .line 16
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$resizableFrameHolder$2;

    invoke-direct {p2, p0, p1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$resizableFrameHolder$2;-><init>(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->resizableFrameHolder$delegate:Lmm/d;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/HoneySharedData;Lkotlinx/coroutines/CoroutineScope;)V

    return-void
.end method

.method public static synthetic a(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->onClick$lambda$0(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;Landroid/view/View;)V

    return-void
.end method

.method public static final synthetic access$getAccessibilityUtils(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getGeneratedComponentManager$p(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-object p0
.end method

.method public static final synthetic access$getHoneySharedData$p(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)Lcom/honeyspace/sdk/HoneySharedData;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-object p0
.end method

.method public static final synthetic access$getHoneySpaceComponentEntryPoint$p(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->honeySpaceComponentEntryPoint:Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    return-object p0
.end method

.method public static final synthetic access$getPreferenceDataSource(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;)Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getREMOVE_FROM_HOME$cp()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->REMOVE_FROM_HOME:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-object v0
.end method

.method private final getAccessibilityUtils()Lcom/honeyspace/common/utils/AccessibilityUtils;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->accessibilityUtils$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/utils/AccessibilityUtils;

    return-object p0
.end method

.method private final getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->preferenceDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/PreferenceDataSource;

    return-object p0
.end method

.method private final getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->resizableFrameHolder$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    return-object p0
.end method

.method private static final onClick$lambda$0(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;Landroid/view/View;)V
    .locals 1

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->removeFromHome(Landroid/view/View;)V

    return-void
.end method

.method private final removeFromHome(Landroid/view/View;)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$removeFromHome$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, p1, v4}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$removeFromHome$1;-><init>(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public isDisableOption(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z
    .locals 1

    const-string v0, "itemInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->isEditLockMode()Z

    move-result p0

    return p0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 8

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "2"

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setSaLoggingDetail(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->onClick(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->isDisableOption(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getClose()Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->showEditLockPopup()V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isAppsButton()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getClose()Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    iget-object v2, p0, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$onClick$1;

    invoke-direct {v5, p0, v1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome$onClick$1;-><init>(Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getContext()Landroid/content/Context;

    move-result-object p0

    sget p1, Lcom/honeyspace/ui/common/R$string;->apps_button_removed:I

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->isStackedWidgetItem()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getClose()Lum/a;

    move-result-object v0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->getResizableFrameHolder()Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;

    move-result-object v0

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;->clearResizeFrameIfExists$default(Lcom/honeyspace/ui/common/widget/ResizableFrameHolder;Ljava/lang/String;ILjava/lang/Object;)V

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog;->Companion:Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/honeyspace/ui/common/R$string;->remove_all_stacked_widget:I

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "context.getString(R.stri\u2026emove_all_stacked_widget)"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Lf/e;

    const/16 v4, 0x18

    invoke-direct {v3, v4, p0, p1}, Lf/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/honeyspace/ui/common/quickoption/DeleteStackedWidgetDialog$Companion;->createAndShow(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)Landroid/app/FragmentTransaction;

    goto :goto_0

    :cond_2
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/quickoption/RemoveFromHome;->removeFromHome(Landroid/view/View;)V

    :goto_0
    return-void
.end method
