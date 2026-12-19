.class public final Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final APP_POLICY_URI:Landroid/net/Uri;

.field private static final BLOCK_DISABLE_METADATA_NAME:Ljava/lang/String; = "com.sec.android.app.blockdisabling"

.field private static final CLASS_INTERFACE_METHOD:Ljava/lang/String; = "android.content.pm.IPackageManager$Stub"

.field private static final CLASS_SERVICE_MANAGER:Ljava/lang/String; = "android.os.ServiceManager"

.field private static final COLUMN_INSTALL_UNINSTALL_LIST:Ljava/lang/String; = "getApplicationInstallUninstallListAsUser"

.field public static final Companion:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$Companion;

.field private static final KEY_GET_SERVICE:Ljava/lang/String; = "getService"

.field private static final KEY_GET_UNINSTALL_BLOCKED:Ljava/lang/String; = "getBlockUninstallForUser"

.field private static final KEY_INTERFACE:Ljava/lang/String; = "asInterface"

.field private static final KEY_PACKAGE:Ljava/lang/String; = "package"

.field private static final KNOX_RCP:Ljava/lang/String; = "com.samsung.knox.rcp.components"

.field private static final RIGHT_BRAIN:Ljava/lang/String; = "Kr.co.rightbrain.RetailMode"

.field private static final TAG_NON_DISABLE_APPS:Ljava/lang/String; = "nondisableapps"

.field private static final UNBLOCK_DISABLE_METADATA_NAME:Ljava/lang/String; = "com.sec.android.app.unblockdisabling"

.field private static final UNINSTALL_ALLOWLIST:Ljava/lang/String; = "UninstallationWhitelist"

.field private static final UNINSTALL_DENYLIST:Ljava/lang/String; = "UninstallationBlacklist"


# instance fields
.field private final context:Landroid/content/Context;

.field private final defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final disableAppCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final disableBlockedItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final disableCandidateItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private edmBlockDisableAllList:Z

.field private final edmBlockDisableContainList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final edmBlockDisablePackageList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final edmBlockUninstallAllowlist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private loadingJob:Lkotlinx/coroutines/Job;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private systemSignature:Landroid/content/pm/Signature;

.field private final tag:Ljava/lang/String;

