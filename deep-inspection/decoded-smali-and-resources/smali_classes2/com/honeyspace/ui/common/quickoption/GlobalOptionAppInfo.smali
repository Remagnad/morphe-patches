.class public final Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;
.super Lcom/honeyspace/ui/common/quickoption/GlobalOption;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;

.field private static final GLOBAL_OPTION_APP_INFO:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

.field private static final SA_LOGGING_DETAIL_VALUE:Ljava/lang/String; = "5"


# instance fields
.field private final honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->Companion:Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion$GLOBAL_OPTION_APP_INFO$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo$Companion$GLOBAL_OPTION_APP_INFO$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->GLOBAL_OPTION_APP_INFO:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-void
.end method

.method private constructor <init>(Lcom/honeyspace/sdk/HoneySharedData;Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 6

    .line 2
    sget v1, Lcom/honeyspace/ui/common/R$drawable;->quick_option_ic_app_info:I

    .line 3
    sget v2, Lcom/honeyspace/ui/common/R$string;->app_info_drop_target_label:I

    move-object v0, p0

    move-object v3, p3

    move-object v4, p2

    move-object v5, p4

    .line 4
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;-><init>(IILcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    .line 5
    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/honeyspace/sdk/HoneySharedData;Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;-><init>(Lcom/honeyspace/sdk/HoneySharedData;Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method

.method public static final synthetic access$getGLOBAL_OPTION_APP_INFO$cp()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->GLOBAL_OPTION_APP_INFO:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-object v0
.end method

.method private final needToGoToHomeScreen(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;)Z
    .locals 2

    const-string p0, "IsNewDex"

    invoke-static {p1, p0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    const/4 p1, 0x1

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    if-ne p0, p1, :cond_0

    move p0, p1

    goto :goto_0

    :cond_0
    move p0, v0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    sget-object v1, Lcom/honeyspace/sdk/HoneyScreen$Name;->APPS:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-eq p0, v1, :cond_2

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneyScreenManager;->getCurrentHoneyScreen()Lcom/honeyspace/sdk/HoneyScreen$Name;

    move-result-object p0

    sget-object p2, Lcom/honeyspace/sdk/HoneyScreen$Name;->FINDER:Lcom/honeyspace/sdk/HoneyScreen$Name;

    if-ne p0, p2, :cond_1

    goto :goto_1

    :cond_1
    move p1, v0

    :cond_2
    :goto_1
    return p1
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "5"

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->setSaLoggingDetail(Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->onClick(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getClose()Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    iget-object p1, p0, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->honeySharedData:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/quickoption/GlobalOptionAppInfo;->needToGoToHomeScreen(Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/ui/common/entity/HoneyPot;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getHoneyPot()Lcom/honeyspace/ui/common/entity/HoneyPot;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyScreenManager()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object p1

    sget-object v0, Lcom/honeyspace/sdk/HomeScreen$Normal;->INSTANCE:Lcom/honeyspace/sdk/HomeScreen$Normal;

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/HoneyScreenManager;->gotoScreen(Lcom/honeyspace/sdk/HoneyState;)V

    :cond_0
    new-instance p1, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p0

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p1, p0, v0, v1}, Lcom/honeyspace/ui/common/quickoption/StartActivityHelper;->startDetailsActivityForInfo(Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/graphics/Rect;Landroid/os/Bundle;)V

    return-void
.end method
