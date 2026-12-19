.class public Lcom/android/systemui/plugins/omni/AssistStateManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/media/permission/SafeCloseable;


# static fields
.field public static final INSTANCE:Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/systemui/plugins/omni/MainThreadInitializedObject<",
            "Lcom/android/systemui/plugins/omni/AssistStateManager;",
            ">;"
        }
    .end annotation
.end field

.field private static final KEEP_ALIVE:I = 0x1

.field private static final OMNI_APP_SEARCH_DATABASE:Ljava/lang/String; = "OmniEntryPoint"

.field private static final OMNI_APP_SEARCH_ID:Ljava/lang/String; = "entry_point"

.field private static final OMNI_APP_SEARCH_NAMESPACE:Ljava/lang/String; = "omni"

.field private static final OMNI_APP_SEARCH_PROPERTY:Ljava/lang/String; = "isAvailable"

.field private static final OMNI_PACKAGE:Ljava/lang/String; = "com.google.android.googlequicksearchbox"

.field private static final OMNI_PROPERTY:Ljava/lang/String; = "omni.AWARE"

.field private static final POOL_SIZE:I

.field private static final TAG:Ljava/lang/String; = "AssistStateManager"

.field public static final THREAD_POOL_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mGetByDocumentIdRequest:Landroid/app/appsearch/GetByDocumentIdRequest;

.field private final mGlobalSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Landroid/app/appsearch/GlobalSearchSession;",
            ">;"
        }
    .end annotation
.end field

.field private mIsOmniAvailable:Z

.field private mIsOmniAware:Z

.field private final mObserverCallback:Landroid/app/appsearch/observer/ObserverCallback;

