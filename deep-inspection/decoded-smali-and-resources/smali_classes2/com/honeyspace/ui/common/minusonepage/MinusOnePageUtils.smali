.class public final Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final ACTION_INTENT_ACTIVE_MINUS_ONE_PAGE:Ljava/lang/String; = "com.sec.android.intent.action.ACTIVE_ZERO_PAGE"

.field private static final BIXBYHOME_CLASS_NAME:Ljava/lang/String; = "com.samsung.android.app.spage.main.MainActivity"

.field public static final BIXBYHOME_PACKAGE_NAME:Ljava/lang/String; = "com.samsung.android.app.spage"

.field public static final Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

.field private static final DISCOVER_CLASS_NAME:Ljava/lang/String; = "com.google.android.googlequicksearchbox.SearchActivity"

.field public static final DISCOVER_PACKAGE_NAME:Ljava/lang/String; = "com.google.android.googlequicksearchbox"

.field private static final EXTRA_INTENT_ACTIVE_MINUS_ONE_PAGE:Ljava/lang/String; = "active"

.field public static final METADATA_MINUS_ONE_PAGE:Ljava/lang/String; = "com.samsung.launcher.zeropage.metadata"

.field private static final MINUS_ONE_PAGE_APP_LIST:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field

.field public static final MINUS_ONE_PAGE_CHANGED_APP_PREF_KEY:Ljava/lang/String; = "minus_one_page_changed_app"

.field public static final SHARED_PREFERENCES_KEY:Ljava/lang/String; = "com.sec.android.app.launcher.prefs"


# instance fields
.field private final _resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/minusonepage/ResourceData;",
            ">;>;"
        }
    .end annotation
.end field

.field private final commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

.field private final context:Landroid/content/Context;

.field private final dataParser:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

.field private minusOnePageEnabled:Z

.field private final resourceData:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/minusonepage/ResourceData;",
            ">;>;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final settingsDataSource$delegate:Lmm/d;

.field private spagePackageRemoved:Z

