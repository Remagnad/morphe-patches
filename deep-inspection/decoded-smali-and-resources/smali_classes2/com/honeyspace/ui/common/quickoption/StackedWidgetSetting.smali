.class public final Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;
.super Lcom/honeyspace/ui/common/quickoption/GlobalOption;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion;

.field private static final STACKED_WIDGET_SETTING:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;


# instance fields
.field private final generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation
.end field

.field private final honeyAppWidgetHostHolder$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->Companion:Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion;

    new-instance v0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion$STACKED_WIDGET_SETTING$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$Companion$STACKED_WIDGET_SETTING$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->STACKED_WIDGET_SETTING:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 6

    .line 2
    sget v1, Lcom/honeyspace/ui/common/R$drawable;->quick_option_ic_add_setting:I

    .line 3
    sget v2, Lcom/honeyspace/ui/common/R$string;->quick_option_widget_settings:I

    move-object v0, p0

    move-object v3, p2

    move-object v4, p1

    move-object v5, p3

    .line 4
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;-><init>(IILcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Landroid/content/Context;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    .line 5
    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p2

    const-class p3, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 6
    invoke-static {p2, p3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;

    .line 7
    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManagerEntryPoint;->getHoneySpaceComponent()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    .line 8
    new-instance p2, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;

    invoke-direct {p2, p0, p1}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting$honeyAppWidgetHostHolder$2;-><init>(Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;Landroid/content/Context;)V

    invoke-static {p2}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->honeyAppWidgetHostHolder$delegate:Lmm/d;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;Lcom/honeyspace/ui/common/entity/HoneyPot;)V

    return-void
.end method

.method public static final synthetic access$getGeneratedComponentManager$p(Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;)Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-object p0
.end method

.method public static final synthetic access$getSTACKED_WIDGET_SETTING$cp()Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->STACKED_WIDGET_SETTING:Lcom/honeyspace/ui/common/quickoption/GlobalOption$Factory;

    return-object v0
.end method

.method private final getHoneyAppWidgetHostHolder()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->honeyAppWidgetHostHolder$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    return-object p0
.end method

.method private final startConfigActivityForStackedWidget(Landroid/app/Activity;Landroid/appwidget/AppWidgetProviderInfo;I)V
    .locals 7

    invoke-direct {p0}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->getHoneyAppWidgetHostHolder()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object v1

    const v4, 0x30008000

    sget-object v0, Lcom/honeyspace/ui/common/quickoption/WidgetSetting;->Companion:Lcom/honeyspace/ui/common/quickoption/WidgetSetting$Companion;

    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/common/quickoption/WidgetSetting$Companion;->getHasConfigActivity(Landroid/appwidget/AppWidgetProviderInfo;)Z

    move-result v2

    const-string v3, "it.activityInfo.packageName"

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getWidgetId()I

    move-result p0

    const/16 v5, 0xd

    invoke-virtual {p2}, Landroid/appwidget/AppWidgetProviderInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object p2

    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p3, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->getConfigurationActivityOptions(ILjava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    const v4, 0x30008000

    move-object v2, p1

    move v3, p0

    invoke-virtual/range {v1 .. v6}, Landroid/appwidget/AppWidgetHost;->semStartAppWidgetConfigureActivityForResult(Landroid/app/Activity;IIILandroid/os/Bundle;)V

    goto :goto_0

    :cond_0
    invoke-virtual {v0, p2}, Lcom/honeyspace/ui/common/quickoption/WidgetSetting$Companion;->isReconfigurable(Landroid/appwidget/AppWidgetProviderInfo;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getWidgetId()I

    move-result p0

    const/16 v5, 0xd

    invoke-virtual {p2}, Landroid/appwidget/AppWidgetProviderInfo;->getActivityInfo()Landroid/content/pm/ActivityInfo;

    move-result-object p2

    iget-object p2, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, p3, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->getConfigurationActivityOptions(ILjava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    move-object v2, p1

    move v3, p0

    invoke-virtual/range {v1 .. v6}, Landroid/appwidget/AppWidgetHost;->startAppWidgetConfigureActivityForResult(Landroid/app/Activity;IIILandroid/os/Bundle;)V

    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    const-string v0, "view"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->onClick(Landroid/view/View;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getClose()Lum/a;

    move-result-object p1

    invoke-interface {p1}, Lum/a;->invoke()Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getWidgetId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v0, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/quickoption/GlobalOption;->getItemInfo()Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/quickoption/PopupAnchorInfo;->getItemInfo()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    invoke-direct {p0, v0, p1, v1}, Lcom/honeyspace/ui/common/quickoption/StackedWidgetSetting;->startConfigActivityForStackedWidget(Landroid/app/Activity;Landroid/appwidget/AppWidgetProviderInfo;I)V

    :cond_0
    return-void
.end method
