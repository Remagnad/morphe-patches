.class public final Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;
.super Landroid/appwidget/AppWidgetHost;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field private final context:Landroid/content/Context;

.field private final coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private final isCacheWidgetEnabledOnBoot:Z

.field private final isFrontHost:Z

.field private listening:Z

.field private final preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field private runWorkingThread:Z

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private tempMainThreadWidgets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;",
            ">;"
        }
    .end annotation
.end field

.field private final widgetInteraction:Lcom/honeyspace/sdk/transition/WidgetInteraction;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/transition/WidgetInteraction;Lcom/honeyspace/sdk/source/PreferenceDataSource;ILcom/honeyspace/common/utils/CoverSyncHelper;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation runtime Lcom/honeyspace/common/di/qualifier/HomeAppContext;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "widgetInteraction"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p5}, Landroid/appwidget/AppWidgetHost;-><init>(Landroid/content/Context;I)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->widgetInteraction:Lcom/honeyspace/sdk/transition/WidgetInteraction;

    iput-object p4, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p6, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object p7, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    const/16 p2, 0x401

    const/4 p4, 0x0

    const/4 p6, 0x1

    if-ne p5, p2, :cond_0

    move p2, p6

    goto :goto_0

    :cond_0
    move p2, p4

    :goto_0
    iput-boolean p2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isFrontHost:Z

    new-instance p2, Lcom/android/systemui/shared/launcher/AppWidgetHostCompat;

    invoke-direct {p2}, Lcom/android/systemui/shared/launcher/AppWidgetHostCompat;-><init>()V

    new-instance p5, Lcom/honeyspace/ui/common/widget/b;

    invoke-direct {p5, p3, p4}, Lcom/honeyspace/ui/common/widget/b;-><init>(Lcom/honeyspace/sdk/transition/WidgetInteraction;I)V

    new-instance p7, Lcom/honeyspace/ui/common/widget/b;

    invoke-direct {p7, p3, p6}, Lcom/honeyspace/ui/common/widget/b;-><init>(Lcom/honeyspace/sdk/transition/WidgetInteraction;I)V

    new-instance v0, Lcom/honeyspace/ui/common/widget/b;

    const/4 v1, 0x2

    invoke-direct {v0, p3, v1}, Lcom/honeyspace/ui/common/widget/b;-><init>(Lcom/honeyspace/sdk/transition/WidgetInteraction;I)V

    invoke-virtual {p2, p0, p5, p7, v0}, Lcom/android/systemui/shared/launcher/AppWidgetHostCompat;->setInteractionHandler(Landroid/appwidget/AppWidgetHost;Ljava/util/function/Function;Ljava/util/function/Function;Ljava/util/function/Function;)V

    sget-object p2, Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;->INSTANCE:Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;->isNightModeSameAsBefore(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-virtual {p2, p1}, Lcom/honeyspace/ui/common/widget/WidgetPreferenceHelper;->isOrientationSameAsBefore(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    move p4, p6

    :cond_1
    iput-boolean p4, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isCacheWidgetEnabledOnBoot:Z

    iput-boolean p6, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->runWorkingThread:Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tempMainThreadWidgets:Ljava/util/List;

    return-void
.end method

.method private final exceptionDetails(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 1

    instance-of p0, p1, Landroid/os/DeadObjectException;

    if-eqz p0, :cond_0

    const-string p0, "DeadObjectException"

    goto :goto_0

    :cond_0
    const-string p0, "TransactionTooLargeException"

    :goto_0
    const-string p1, " ,exception : "

    const-string v0, " "

    invoke-static {p1, p0, v0}, Landroid/support/v4/media/e;->r(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic getConfigurationActivityOptions$default(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;ILjava/lang/String;ILjava/lang/Object;)Landroid/os/Bundle;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    const/4 p1, -0x1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    const-string p2, ""

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->getConfigurationActivityOptions(ILjava/lang/String;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method private final isBinderSizeError(Ljava/lang/Exception;)Z
    .locals 0

    instance-of p0, p1, Landroid/os/TransactionTooLargeException;

    if-nez p0, :cond_1

    instance-of p0, p1, Landroid/os/DeadObjectException;

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private final isConfigStartOptional(Landroid/appwidget/AppWidgetProviderInfo;)Z
    .locals 3

    iget v0, p1, Landroid/appwidget/AppWidgetProviderInfo;->widgetFeatures:I

    and-int/lit8 v1, v0, 0x1

    if-lez v1, :cond_0

    and-int/lit8 v0, v0, 0x4

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    iget-object p1, p1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "config optional flag is set thus skip config activity for : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method private final isConfigurableWidget(Landroid/content/Context;I)Z
    .locals 1

    invoke-static {p1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p2

    iget-object v0, p2, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isSamsungSkipCondition(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isConfigStartOptional(Landroid/appwidget/AppWidgetProviderInfo;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isSamsungSkipCondition(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;)Z
    .locals 2

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object p2, p2, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    const/16 v0, 0x280

    int-to-long v0, v0

    invoke-static {v0, v1}, Landroid/content/pm/PackageManager$ComponentInfoFlags;->of(J)Landroid/content/pm/PackageManager$ComponentInfoFlags;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;Landroid/content/pm/PackageManager$ComponentInfoFlags;)Landroid/content/pm/ActivityInfo;

    move-result-object p1

    iget-object p2, p1, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    if-eqz p2, :cond_0

    iget-object p1, p1, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string p1, "com.sec.android.app.skipWidgetConfigure"

    invoke-virtual {p2, p1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    sget-object p1, Lmm/n;->a:Lmm/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    invoke-static {p1}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_1

    const-string p1, "Failed to get meta data"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private final printLogForWidgetError(Ljava/lang/Exception;Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;)V
    .locals 7

    invoke-static {p3}, Lcom/honeyspace/ui/common/parser/a;->o(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isBinderSizeError(Ljava/lang/Exception;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->exceptionDetails(Ljava/lang/Exception;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p4, p5}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->widgetDetails(Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p4, "Widget error occurred while "

    invoke-direct {p1, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p2

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p2

    if-nez p2, :cond_1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " failed due to following cause : "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_1
    new-instance p0, Ljava/lang/RuntimeException;

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p0
.end method

.method public static synthetic printLogForWidgetError$default(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Ljava/lang/Exception;Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;ILjava/lang/Object;)V
    .locals 7

    and-int/lit8 p7, p6, 0x8

    const/4 v0, 0x0

    if-eqz p7, :cond_0

    move-object v5, v0

    goto :goto_0

    :cond_0
    move-object v5, p4

    :goto_0
    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    move-object v6, v0

    goto :goto_1

    :cond_1
    move-object v6, p5

    :goto_1
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->printLogForWidgetError(Ljava/lang/Exception;Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;)V

    return-void
.end method

.method private final tryStartWidgetConfigureActivity(Landroid/content/Context;II)Z
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    const-string v1, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {p1, v1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, p1

    check-cast v3, Landroid/app/Activity;

    const/4 v5, 0x0

    const/4 v1, 0x3

    const/4 v2, 0x0

    invoke-static {p0, v0, v2, v1, v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->getConfigurationActivityOptions$default(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;ILjava/lang/String;ILjava/lang/Object;)Landroid/os/Bundle;

    move-result-object v7

    move-object v2, p0

    move v4, p2

    move v6, p3

    invoke-virtual/range {v2 .. v7}, Landroid/appwidget/AppWidgetHost;->startAppWidgetConfigureActivityForResult(Landroid/app/Activity;IIILandroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    invoke-static {p0}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p0

    invoke-static {p0}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p0

    if-eqz p0, :cond_0

    sget p0, Lcom/honeyspace/ui/common/R$string;->app_disabled:I

    invoke-static {p1, p0, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return v0
.end method

.method private final widgetDetails(Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, ", widgetId: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", widgetProviderInfo: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    :goto_0
    const-string p0, ""

    :goto_1
    return-object p0
.end method

.method public static synthetic widgetDetails$default(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;ILjava/lang/Object;)Ljava/lang/String;
    .locals 1

    and-int/lit8 p4, p3, 0x1

    const/4 v0, 0x0

    if-eqz p4, :cond_0

    move-object p1, v0

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    move-object p2, v0

    :cond_1
    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->widgetDetails(Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public allocateAppWidgetId()I
    .locals 0

    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result p0

    return p0
.end method

.method public clearViews()V
    .locals 0

    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->clearViews()V

    return-void
.end method

.method public final createDummyWidget(Landroid/content/Context;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;-><init>(Landroid/content/Context;Z)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->updateAppWidget(Landroid/widget/RemoteViews;)V

    return-object p0
.end method

.method public final createWidgetView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0, p1, p2, p3}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    const-string v1, "{\n            super.crea\u2026 appWidgetInfo)\n        }"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v4, "createView"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    move-object v1, p0

    move-object v2, v0

    move-object v3, p1

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->printLogForWidgetError(Ljava/lang/Exception;Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;)V

    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object p1

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isBinderSizeError(Ljava/lang/Exception;)Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-virtual {p1, p2, p3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->showErrorView(ILandroid/appwidget/AppWidgetProviderInfo;)Lmm/n;

    :cond_0
    move-object v0, p1

    :goto_0
    return-object v0
.end method

.method public deleteAppWidgetId(I)V
    .locals 7

    .line 1
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 2
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string v0, "Widget ID deleted : "

    .line 3
    invoke-static {v0, p1}, Landroid/support/v4/media/e;->l(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    .line 4
    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    return-void
.end method

.method public final deleteAppWidgetId(ILjava/lang/String;)V
    .locals 8

    const-string v0, "reason"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    .line 10
    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Widget ID deleted : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "  reason : "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    return-void
.end method

.method public final getConfigurationActivityOptions(ILjava/lang/String;)Landroid/os/Bundle;
    .locals 2

    const-string v0, "pkgName"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->widgetInteraction:Lcom/honeyspace/sdk/transition/WidgetInteraction;

    invoke-interface {p0, p1, p2}, Lcom/honeyspace/sdk/transition/WidgetInteraction;->setWidgetViewIdForConfigActivity(ILjava/lang/String;)V

    const-string p0, "makeBasic().apply {\n    \u2026temId, pkgName)\n        }"

    invoke-static {v0, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method public final getRunWorkingThread()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->runWorkingThread:Z

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "HoneyAppWidgetHost"

    return-object p0
.end method

.method public final isFrontHost()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isFrontHost:Z

    return p0
.end method

.method public onAppWidgetRemoved(I)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    move-result-object p0

    return-object p0
.end method

.method public onCreateView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;
    .locals 2

    const-string p3, "context"

    invoke-static {p1, p3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    new-instance p3, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    invoke-direct {p3, p1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;-><init>(Landroid/content/Context;)V

    .line 3
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->runWorkingThread:Z

    invoke-virtual {p3, v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setEnableExecutor(Z)V

    .line 4
    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->runWorkingThread:Z

    if-nez v0, :cond_0

    .line 5
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tempMainThreadWidgets:Ljava/util/List;

    monitor-enter v0

    .line 6
    :try_start_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tempMainThreadWidgets:Ljava/util/List;

    invoke-interface {v1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0

    .line 8
    :cond_0
    :goto_0
    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->coverSyncHelper:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 9
    invoke-virtual {p3, p1, p1}, Landroid/appwidget/AppWidgetHostView;->semForceOrientation(ZZ)V

    .line 10
    :cond_1
    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getWIDGET_IMAGE_CACHE()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isCacheWidgetEnabledOnBoot:Z

    if-eqz p0, :cond_2

    .line 11
    invoke-virtual {p3, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->updateCachedWidget(I)V

    :cond_2
    return-object p3
.end method

.method public onProviderChanged(ILandroid/appwidget/AppWidgetProviderInfo;)V
    .locals 4

    if-eqz p2, :cond_0

    iget-object v0, p2, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onProviderChange "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :try_start_0
    new-instance v0, Landroid/graphics/Point;

    iget-object v1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->preferenceDataSource:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/Point;-><init>(II)V

    sget-object v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->Companion:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;

    iget-object v2, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->context:Landroid/content/Context;

    if-nez p2, :cond_1

    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object p2

    :cond_1
    const-string v3, "appWidgetInfo ?: AppWidg\u2026ppWidgetInfo(appWidgetId)"

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2, p2, v0}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo$Companion;->fromProviderInfo(Landroid/content/Context;Landroid/appwidget/AppWidgetProviderInfo;Landroid/graphics/Point;)Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;

    move-result-object p2

    invoke-super {p0, p1, p2}, Landroid/appwidget/AppWidgetHost;->onProviderChanged(ILandroid/appwidget/AppWidgetProviderInfo;)V

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->context:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-virtual {p2, p1, v0, v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetProviderInfo;->initSpans(Landroid/content/Context;Landroid/graphics/Point;Z)V

    sget-object p1, Lmm/n;->a:Lmm/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    invoke-static {p1}, Luh/a;->n(Ljava/lang/Throwable;)Lmm/g;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lmm/h;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string p1, "Error occurred while getting appwidget info"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method public onProvidersChanged()V
    .locals 1

    const-string v0, "onProvidersChanged"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p0}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/PackageSource;->updateWidgetMap()V

    return-void
.end method

.method public final setRunWorkingThread(Z)V
    .locals 3

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->runWorkingThread:Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tempMainThreadWidgets:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "workingThread "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->runWorkingThread:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tempMainThreadWidgets:Ljava/util/List;

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tempMainThreadWidgets:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostView;->setEnableExecutor(Z)V

    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tempMainThreadWidgets:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p1

    goto :goto_1

    :catchall_0
    move-exception p0

    monitor-exit p1

    throw p0

    :cond_1
    :goto_1
    return-void
.end method

.method public final startConfigActivityIfNeeded(Landroid/content/Context;II)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->isConfigurableWidget(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->tryStartWidgetConfigureActivity(Landroid/content/Context;II)Z

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public startListening()V
    .locals 9

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->listening:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->listening:Z

    :try_start_0
    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->startListening()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    iget-object v3, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->context:Landroid/content/Context;

    const-string v4, "startListening"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x18

    const/4 v8, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->printLogForWidgetError$default(Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;Ljava/lang/Exception;Landroid/content/Context;Ljava/lang/String;Ljava/lang/Integer;Landroid/appwidget/AppWidgetProviderInfo;ILjava/lang/Object;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public stopListening()V
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->listening:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;->listening:Z

    invoke-super {p0}, Landroid/appwidget/AppWidgetHost;->stopListening()V

    :cond_0
    return-void
.end method
