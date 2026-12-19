.class public final Lcom/honeyspace/common/log/SALogging;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/log/SALogging$Companion;,
        Lcom/honeyspace/common/log/SALogging$Constants;,
        Lcom/honeyspace/common/log/SALogging$HomeMode;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/log/SALogging$Companion;

.field private static final DATE_FORMAT:Ljava/lang/String; = "yyyy-MM-dd"

.field public static final HOME_SA_STATUS_SHARED_PREFS:Ljava/lang/String; = "com.sec.android.app.launcher.prefs.sa"

.field public static final INVALID_INT_VALUE:I = -0x1

.field public static final INVALID_LONG_VALUE:J = -0x1L

.field public static final INVALID_STRING_VALUE:Ljava/lang/String; = ""

.field private static final MODE_INDEX:I = 0x1

.field private static final NO_AFFIX:Ljava/lang/String; = ""

.field private static final NO_AFFIX_DEX:Ljava/lang/String; = "_D"

.field private static final PREFIX_COVER_DISPLAY_ID:Ljava/lang/String; = "1"

.field private static final PREFIX_MAIN_DISPLAY_ID:Ljava/lang/String; = "0"

.field private static final STATUS_APPS:Ljava/lang/String; = "status_apps"

.field private static final STATUS_EDGE:Ljava/lang/String; = "status_edge"

.field private static final STATUS_FINDER:Ljava/lang/String; = "status_finder"

.field private static final STATUS_HOME:Ljava/lang/String; = "status_home"

.field private static final STATUS_LOGGING_INTERVAL:J = 0x1499700L

.field private static final STATUS_LOGGING_LAST_DATE_KEY:Ljava/lang/String; = "status_logging_last_date"

.field private static final STATUS_RECENTS:Ljava/lang/String; = "status_recents"

.field private static final SUFFIX_LANDSCAPE_ID:Ljava/lang/String; = "_L"

.field private static final SUFFIX_LANDSCAPE_ID_DEX:Ljava/lang/String; = "_L_D"


# instance fields
.field private final _statusLoggingEvent:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/time/LocalDateTime;",
            ">;"
        }
    .end annotation
.end field

.field private final autoBackup:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

.field private final context:Landroid/content/Context;

.field private final deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field private final sharedPref$delegate:Lmm/d;

.field private final statusLoggingEvent:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/time/LocalDateTime;",
            ">;"
        }
    .end annotation
.end field