.field private final uninstallAppCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final uninstallBlockedItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private userId:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->Companion:Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$Companion;

    const-string v0, "content://com.sec.knox.provider2/ApplicationPolicy"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const-string v1, "parse(\"content://com.sec\u2026ider2/ApplicationPolicy\")"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->APP_POLICY_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 6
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

    const-string v0, "ioDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "defaultDispatcher"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object p4, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string p1, "DisableCandidateAppCache"

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->tag:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableCandidateItems:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableBlockedItems:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->uninstallBlockedItems:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->edmBlockDisableContainList:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->edmBlockDisablePackageList:Ljava/util/List;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->edmBlockUninstallAllowlist:Ljava/util/List;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableAppCache:Ljava/util/Map;

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->uninstallAppCache:Ljava/util/Map;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadingJob$1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadingJob$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p2

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->loadingJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$addDisableAndUninstallBlockedAppToListFromCSC(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Lkotlinx/coroutines/Job;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->addDisableAndUninstallBlockedAppToListFromCSC()Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$addNonDisableAppToListFromXML(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Lkotlinx/coroutines/Job;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->addNonDisableAppToListFromXML()Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getAPP_POLICY_URI$cp()Landroid/net/Uri;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->APP_POLICY_URI:Landroid/net/Uri;

    return-object v0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getDisableBlockedItems$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableBlockedItems:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getDisableCandidateItems$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableCandidateItems:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getEdmBlockDisableContainList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->edmBlockDisableContainList:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getEdmBlockDisablePackageList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->edmBlockDisablePackageList:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getEdmBlockUninstallAllowlist$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->edmBlockUninstallAllowlist:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getHomePackageList(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Lkotlinx/coroutines/Job;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->getHomePackageList()Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getLoadingJob$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Lkotlinx/coroutines/Job;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->loadingJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public static final synthetic access$getUninstallBlockedItems$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->uninstallBlockedItems:Ljava/util/List;

    return-object p0
.end method

.method public static final synthetic access$getUserId$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->userId:I

    return p0
.end method

.method public static final synthetic access$isSecureFolderExist(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->isSecureFolderExist(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$isSignedBySystemSignature(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->isSignedBySystemSignature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$loadDisableCandidateAppListFromMetaData(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Lkotlinx/coroutines/Job;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->loadDisableCandidateAppListFromMetaData()Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$loadEnterprisePolicyBlockUninstallAllowlist(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Lkotlinx/coroutines/Job;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->loadEnterprisePolicyBlockUninstallAllowlist()Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$loadEnterprisePolicyBlockUninstallList(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;)Lkotlinx/coroutines/Job;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->loadEnterprisePolicyBlockUninstallList()Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$setEdmBlockDisableAllList$p(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->edmBlockDisableAllList:Z

    return-void
.end method

.method public static final synthetic access$signaturesMatch(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->signaturesMatch(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static final synthetic access$waitLoading(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->waitLoading(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final addDisableAndUninstallBlockedAppToListFromCSC()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$addDisableAndUninstallBlockedAppToListFromCSC$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$addDisableAndUninstallBlockedAppToListFromCSC$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final addNonDisableAppToListFromXML()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$addNonDisableAppToListFromXML$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$addNonDisableAppToListFromXML$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final getHomePackageList()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$getHomePackageList$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$getHomePackageList$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final isBlockUninstallAndDisable(Ljava/lang/String;Landroid/os/UserHandle;)Z
    .locals 8

    const-class v0, Ljava/lang/String;

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "android.content.pm.IPackageManager$Stub"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "android.os.ServiceManager"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    const-string v4, "asInterface"

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/os/IBinder;

    aput-object v7, v6, v1

    invoke-virtual {v2, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v4, "iPackageManagerStubClass\u2026class.java)\n            )"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    const-string v4, "getService"

    new-array v6, v5, [Ljava/lang/Class;

    aput-object v0, v6, v1

    invoke-virtual {v3, v4, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {v3, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    :goto_0
    if-nez v3, :cond_1

    const-string p1, "InterfaceMethod or ServiceMethod Reflection error"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_1
    new-array v4, v5, [Ljava/lang/Object;

    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, "package"

    aput-object v7, v6, v1

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v4, v1

    invoke-virtual {v2, v7, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2

    const-string p1, "PackageManager Reflection error"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1

    :cond_2
    const/4 v3, 0x2

    new-array v4, v3, [Ljava/lang/Class;

    aput-object v0, v4, v1

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v4, v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v6, "getBlockUninstallForUser"

    invoke-static {v4, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Class;

    invoke-virtual {v0, v6, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v0, v5}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    :goto_1
    if-eqz v0, :cond_4

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v1

    invoke-virtual {p2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    :cond_4
    const-string p1, "null cannot be cast to non-null type kotlin.Boolean"

    invoke-static {v7, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/lang/Boolean;

    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const-string p1, "Reflection error"

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v1
.end method

.method private final isDisallowAppsControl(Landroid/content/Context;Landroid/os/UserHandle;)Z
    .locals 0

    const-string p0, "user"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    const-string p1, "null cannot be cast to non-null type android.os.UserManager"

    invoke-static {p0, p1}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Landroid/os/UserManager;

    invoke-virtual {p0, p2}, Landroid/os/UserManager;->getUserRestrictions(Landroid/os/UserHandle;)Landroid/os/Bundle;

    move-result-object p0

    const/4 p1, 0x0

    if-eqz p0, :cond_1

    const-string p2, "no_control_apps"

    invoke-virtual {p0, p2, p1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_0

    const-string p2, "no_uninstall_apps"

    invoke-virtual {p0, p2, p1}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p1, 0x1

    :cond_1
    return p1
.end method

.method private final isSecureFolderExist(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v1, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$isSecureFolderExist$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$isSecureFolderExist$2;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p1}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private final isSignedBySystemSignature(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->systemSignature:Landroid/content/pm/Signature;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "context.packageManager.g\u2026geManager.GET_SIGNATURES)"

    const/16 v3, 0x40

    if-nez v1, :cond_0

    :try_start_1
    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v4, "android"

    invoke-virtual {v1, v4, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object v1, v1, v0

    iput-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->systemSignature:Landroid/content/pm/Signature;

    :cond_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, v3}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    aget-object p1, p1, v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->systemSignature:Landroid/content/pm/Signature;

    invoke-virtual {p1, v1}, Landroid/content/pm/Signature;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Exception occurs in isSignedBySystemSignature. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method private final loadDisableCandidateAppListFromMetaData()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadDisableCandidateAppListFromMetaData$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadDisableCandidateAppListFromMetaData$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final loadEnterprisePolicyBlockUninstallAllowlist()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallAllowlist$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallAllowlist$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final loadEnterprisePolicyBlockUninstallList()Lkotlinx/coroutines/Job;
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->scope:Lkotlinx/coroutines/CoroutineScope;

    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$loadEnterprisePolicyBlockUninstallList$1;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p0

    return-object p0
.end method

.method private final signaturesMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    :try_start_0
    iget-object v1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/content/pm/PackageManager;->checkSignatures(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz p0, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "signaturesMatch:"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_1
    return v0
.end method

.method private final waitLoading(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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

    iget-object v0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->defaultDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    new-instance v1, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$waitLoading$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache$waitLoading$2;-><init>(Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;Lkotlin/coroutines/Continuation;)V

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


# virtual methods
.method public final canDisable(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "device_policy"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Landroid/app/admin/DevicePolicyManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    check-cast v0, Landroid/app/admin/DevicePolicyManager;

    goto :goto_0

    :cond_0
    move-object v0, v2

    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, p2}, Landroid/app/admin/DevicePolicyManager;->semHasActiveAdminForPackage(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->isBlockUninstallAndDisable(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v2, v0

    :cond_2
    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    return v1

    :cond_3
    invoke-virtual {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->canUninstall(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableCandidateItems:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableBlockedItems:Ljava/util/List;

    invoke-interface {p0, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    const/4 v1, 0x1

    :cond_4
    return v1
.end method

.method public final canUninstall(Landroid/content/Context;Ljava/lang/String;Landroid/os/UserHandle;)Z
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "packageName"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v2, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->uninstallBlockedItems:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    :try_start_0
    invoke-direct {p0, p2, p3}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->isBlockUninstallAndDisable(Ljava/lang/String;Landroid/os/UserHandle;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-direct {p0, p1, p3}, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->isDisallowAppsControl(Landroid/content/Context;Landroid/os/UserHandle;)Z

    move-result p1

    if-nez p1, :cond_0

    const/16 p1, 0x2000

    invoke-virtual {v0, p2, p1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget p0, p1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p1, 0x1

    and-int/2addr p0, p1

    if-nez p0, :cond_0

    move v1, p1

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "canUninstall:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return v1
.end method

.method public final getDisableAppCache()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->disableAppCache:Ljava/util/Map;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getUninstallAppCache()Ljava/util/Map;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/DisableCandidateAppCache;->uninstallAppCache:Ljava/util/Map;

    return-object p0
.end method
