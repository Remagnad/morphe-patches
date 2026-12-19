.class public final Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$Companion;

.field private static final MDC_SINGLE_SKU:Ljava/lang/String; = "mdc.singlesku"

.field private static final MDC_SINGLE_SKU_ACTIVATED:Ljava/lang/String; = "mdc.singlesku.activated"

.field private static final MDC_UNIFIED:Ljava/lang/String; = "mdc.unified"

.field private static final PREFERENCES_KEY:Ljava/lang/String; = "com.sec.android.app.launcher.prefs.TrueSingleSKU"

.field private static final PREFS_ACTIVATED_ID:Ljava/lang/String; = "ACTIVATED_ID"

.field private static final PREFS_SALES_CODE:Ljava/lang/String; = "sales_code"

.field private static final RO_BOOT_ACTIVIATED_ID:Ljava/lang/String; = "ro.boot.activatedid"


# instance fields
.field private final context:Landroid/content/Context;

.field private final honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

.field private final installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

.field private final ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final tag:Ljava/lang/String;

.field private final tssPref$delegate:Lmm/d;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->Companion:Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/ui/common/InstallSessionHelper;Landroid/content/Context;Lcom/honeyspace/sdk/HoneySystemSource;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 1
    .param p2    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "installSessionHelper"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "ioDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    iput-object p2, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->context:Landroid/content/Context;

    iput-object p3, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p4, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "TrueSingleSkuOperator"

    iput-object p1, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$tssPref$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$tssPref$2;-><init>(Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->tssPref$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$clearIconCacheAndReloadInstallSession(Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->clearIconCacheAndReloadInstallSession(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getHoneySystemSource$p(Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;)Lcom/honeyspace/sdk/HoneySystemSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    return-object p0
.end method

.method public static final synthetic access$getInstallSessionHelper$p(Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;)Lcom/honeyspace/ui/common/InstallSessionHelper;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->installSessionHelper:Lcom/honeyspace/ui/common/InstallSessionHelper;

    return-object p0
.end method

.method private final clearDbForTSS(Lcom/honeyspace/sdk/database/HoneyDataSource;Ljava/lang/String;)V
    .locals 4

    const-string v0, "clearDbForTSS"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->clearAll(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result p1

    const v0, -0x19229ab5

    const-string v1, "Easy.db"

    const-string v2, "OneUI.db"

    if-eq p1, v0, :cond_4

    const v0, 0x20d822

    const-string v3, "HomeOnly.db"

    if-eq p1, v0, :cond_2

    const v0, 0x48cc75a

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "OneUI"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->deleteDb(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->deleteDb(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string p1, "Easy"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto :goto_0

    :cond_3
    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->deleteDb(Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->deleteDb(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const-string p1, "HomeOnly"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_0

    :cond_5
    invoke-direct {p0, v2}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->deleteDb(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->deleteDb(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private final clearIconCacheAndReloadInstallSession(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v1, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$clearIconCacheAndReloadInstallSession$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$clearIconCacheAndReloadInstallSession$2;-><init>(Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method private final clearSharedPreferences(Landroid/content/Context;)V
    .locals 2

    const-string v0, "com.sec.android.app.launcher.prefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "legacy prefs clear successfully"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    const-string v0, "com.sec.android.app.launcher.prefs.PostPosition"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "postPosition prefs clear successfully"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    const-string v0, "com.honeyspace.data.prefs"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v0, "change_already_completed_pref"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "change_apps_message_already_completed_pref"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "change_already_completed_pref_easy"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v0, "change_apps_message_already_completed_pref_easy"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string p1, "honey prefs remove successfully"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method private final deleteDb(Ljava/lang/String;)V
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->context:Landroid/content/Context;

    invoke-virtual {p0, p1}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    const-string p1, "context.getDatabasePath(dbName)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_0
    return-void
.end method

.method private final getPrefActivatedId()Ljava/lang/String;
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getTssPref()Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "ACTIVATED_ID"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getTssPref()Landroid/content/SharedPreferences;
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->tssPref$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    const-string v0, "<get-tssPref>(...)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/content/SharedPreferences;

    return-object p0
.end method

.method private final isActivatedIdChanged()Z
    .locals 4

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getPrefActivatedId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getActivatedId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "isActivatedIdChanged() - true, tssPref.getActivatedId : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", getActivatedId : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "isActivatedIdChanged() - false, tssPref.getActivatedId() : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", LauncherFeature.getActivatedId() : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final isSalesCodeChanged()Z
    .locals 6

    invoke-static {}, Landroid/os/SemSystemProperties;->getSalesCode()Ljava/lang/String;

    move-result-object v0

    const-string v1, "salesCode"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getTssPref()Landroid/content/SharedPreferences;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "isSalesCodeChanged() - false, prefs : "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", salesCode : "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getTssPref()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v4, "sales_code"

    const-string v5, ""

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "isSalesCodeChanged() salesCode : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", previousSalesCode : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v0, "isSalesCodeChanged() - false, same salesCode"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v3

    :cond_2
    const-string v1, "isSalesCodeChanged() - true"

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->putSalesCodeInPrefs(Ljava/lang/String;)V

    return v2
.end method

.method private final isSingleSkuActivated()Z
    .locals 1

    const-string p0, "mdc.singlesku.activated"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private final isSingleSkuSupported()Z
    .locals 1

    const-string p0, "mdc.singlesku"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private final isTSSActivated()Z
    .locals 7

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isSingleSkuSupported()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isUnifiedSupported()Z

    move-result v3

    if-eqz v3, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isSingleSkuActivated()Z

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "isTSSActivated() TSS 1.0 Supported : "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", TSS 2.0 Supported : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v3, :cond_1

    if-eqz v4, :cond_1

    const-string v0, "isTSS2Activated() - true"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_1
    if-eqz v0, :cond_2

    if-eqz v4, :cond_2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isSalesCodeChanged()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "isTSSActivated() - true"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v2

    :cond_2
    const-string v0, "isTSSActivated() - false"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1
.end method

.method private final isUnifiedSupported()Z
    .locals 1

    const-string p0, "mdc.unified"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SemSystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private final putSalesCodeInPrefs(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "putSalesCodeInPrefs() salesCode : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getTssPref()Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "sales_code"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private final setActivatedIdToPref(Ljava/lang/String;)V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getTssPref()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "ACTIVATED_ID"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setActivatedId : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method

.method private final skipTSSCondition()Z
    .locals 3

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getTssPref()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "backup_restore_result"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v0, "skipTSSCondition() restoreResult is true"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_0
    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isTSSActivated()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isActivatedIdChanged()Z

    move-result p0

    if-nez p0, :cond_2

    :cond_1
    move v2, v1

    :cond_2
    return v2
.end method


# virtual methods
.method public final getActivatedId()Ljava/lang/String;
    .locals 0

    const-string p0, "ro.boot.activatedid"

    invoke-static {p0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final isHiddenFlagEnabled()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isSingleSkuSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isSingleSkuActivated()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isTSS2Activated()Z
    .locals 1

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isSingleSkuSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isUnifiedSupported()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->isSingleSkuActivated()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final resetDBForTSS(Landroid/content/Context;Lcom/honeyspace/sdk/database/HoneyDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/honeyspace/sdk/database/HoneyDataSource;",
            "Lcom/honeyspace/common/di/HoneySpaceInfo;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p4, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;

    iget v1, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->label:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;

    invoke-direct {v0, p0, p4}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;-><init>(Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->label:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const-string v4, "getActivatedId()"

    const/4 v5, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v5, :cond_1

    iget-object p0, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->L$2:Ljava/lang/Object;

    move-object p3, p0

    check-cast p3, Lcom/honeyspace/common/di/HoneySpaceInfo;

    iget-object p0, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->L$1:Ljava/lang/Object;

    move-object p2, p0

    check-cast p2, Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object p0, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->L$0:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-direct {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->skipTSSCondition()Z

    move-result p4

    if-eqz p4, :cond_3

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getActivatedId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->setActivatedIdToPref(Ljava/lang/String;)V

    return-object v3

    :cond_3
    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->clearSharedPreferences(Landroid/content/Context;)V

    iput-object p0, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->L$0:Ljava/lang/Object;

    iput-object p2, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->L$1:Ljava/lang/Object;

    iput-object p3, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->L$2:Ljava/lang/Object;

    iput v5, v0, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator$resetDBForTSS$1;->label:I

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->clearIconCacheAndReloadInstallSession(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    invoke-virtual {p3}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->clearDbForTSS(Lcom/honeyspace/sdk/database/HoneyDataSource;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->getActivatedId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/tss/TrueSingleSkuOperator;->setActivatedIdToPref(Ljava/lang/String;)V

    return-object v3
.end method