.field private final statusLoggingLastDateFormatter:Ljava/time/format/DateTimeFormatter;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/log/SALogging$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/log/SALogging$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/log/SALogging;->Companion:Lcom/honeyspace/common/log/SALogging$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/DeviceStatusSource;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/honeyspace/common/plugin/HPlugInAutoBackup;)V
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "deviceStatusSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "autoBackup"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/log/SALogging;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/common/log/SALogging;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    iput-object p5, p0, Lcom/honeyspace/common/log/SALogging;->autoBackup:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    const-string p1, "SALogging"

    iput-object p1, p0, Lcom/honeyspace/common/log/SALogging;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/common/log/SALogging$sharedPref$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/log/SALogging$sharedPref$2;-><init>(Lcom/honeyspace/common/log/SALogging;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/log/SALogging;->sharedPref$delegate:Lmm/d;

    const/4 p1, 0x0

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/log/SALogging;->_statusLoggingEvent:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/log/SALogging;->statusLoggingEvent:Lkotlinx/coroutines/flow/StateFlow;

    const-string p2, "yyyy-MM-dd"

    invoke-static {p2}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/common/log/SALogging;->statusLoggingLastDateFormatter:Ljava/time/format/DateTimeFormatter;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/log/SALogging$1;

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/common/log/SALogging$1;-><init>(Lcom/honeyspace/common/log/SALogging;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p3

    move-object v1, p4

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getAutoBackup$p(Lcom/honeyspace/common/log/SALogging;)Lcom/honeyspace/common/plugin/HPlugInAutoBackup;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->autoBackup:Lcom/honeyspace/common/plugin/HPlugInAutoBackup;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/common/log/SALogging;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getStatusLoggingLastDateFormatter$p(Lcom/honeyspace/common/log/SALogging;)Ljava/time/format/DateTimeFormatter;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->statusLoggingLastDateFormatter:Ljava/time/format/DateTimeFormatter;

    return-object p0
.end method

.method public static final synthetic access$get_statusLoggingEvent$p(Lcom/honeyspace/common/log/SALogging;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->_statusLoggingEvent:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method private final changeIdByDisplayType(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x4

    if-lt p0, v0, :cond_1

    sget-object p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_AND_APPS:Lcom/honeyspace/common/log/SALogging$HomeMode;

    if-eq p2, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "this as java.lang.String).substring(startIndex)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    :goto_0
    return-object p1
.end method

.method private final changeIdByHomeMode(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x1

    if-ge v0, p0, :cond_0

    sget-object p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_AND_APPS:Lcom/honeyspace/common/log/SALogging$HomeMode;

    if-eq p2, p0, :cond_0

    new-instance p0, Lan/c;

    invoke-direct {p0, v0, v0}, Lan/c;-><init>(II)V

    invoke-virtual {p2}, Lcom/honeyspace/common/log/SALogging$HomeMode;->getPrefix()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p0, p2}, Ldn/n;->A0(Ljava/lang/CharSequence;Lan/c;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private final changeIdByHomeModeStartDeX(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p0

    const/4 v0, 0x1

    if-ge v0, p0, :cond_0

    sget-object p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_AND_APPS:Lcom/honeyspace/common/log/SALogging$HomeMode;

    if-eq p2, p0, :cond_0

    new-instance p0, Lan/c;

    invoke-direct {p0, v0, v0}, Lan/c;-><init>(II)V

    const-string p2, "1"

    invoke-static {p1, p0, p2}, Ldn/n;->A0(Ljava/lang/CharSequence;Lan/c;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private final changeScreenIdByDisplayType(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p0

    const-string v0, ""

    if-eqz p0, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const-string v0, "_L"

    :cond_1
    invoke-static {p0, p2, v0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final changeScreenIdByDisplayTypeDex(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_0

    const-string p0, "_L_D"

    goto :goto_0

    :cond_0
    const-string p0, "_D"

    :goto_0
    invoke-static {p2, p0}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getDetailForTaskbarIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;
    .locals 0

    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p0, :cond_0

    const-string p0, "1"

    goto :goto_0

    :cond_0
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz p0, :cond_2

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "2"

    goto :goto_0

    :cond_1
    const-string p0, "3"

    goto :goto_0

    :cond_2
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    if-eqz p0, :cond_3

    const-string p0, "4"

    goto :goto_0

    :cond_3
    const-string p0, "-1"

    :goto_0
    return-object p0
.end method

.method private final getEventIdForLaunchingIcon(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;
    .locals 0

    instance-of p0, p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p0, :cond_0

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/samsung/android/app/SemDualAppManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/app/SemDualAppManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/samsung/android/app/SemDualAppManager;->isSupported()Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    check-cast p2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/SemWrapper;->isDualAppId(I)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/SemWrapper;->isInstalledAllowlistedPackage(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "1002"

    goto :goto_0

    :cond_0
    const-string p0, "1001"

    :goto_0
    return-object p0
.end method

.method private final getHomeMode()Lcom/honeyspace/common/log/SALogging$HomeMode;
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->EASY_MODE:Lcom/honeyspace/common/log/SALogging$HomeMode;

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_ONLY:Lcom/honeyspace/common/log/SALogging$HomeMode;

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/honeyspace/common/log/SALogging$HomeMode;->HOME_AND_APPS:Lcom/honeyspace/common/log/SALogging$HomeMode;

    :goto_0
    return-object p0
.end method

.method private final getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 3

    invoke-virtual {p0}, Lcom/honeyspace/common/log/SALogging;->getGeneratedComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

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

    invoke-interface {p0}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getHoneySpaceInfo()Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object p0

    return-object p0
.end method

.method private final getPackageNameForLaunchingIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;
    .locals 2

    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto/16 :goto_2

    :cond_0
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    if-eqz p0, :cond_4

    check-cast p1, Lcom/honeyspace/sdk/source/entity/ShortcutItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2

    :cond_1
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->getIntent()Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object p0

    :cond_2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ShortcutItem;->isDeepShortcut()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "_DeepShortcut"

    goto :goto_0

    :cond_3
    const-string p1, "_Shortcut"

    :goto_0
    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_4
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    const-string v0, ""

    if-eqz p0, :cond_6

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PairAppsItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem;->getChildren()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PairAppsItem$PairAppChildren;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "PairedShortcut"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_6
    move-object p0, v0

    :goto_2
    return-object p0
.end method

.method private final getSharedPref()Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->sharedPref$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method public static synthetic insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V
    .locals 10

    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_0

    const-wide/16 v0, -0x1

    move-wide v6, v0

    goto :goto_0

    :cond_0
    move-wide v6, p4

    :goto_0
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_1

    const-string v0, ""

    move-object v8, v0

    goto :goto_1

    :cond_1
    move-object/from16 v8, p6

    :goto_1
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_2

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v9, v0

    goto :goto_2

    :cond_2
    move-object/from16 v9, p7

    :goto_2
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V
    .locals 10

    and-int/lit8 v0, p8, 0x8

    if-eqz v0, :cond_0

    const-wide/16 v0, -0x1

    move-wide v6, v0

    goto :goto_0

    :cond_0
    move-wide v6, p4

    :goto_0
    and-int/lit8 v0, p8, 0x10

    if-eqz v0, :cond_1

    const-string v0, ""

    move-object v8, v0

    goto :goto_1

    :cond_1
    move-object/from16 v8, p6

    :goto_1
    and-int/lit8 v0, p8, 0x20

    if-eqz v0, :cond_2

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    move-object v9, v0

    goto :goto_2

    :cond_2
    move-object/from16 v9, p7

    :goto_2
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-virtual/range {v2 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method private final insertEventLogStartDeX(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getHomeMode()Lcom/honeyspace/common/log/SALogging$HomeMode;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/log/SALogging;->changeIdByHomeModeStartDeX(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;

    move-result-object v3

    sget-object v1, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    move-object v2, p2

    move-object v4, p5

    move-wide v5, p3

    move-object v7, p6

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V

    return-void
.end method

.method public static synthetic insertEventLogStartDeX$default(Lcom/honeyspace/common/log/SALogging;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V
    .locals 5

    and-int/lit8 v0, p7, 0x2

    const-string v1, ""

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    move-object v0, p2

    :goto_0
    and-int/lit8 v2, p7, 0x4

    if-eqz v2, :cond_1

    const-wide/16 v2, -0x1

    goto :goto_1

    :cond_1
    move-wide v2, p3

    :goto_1
    and-int/lit8 v4, p7, 0x8

    if-eqz v4, :cond_2

    goto :goto_2

    :cond_2
    move-object v1, p5

    :goto_2
    and-int/lit8 v4, p7, 0x10

    if-eqz v4, :cond_3

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    goto :goto_3

    :cond_3
    move-object v4, p6

    :goto_3
    move-object p2, p0

    move-object p3, p1

    move-object p4, v0

    move-wide p5, v2

    move-object p7, v1

    move-object p8, v4

    invoke-direct/range {p2 .. p8}, Lcom/honeyspace/common/log/SALogging;->insertEventLogStartDeX(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    return-void
.end method

.method public static synthetic insertStatusLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;ZILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/4 p3, -0x1

    :cond_0
    move v3, p3

    and-int/lit8 p3, p6, 0x8

    if-eqz p3, :cond_1

    const-string p4, ""

    :cond_1
    move-object v4, p4

    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_2

    const/4 p5, 0x0

    :cond_2
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/common/log/SALogging;->insertStatusLog(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Z)V

    return-void
.end method

.method private final makeStatusIdMap()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const/16 p0, 0x63

    new-array p0, p0, [Lmm/f;

    new-instance v0, Lmm/f;

    const-string v1, "0011"

    const-string v2, "status_home"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x0

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0012"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x1

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0020"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x2

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0021"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x3

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0049"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x4

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0032"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x5

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0052"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x6

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0053"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x7

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0047"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x8

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0048"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x9

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0050"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xa

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0054"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xb

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0055"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xc

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0056"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xd

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0051"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xe

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0022"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xf

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "003A"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x10

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "003B"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x11

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "003C"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x12

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0057"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x13

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0058"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x14

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0059"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x15

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0060"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x16

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0081"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x17

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0082"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x18

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0061"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x19

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0069"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x1a

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "6069"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x1b

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9001"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x1c

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9002"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x1d

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9003"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x1e

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9004"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x1f

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9005"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x20

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9006"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x21

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9007"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x22

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9008"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x23

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "9009"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x24

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0070"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x25

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0073"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x26

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0076"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x27

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0077"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x28

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0083"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x29

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0084"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x2a

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0091"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x2b

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0086"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x2c

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "00A1"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x2d

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0071"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x2e

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0072"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x2f

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0173"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x30

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1131"

    const-string v3, "status_edge"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x31

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1132"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x32

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1133"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x33

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1134"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x34

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1135"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x35

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1136"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x36

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1137"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x37

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1190"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x38

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1191"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x39

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1192"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x3a

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1193"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x3b

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1194"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x3c

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1195"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x3d

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "EG_1138"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x3e

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_key_show_suggested_apps"

    const-string v3, "status_finder"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x3f

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_suggested_apps_row"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x40

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_key_show_search_suggestion"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x41

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_key_show_suggested_settings"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x42

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_key_show_downloads_screenshots"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x43

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_key_show_search_history"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x44

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_key_show_hidden_apps"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x45

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_key_select_search_locations"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x46

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "FD_com.samsung.android.app.galaxyfinder/branch"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x47

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0042"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x48

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0043"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x49

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0044"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x4a

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0045"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x4b

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0046"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x4c

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0067"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x4d

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0068"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x4e

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0093"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x4f

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0094"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x50

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0095"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x51

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0096"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x52

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0097"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x53

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0098"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x54

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0099"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x55

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0062"

    const-string v3, "status_apps"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x56

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0063"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x57

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0064"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x58

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0065"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x59

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0066"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x5a

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0085"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x5b

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0089"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x5c

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0079"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x5d

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0023"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x5e

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0090"

    invoke-direct {v0, v1, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x5f

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0088"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x60

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0080"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x61

    aput-object v0, p0, v1

    new-instance v0, Lmm/f;

    const-string v1, "0024"

    invoke-direct {v0, v1, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x62

    aput-object v0, p0, v1

    invoke-static {p0}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getGeneratedComponentManager()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "generatedComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getStatusLoggingEvent()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/time/LocalDateTime;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->statusLoggingEvent:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/log/SALogging;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final insertEventLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenId"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventId"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stringValue"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dimension"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/log/SALogging;->changeScreenIdByDisplayType(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getHomeMode()Lcom/honeyspace/common/log/SALogging$HomeMode;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/honeyspace/common/log/SALogging;->changeIdByHomeMode(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;

    move-result-object v3

    sget-object v1, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    move-object v4, p6

    move-wide v5, p4

    move-object v7, p7

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V

    return-void
.end method

.method public final insertEventLogDeX(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenId"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "eventId"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "stringValue"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dimension"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/log/SALogging;->changeScreenIdByDisplayTypeDex(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getHomeMode()Lcom/honeyspace/common/log/SALogging$HomeMode;

    move-result-object p1

    invoke-direct {p0, p3, p1}, Lcom/honeyspace/common/log/SALogging;->changeIdByHomeMode(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;

    move-result-object v3

    sget-object v1, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    move-object v4, p6

    move-wide v5, p4

    move-object v7, p7

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/common/log/SALoggingUtils;->sendEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/util/Map;)V

    return-void
.end method

.method public final insertStatusLog(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "id"

    invoke-static {p2, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "stringValue"

    invoke-static {p4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getHomeMode()Lcom/honeyspace/common/log/SALogging$HomeMode;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/honeyspace/common/log/SALogging;->changeIdByHomeMode(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;

    move-result-object p1

    if-eqz p5, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getHomeMode()Lcom/honeyspace/common/log/SALogging$HomeMode;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/log/SALogging;->changeIdByDisplayType(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->getSharedPref()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p2, ""

    const/4 p5, -0x1

    if-eq p3, p5, :cond_1

    invoke-static {p4, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0, p1, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    goto :goto_0

    :cond_1
    if-ne p3, p5, :cond_2

    invoke-static {p4, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    invoke-interface {p0, p1, p4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_2
    :goto_0
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public final loggingForLaunchingIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenId"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "detail"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p4}, Lcom/honeyspace/common/log/SALogging;->getEventIdForLaunchingIcon(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object v4

    const-wide/16 v5, 0x0

    const/4 v0, 0x1

    new-array v0, v0, [Lmm/f;

    invoke-direct {p0, p4}, Lcom/honeyspace/common/log/SALogging;->getPackageNameForLaunchingIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object p4

    new-instance v1, Lmm/f;

    const-string v2, "PackageName"

    invoke-direct {v1, v2, p4}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p4, 0x0

    aput-object v1, v0, p4

    invoke-static {v0}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v8

    const/16 v9, 0x8

    const/4 v10, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v7, p3

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final loggingForLaunchingIconDeX(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V
    .locals 13

    move-object/from16 v0, p5

    move-object/from16 v1, p6

    const-string v2, "context"

    move-object v4, p1

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "screenId"

    move-object v5, p2

    invoke-static {p2, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "eventId"

    move-object/from16 v6, p3

    invoke-static {v6, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "detail"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "item"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v2, 0x2

    new-array v2, v2, [Lmm/f;

    move-object v3, p0

    invoke-direct {p0, v1}, Lcom/honeyspace/common/log/SALogging;->getPackageNameForLaunchingIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object v1

    new-instance v10, Lmm/f;

    const-string v11, "PackageName"

    invoke-direct {v10, v11, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x0

    aput-object v10, v2, v1

    invoke-static/range {p4 .. p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    new-instance v10, Lmm/f;

    invoke-direct {v10, v0, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x1

    aput-object v10, v2, v0

    invoke-static {v2}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v10

    const/16 v11, 0x18

    const/4 v12, 0x0

    invoke-static/range {v3 .. v12}, Lcom/honeyspace/common/log/SALogging;->insertEventLogDeX$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final loggingForLaunchingTaskbarIcon(Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;Ljava/lang/String;Ljava/lang/String;)V
    .locals 14

    move-object v0, p0

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    const-string v4, "context"

    move-object v5, p1

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "screenId"

    move-object/from16 v6, p2

    invoke-static {v6, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "item"

    invoke-static {v1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "location"

    invoke-static {v2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "rank"

    invoke-static {v3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "9011"

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x4

    new-array v10, v10, [Lmm/f;

    invoke-direct {p0, v1}, Lcom/honeyspace/common/log/SALogging;->getDetailForTaskbarIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lmm/f;

    const-string v13, "det"

    invoke-direct {v12, v13, v11}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v11, 0x0

    aput-object v12, v10, v11

    invoke-direct {p0, v1}, Lcom/honeyspace/common/log/SALogging;->getPackageNameForLaunchingIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object v1

    new-instance v11, Lmm/f;

    const-string v12, "PackageName"

    invoke-direct {v11, v12, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x1

    aput-object v11, v10, v1

    new-instance v1, Lmm/f;

    const-string v11, "Location"

    invoke-direct {v1, v11, v2}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x2

    aput-object v1, v10, v2

    new-instance v1, Lmm/f;

    const-string v2, "LocationDetail"

    invoke-direct {v1, v2, v3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x3

    aput-object v1, v10, v2

    invoke-static {v10}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v10

    const/16 v11, 0x18

    const/4 v12, 0x0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object v3, v4

    move-wide v4, v7

    move-object v6, v9

    move-object v7, v10

    move v8, v11

    move-object v9, v12

    invoke-static/range {v0 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final loggingForLongPressTaskbarIcon(Landroid/content/Context;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;Ljava/lang/String;)V
    .locals 11

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "screenId"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "location"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "9012"

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    const/4 v0, 0x3

    new-array v0, v0, [Lmm/f;

    invoke-direct {p0, p3}, Lcom/honeyspace/common/log/SALogging;->getDetailForTaskbarIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lmm/f;

    const-string v3, "det"

    invoke-direct {v2, v3, v1}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v1, 0x0

    aput-object v2, v0, v1

    invoke-direct {p0, p3}, Lcom/honeyspace/common/log/SALogging;->getPackageNameForLaunchingIcon(Lcom/honeyspace/sdk/source/entity/BaseItem;)Ljava/lang/String;

    move-result-object p3

    new-instance v1, Lmm/f;

    const-string v2, "PackageName"

    invoke-direct {v1, v2, p3}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p3, 0x1

    aput-object v1, v0, p3

    new-instance p3, Lmm/f;

    const-string v1, "Location"

    invoke-direct {p3, v1, p4}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 p4, 0x2

    aput-object p3, v0, p4

    invoke-static {v0}, Lnm/u;->v0([Lmm/f;)Ljava/util/LinkedHashMap;

    move-result-object v8

    const/16 v9, 0x18

    const/4 v10, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    invoke-static/range {v1 .. v10}, Lcom/honeyspace/common/log/SALogging;->insertEventLog$default(Lcom/honeyspace/common/log/SALogging;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final loggingForStartDeX(Ljava/lang/String;)V
    .locals 10

    const-string v0, "eventId"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x0

    const-wide/16 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x1e

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v9}, Lcom/honeyspace/common/log/SALogging;->insertEventLogStartDeX$default(Lcom/honeyspace/common/log/SALogging;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILjava/lang/Object;)V

    return-void
.end method

.method public final registerStatusLoggingList()V
    .locals 11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0}, Lcom/honeyspace/common/log/SALogging;->makeStatusIdMap()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    const-string v4, "status_home"

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    const-string v4, "status_apps"

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    :goto_1
    invoke-static {}, Lcom/honeyspace/common/log/SALogging$HomeMode;->values()[Lcom/honeyspace/common/log/SALogging$HomeMode;

    move-result-object v3

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_2
    if-ge v6, v4, :cond_0

    aget-object v7, v3, v6

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-direct {p0, v8, v7}, Lcom/honeyspace/common/log/SALogging;->changeIdByHomeMode(Ljava/lang/String;Lcom/honeyspace/common/log/SALogging$HomeMode;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v8, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v8}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v8

    if-eqz v8, :cond_4

    const-string v8, "<this>"

    invoke-static {v7, v8}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v8, 0x2

    const-string v9, "0"

    invoke-static {v7, v9, v5, v5, v8}, Ldn/n;->q0(Ljava/lang/CharSequence;Ljava/lang/String;IZI)I

    move-result v8

    if-gez v8, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v9, v8, 0x1

    const-string v10, "1"

    invoke-static {v7, v8, v9, v10}, Ldn/n;->z0(Ljava/lang/CharSequence;IILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_3
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    sget-object p0, Lcom/honeyspace/common/log/SALoggingUtils;->INSTANCE:Lcom/honeyspace/common/log/SALoggingUtils;

    const-string v1, "com.sec.android.app.launcher.prefs.sa"

    invoke-virtual {p0, v1, v0}, Lcom/honeyspace/common/log/SALoggingUtils;->registerSharedPreference(Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public final setGeneratedComponentManager(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/common/log/SALogging;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    return-void
.end method