.field private final supportComponents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    const/4 v0, 0x2

    new-array v0, v0, [Landroid/content/ComponentName;

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.samsung.android.app.spage"

    const-string v3, "com.samsung.android.app.spage.main.MainActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v1, Landroid/content/ComponentName;

    const-string v2, "com.google.android.googlequicksearchbox"

    const-string v3, "com.google.android.googlequicksearchbox.SearchActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x1

    aput-object v1, v0, v2

    invoke-static {v0}, Lnm/j;->m1([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->MINUS_ONE_PAGE_APP_LIST:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;Lcom/honeyspace/sdk/source/CommonSettingsDataSource;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "scope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dataParser"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "commonSettingsDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->dataParser:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    iput-object p4, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    const-string p1, "MinusOnePageUtils"

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->tag:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->supportComponents:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->_resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->resourceData:Lkotlinx/coroutines/flow/StateFlow;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->minusOnePageEnabled:Z

    new-instance p1, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$settingsDataSource$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$settingsDataSource$2;-><init>(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->settingsDataSource$delegate:Lmm/d;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p1

    new-instance p4, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$1;

    const/4 v0, 0x0

    invoke-direct {p4, p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$1;-><init>(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p4}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    invoke-static {p1, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    const-string p1, "zero_preview.png"

    invoke-virtual {p3, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->setFileName(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->updateMetadata()V

    invoke-interface {p5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/PackageSource;->getPackageUpdateEvent()Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p3, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;

    invoke-direct {p3, p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$2;-><init>(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)Z
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->removeResourceData$lambda$9$lambda$8$lambda$7(Lum/c;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$addResourceData(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->addResourceData(Landroid/content/ComponentName;)V

    return-void
.end method

.method public static final synthetic access$getCommonSettingsDataSource$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getMINUS_ONE_PAGE_APP_LIST$cp()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->MINUS_ONE_PAGE_APP_LIST:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$get_resourceData$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->_resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$isMinusOnePagePackageChange(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Z
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->isMinusOnePagePackageChange(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$onMinusOnePackageUpdated(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->onMinusOnePackageUpdated(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$removeResourceData(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Landroid/content/ComponentName;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->removeResourceData(Landroid/content/ComponentName;)V

    return-void
.end method

.method public static final synthetic access$setSpagePackageRemoved$p(Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->spagePackageRemoved:Z

    return-void
.end method

.method private final addResourceData(Landroid/content/ComponentName;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "componentName.packageName"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->isUsingAppMetadata(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->setResourceDataFromMetaData(Landroid/content/ComponentName;)V

    goto :goto_0

    .line 3
    :cond_0
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->setResourceData(Landroid/content/ComponentName;)V

    :goto_0
    return-void
.end method

.method private final addResourceData(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)V
    .locals 4

    .line 4
    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->_resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 5
    :cond_0
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    .line 6
    move-object v2, v1

    check-cast v2, Ljava/util/List;

    .line 7
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 8
    iget-object v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->_resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 9
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 10
    invoke-interface {v0, v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void
.end method

.method private final getSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->settingsDataSource$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    return-object p0
.end method

.method private final getSupportedAppComponents()V
    .locals 3

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object v0

    const-string v1, "SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ZERO_PAGE_PACKAGE_NAMES"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "getInstance()\n          \u2026_PAGE_PACKAGE_NAMES\", \"\")"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getSupportedComponents(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    const-string v2, "com.samsung.android.app.spage"

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/util/PackageUtils;->isPackageExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->supportComponents:Ljava/util/List;

    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.samsung.android.app.spage.main.MainActivity"

    invoke-direct {v0, v2, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method private final getSupportedComponents(Ljava/lang/String;)V
    .locals 12

    const-string v0, ","

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/String;

    invoke-interface {p1, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    array-length v1, p1

    move v2, v0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p1, v2

    sget-object v4, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->MINUS_ONE_PAGE_APP_LIST:Ljava/util/List;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Landroid/content/ComponentName;

    sget-object v8, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    iget-object v9, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "it.packageName"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v8, v9, v10}, Lcom/honeyspace/ui/common/util/PackageUtils;->isPackageExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v7}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    goto :goto_2

    :cond_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, " package not installed"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move v7, v0

    :goto_2
    if-eqz v7, :cond_0

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ComponentName;

    iget-object v5, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->supportComponents:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method private final isMinusOnePagePackageChange(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/Integer;)Z
    .locals 0

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    invoke-static {}, Landroid/os/UserHandle;->semGetCallingUserId()I

    move-result p0

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method private final isSelectedAppDisabled(Ljava/lang/String;)Z
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getSettingsDataSource()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v0

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    const-class v0, Landroid/content/pm/LauncherApps;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/content/pm/LauncherApps;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/LauncherApps;->isPackageEnabled(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private final isUsingAppMetadata(Ljava/lang/String;)Z
    .locals 0

    const-string p0, "com.google.android.googlequicksearchbox"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method private final onMinusOnePackageUpdated(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->isSelectedAppDisabled(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->setMinusOnePageActiveState(Landroid/content/Context;Z)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->selectNextApp(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->spagePackageRemoved:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->minusOnePageEnabled:Z

    iput-boolean v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->spagePackageRemoved:Z

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->setMinusOnePageActiveState(Landroid/content/Context;Z)V

    :cond_1
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->updateMetadata()V

    return-void
.end method

.method private final removeResourceData(Landroid/content/ComponentName;)V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->_resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;

    :cond_0
    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->_resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v3}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    new-instance v3, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$removeResourceData$1$1$1;

    invoke-direct {v3, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$removeResourceData$1$1$1;-><init>(Landroid/content/ComponentName;)V

    new-instance v4, Lu4/o0;

    const/16 v5, 0x1c

    invoke-direct {v4, v5, v3}, Lu4/o0;-><init>(ILum/c;)V

    invoke-interface {v2, v4}, Ljava/util/Collection;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-interface {v0, v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void
.end method

.method private static final removeResourceData$lambda$9$lambda$8$lambda$7(Lum/c;Ljava/lang/Object;)Z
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

.method private final saveToPreference(Ljava/lang/String;Ljava/lang/Object;)Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->scope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;

    const/4 v4, 0x0

    invoke-direct {v3, p2, p0, p1, v4}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$saveToPreference$1;-><init>(Ljava/lang/Object;Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final selectNextApp(Ljava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->resourceData:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->resourceData:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->resourceData:Lkotlinx/coroutines/flow/StateFlow;

    invoke-interface {p1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    add-int/lit8 v1, v1, 0x1

    rem-int/2addr v1, v0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "resourceData.value[(inde\u2026componentName.packageName"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "pref_media_page_package"

    invoke-direct {p0, v0, p1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->saveToPreference(Ljava/lang/String;Ljava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private final setMinusOnePageActiveState(Landroid/content/Context;Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->minusOnePageEnabled:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setMinusOnePageActiveState from "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->minusOnePageEnabled:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.sec.android.intent.action.ACTIVE_ZERO_PAGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x20

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "active"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    const-string p1, "pref_media_page_enabled"

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->saveToPreference(Ljava/lang/String;Ljava/lang/Object;)Lkotlinx/coroutines/Job;

    iput-boolean p2, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->minusOnePageEnabled:Z

    return-void
.end method

.method private final setResourceData(Landroid/content/ComponentName;)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$string;->google_discover:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v0, "context.resources.getStr\u2026R.string.google_discover)"

    invoke-static {v4, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget v6, Lcom/honeyspace/ui/common/R$drawable;->discover_preview:I

    new-instance v0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    const-string v5, ""

    const/4 v7, 0x0

    move-object v2, v0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;-><init>(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->addResourceData(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)V

    return-void
.end method

.method private final setResourceDataFromMetaData(Landroid/content/ComponentName;)V
    .locals 8

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->dataParser:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->parseDataFromAppMetadata(Landroid/content/ComponentName;Z)V

    new-instance v0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->dataParser:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getAppName()Ljava/lang/String;

    move-result-object v4

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->dataParser:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getAppPrevResFilePath()Ljava/lang/String;

    move-result-object v5

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->dataParser:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageAppDataParser;->getAppPrevResId()I

    move-result v6

    const/4 v7, 0x0

    move-object v2, v0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;-><init>(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->addResourceData(Lcom/honeyspace/ui/common/minusonepage/ResourceData;)V

    return-void
.end method


# virtual methods
.method public final getMinusOnePageEnabled()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->minusOnePageEnabled:Z

    return p0
.end method

.method public final getResourceData()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/util/List<",
            "Lcom/honeyspace/ui/common/minusonepage/ResourceData;",
            ">;>;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->resourceData:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final setMinusOnePageEnabled(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->minusOnePageEnabled:Z

    return-void
.end method

.method public final supportMinusOnePage()Z
    .locals 2

    sget-object v0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->isGuest()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->supportComponents:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v1

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return v1
.end method

.method public final supportSearchLauncherService()Z
    .locals 1

    invoke-static {}, Lcom/samsung/android/feature/SemFloatingFeature;->getInstance()Lcom/samsung/android/feature/SemFloatingFeature;

    move-result-object p0

    const-string v0, "SEC_FLOATING_FEATURE_LAUNCHER_CONFIG_ZERO_PAGE_PACKAGE_NAMES"

    invoke-virtual {p0, v0}, Lcom/samsung/android/feature/SemFloatingFeature;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "getInstance().getString(\u2026_PACKAGE_NAMES\"\n        )"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.google.android.googlequicksearchbox"

    invoke-static {p0, v0}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0
.end method

.method public final updateMetadata()V
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->supportComponents:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->getSupportedAppComponents()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->_resourceData:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->supportComponents:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ComponentName;

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->addResourceData(Landroid/content/ComponentName;)V

    goto :goto_0

    :cond_0
    return-void
.end method