.field private final mOmniPackageReceiver:Lcom/android/systemui/plugins/omni/SimpleBroadcastReceiver;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    new-instance v0, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;

    new-instance v1, Lcom/android/systemui/plugins/omni/b;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcom/android/systemui/plugins/omni/b;-><init>(I)V

    invoke-direct {v0, v1}, Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;-><init>(Lcom/android/systemui/plugins/omni/MainThreadInitializedObject$ObjectProvider;)V

    sput-object v0, Lcom/android/systemui/plugins/omni/AssistStateManager;->INSTANCE:Lcom/android/systemui/plugins/omni/MainThreadInitializedObject;

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    sput v4, Lcom/android/systemui/plugins/omni/AssistStateManager;->POOL_SIZE:I

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    const-wide/16 v5, 0x1

    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v8}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    move-object v2, v0

    move v3, v4

    invoke-direct/range {v2 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    sput-object v0, Lcom/android/systemui/plugins/omni/AssistStateManager;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mGlobalSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    const-string v1, "omni"

    invoke-direct {v0, v1}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;-><init>(Ljava/lang/String;)V

    const-string v1, "entry_point"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->addIds([Ljava/lang/String;)Landroid/app/appsearch/GetByDocumentIdRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/appsearch/GetByDocumentIdRequest$Builder;->build()Landroid/app/appsearch/GetByDocumentIdRequest;

    move-result-object v0

    iput-object v0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mGetByDocumentIdRequest:Landroid/app/appsearch/GetByDocumentIdRequest;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAvailable:Z

    iput-boolean v0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAware:Z

    new-instance v1, Lcom/android/systemui/plugins/omni/SimpleBroadcastReceiver;

    new-instance v2, Lcom/android/systemui/plugins/omni/a;

    invoke-direct {v2, p0, v0}, Lcom/android/systemui/plugins/omni/a;-><init>(Lcom/android/systemui/plugins/omni/AssistStateManager;I)V

    invoke-direct {v1, v2}, Lcom/android/systemui/plugins/omni/SimpleBroadcastReceiver;-><init>(Ljava/util/function/Consumer;)V

    iput-object v1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mOmniPackageReceiver:Lcom/android/systemui/plugins/omni/SimpleBroadcastReceiver;

    iput-object p1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mContext:Landroid/content/Context;

    new-instance v0, Lcom/android/systemui/plugins/omni/AssistStateManager$1;

    invoke-direct {v0, p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager$1;-><init>(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mObserverCallback:Landroid/app/appsearch/observer/ObserverCallback;

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->initGlobalSearchSession(Landroid/content/Context;)V

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->updateIsOmniAvailableFromAppSearch(Landroid/content/Context;)V

    invoke-direct {p0}, Lcom/android/systemui/plugins/omni/AssistStateManager;->requestUpdateIsOmniAware()V

    const-string p0, "android.intent.action.PACKAGE_CHANGED"

    const-string v0, "android.intent.action.PACKAGE_REMOVED"

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    filled-new-array {v2, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.google.android.googlequicksearchbox"

    invoke-virtual {v1, p1, v0, p0}, Lcom/android/systemui/plugins/omni/SimpleBroadcastReceiver;->registerPkgActions(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic a(Ljava/lang/Throwable;)Ljava/lang/Void;
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/plugins/omni/AssistStateManager;->lambda$updateIsOmniAvailableFromAppSearch$5(Ljava/lang/Throwable;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic b(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/app/appsearch/GlobalSearchSession;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->lambda$close$1(Landroid/app/appsearch/GlobalSearchSession;)V

    return-void
.end method

.method public static synthetic c(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/app/appsearch/GlobalSearchSession;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->lambda$updateIsOmniAvailableFromAppSearch$4(Landroid/app/appsearch/GlobalSearchSession;)V

    return-void
.end method

.method public static synthetic d(Lcom/android/systemui/plugins/omni/AssistStateManager;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/plugins/omni/AssistStateManager;->lambda$requestUpdateIsOmniAware$3()V

    return-void
.end method

.method public static synthetic e(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/app/appsearch/AppSearchResult;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->lambda$initGlobalSearchSession$2(Landroid/app/appsearch/AppSearchResult;)V

    return-void
.end method

.method public static synthetic f(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->lambda$new$0(Landroid/content/Intent;)V

    return-void
.end method

.method public static synthetic g(Landroid/content/Context;)Lcom/android/systemui/plugins/omni/AssistStateManager;
    .locals 1

    new-instance v0, Lcom/android/systemui/plugins/omni/AssistStateManager;

    invoke-direct {v0, p0}, Lcom/android/systemui/plugins/omni/AssistStateManager;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static bridge synthetic h(Lcom/android/systemui/plugins/omni/AssistStateManager;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAvailable:Z

    return p0
.end method

.method public static bridge synthetic i(Lcom/android/systemui/plugins/omni/AssistStateManager;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAvailable:Z

    return-void
.end method

.method private initGlobalSearchSession(Landroid/content/Context;)V
    .locals 3

    const-class v0, Landroid/app/appsearch/AppSearchManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/appsearch/AppSearchManager;

    new-instance v0, Lt2/c;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lt2/c;-><init>(I)V

    new-instance v1, Lcom/android/systemui/plugins/omni/a;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/android/systemui/plugins/omni/a;-><init>(Lcom/android/systemui/plugins/omni/AssistStateManager;I)V

    invoke-virtual {p1, v0, v1}, Landroid/app/appsearch/AppSearchManager;->createGlobalSearchSession(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V

    return-void
.end method

.method public static bridge synthetic j(Lcom/android/systemui/plugins/omni/AssistStateManager;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->updateIsOmniAvailableFromAppSearch(Landroid/content/Context;)V

    return-void
.end method

.method private synthetic lambda$close$1(Landroid/app/appsearch/GlobalSearchSession;)V
    .locals 1

    :try_start_0
    const-string v0, "com.google.android.googlequicksearchbox"

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mObserverCallback:Landroid/app/appsearch/observer/ObserverCallback;

    invoke-virtual {p1, v0, p0}, Landroid/app/appsearch/GlobalSearchSession;->unregisterObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverCallback;)V
    :try_end_0
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    invoke-virtual {p1}, Landroid/app/appsearch/GlobalSearchSession;->close()V

    return-void
.end method

.method private synthetic lambda$initGlobalSearchSession$2(Landroid/app/appsearch/AppSearchResult;)V
    .locals 2

    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->isSuccess()Z

    move-result v0

    const-string v1, "AssistStateManager"

    if-eqz v0, :cond_0

    const-string v0, "GlobalSearchSession success"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getResultValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/appsearch/GlobalSearchSession;

    invoke-direct {p0, p1}, Lcom/android/systemui/plugins/omni/AssistStateManager;->registerSearchSessionObserver(Landroid/app/appsearch/GlobalSearchSession;)V

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mGlobalSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const-string v0, "GlobalSearchSession failed"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mGlobalSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Landroid/app/appsearch/exceptions/AppSearchException;

    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getResultCode()I

    move-result v1

    invoke-virtual {p1}, Landroid/app/appsearch/AppSearchResult;->getErrorMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Landroid/app/appsearch/exceptions/AppSearchException;-><init>(ILjava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->completeExceptionally(Ljava/lang/Throwable;)Z

    :goto_0
    return-void
.end method

.method private synthetic lambda$new$0(Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/systemui/plugins/omni/AssistStateManager;->requestUpdateIsOmniAware()V

    return-void
.end method

.method private synthetic lambda$requestUpdateIsOmniAware$3()V
    .locals 5

    const-string v0, "AssistStateManager"

    const-string v1, "mIsOmniAware <- "

    :try_start_0
    iget-object v2, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v3, "omni.AWARE"

    const-string v4, "com.google.android.googlequicksearchbox"

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getProperty(Ljava/lang/String;Ljava/lang/String;)Landroid/content/pm/PackageManager$Property;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager$Property;->getBoolean()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAware:Z

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAware:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAware:Z

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mIsOmniAware failed <- "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAware:Z

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method private synthetic lambda$updateIsOmniAvailableFromAppSearch$4(Landroid/app/appsearch/GlobalSearchSession;)V
    .locals 6

    const-string v1, "com.google.android.googlequicksearchbox"

    const-string v2, "OmniEntryPoint"

    iget-object v3, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mGetByDocumentIdRequest:Landroid/app/appsearch/GetByDocumentIdRequest;

    new-instance v4, Lt2/c;

    const/4 v0, 0x4

    invoke-direct {v4, v0}, Lt2/c;-><init>(I)V

    new-instance v5, Lcom/android/systemui/plugins/omni/AssistStateManager$2;

    invoke-direct {v5, p0}, Lcom/android/systemui/plugins/omni/AssistStateManager$2;-><init>(Lcom/android/systemui/plugins/omni/AssistStateManager;)V

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/app/appsearch/GlobalSearchSession;->getByDocumentId(Ljava/lang/String;Ljava/lang/String;Landroid/app/appsearch/GetByDocumentIdRequest;Ljava/util/concurrent/Executor;Landroid/app/appsearch/BatchResultCallback;)V

    return-void
.end method

.method private static synthetic lambda$updateIsOmniAvailableFromAppSearch$5(Ljava/lang/Throwable;)Ljava/lang/Void;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method private registerSearchSessionObserver(Landroid/app/appsearch/GlobalSearchSession;)V
    .locals 4

    new-instance v0, Landroid/app/appsearch/observer/ObserverSpec$Builder;

    invoke-direct {v0}, Landroid/app/appsearch/observer/ObserverSpec$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/app/appsearch/observer/ObserverSpec$Builder;->build()Landroid/app/appsearch/observer/ObserverSpec;

    move-result-object v0

    :try_start_0
    const-string v1, "com.google.android.googlequicksearchbox"

    new-instance v2, Lt2/c;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Lt2/c;-><init>(I)V

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mObserverCallback:Landroid/app/appsearch/observer/ObserverCallback;

    invoke-virtual {p1, v1, v0, v2, p0}, Landroid/app/appsearch/GlobalSearchSession;->registerObserverCallback(Ljava/lang/String;Landroid/app/appsearch/observer/ObserverSpec;Ljava/util/concurrent/Executor;Landroid/app/appsearch/observer/ObserverCallback;)V
    :try_end_0
    .catch Landroid/app/appsearch/exceptions/AppSearchException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private requestUpdateIsOmniAware()V
    .locals 3

    const-string v0, "AssistStateManager"

    const-string v1, "requestUpdateIsOmniAware"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/android/systemui/plugins/omni/AssistStateManager;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Landroidx/activity/b;

    const/4 v2, 0x7

    invoke-direct {v1, v2, p0}, Landroidx/activity/b;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateIsOmniAvailableFromAppSearch(Landroid/content/Context;)V
    .locals 2

    const-string p1, "AssistStateManager"

    const-string v0, "updateIsOmniAvailableFromAppSearch"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mGlobalSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    new-instance v0, Lcom/android/systemui/plugins/omni/a;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Lcom/android/systemui/plugins/omni/a;-><init>(Lcom/android/systemui/plugins/omni/AssistStateManager;I)V

    new-instance p0, Lt2/c;

    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lt2/c;-><init>(I)V

    invoke-virtual {p1, v0, p0}, Ljava/util/concurrent/CompletableFuture;->thenAcceptAsync(Ljava/util/function/Consumer;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    new-instance p1, Lcom/android/systemui/plugins/omni/c;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/android/systemui/plugins/omni/c;-><init>(I)V

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 3

    iget-object v0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mGlobalSearchSessionFuture:Ljava/util/concurrent/CompletableFuture;

    new-instance v1, Lcom/android/systemui/plugins/omni/a;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Lcom/android/systemui/plugins/omni/a;-><init>(Lcom/android/systemui/plugins/omni/AssistStateManager;I)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->thenAcceptAsync(Ljava/util/function/Consumer;)Ljava/util/concurrent/CompletableFuture;

    iget-object v0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mOmniPackageReceiver:Lcom/android/systemui/plugins/omni/SimpleBroadcastReceiver;

    iget-object p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p0}, Lcom/android/systemui/plugins/omni/SimpleBroadcastReceiver;->unregisterReceiverSafely(Landroid/content/Context;)V

    return-void
.end method

.method public isOmniAvailable()Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "isOmniAvailable mIsOmniAware:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAware:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIsOmniAvailable:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAvailable:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AssistStateManager"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean p0, p0, Lcom/android/systemui/plugins/omni/AssistStateManager;->mIsOmniAware:Z

    return p0
.end method
