.class public final Lcom/honeyspace/common/utils/OverlayAppsHelper;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    }
.end annotation


# static fields
.field private static final APPS_EDGE_AUTHORITY:Ljava/lang/String; = "com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"

.field public static final DATA_CANCEL_TO_LOAD:Ljava/lang/String; = "cancelToLoad"

.field public static final DATA_FROM_MW:Ljava/lang/String; = "fromMw"

.field public static final DATA_FROM_PANEL:Ljava/lang/String; = "fromPanel"

.field public static final DATA_FROM_RECENT:Ljava/lang/String; = "fromRecent"

.field public static final DATA_FROM_TASKBAR:Ljava/lang/String; = "fromTaskBar"

.field public static final DATA_HIDE_BY_TOGGLE:Ljava/lang/String; = "hideByToggle"

.field public static final DATA_RELOAD:Ljava/lang/String; = "reload"

.field public static final DATA_RESET_SEARCH:Ljava/lang/String; = "resetSearch"

.field public static final DATA_SEARCH:Ljava/lang/String; = "search"

.field public static final EXECUTE_TYPE_APP:I = 0x1

.field public static final EXECUTE_TYPE_APP_IN_FOLDER:I = 0x2

.field public static final EXECUTE_TYPE_APP_IN_SEARCH_RESULT:I = 0x3

.field private static final EXTRA_BUTTON_POS:Ljava/lang/String; = "buttonPos"

.field private static final EXTRA_BUTTON_SIZE:Ljava/lang/String; = "buttonSize"

.field public static final EXTRA_LAUNCH_TASK_ID:Ljava/lang/String; = "launchTaskId"

.field private static final EXTRA_MODE:Ljava/lang/String; = "mode"

.field public static final FROM_MW:I = 0x3

.field public static final FROM_PANEL:I = 0x1

.field public static final FROM_RECENT:I = 0x2

.field public static final FROM_TASKBAR:I = 0x0

.field public static final INIT_MODE:I = -0x1

.field public static final INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

.field private static final METHOD_LOGGING_OPEN_ALL_APPS:Ljava/lang/String; = "loggingAllApps"

.field private static final SERVICE_OVERLAY_APPS:Ljava/lang/String; = "com.sec.android.app.launcher.overlayapps.OverlayAppsService"

.field public static final TYPE_EDGE_OVERLAY:I = 0x8b2

.field private static final appExecuteNotifyFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation
.end field

.field private static final appExecuteRequestFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/f;",
            ">;"
        }
    .end annotation
.end field

.field private static focusedTaskId:I

.field private static fromMode:I

.field private static fromModeForSaLogging:I

.field private static final sendSaLoggingFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;",
            ">;"
        }
    .end annotation
.end field

.field private static final syncFolderUnlockFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;-><init>()V

    sput-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    const-string v0, "OverlayAppsHelper"

    sput-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->tag:Ljava/lang/String;

    const/4 v0, -0x1

    sput v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    sput v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->focusedTaskId:I

    sput v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-static {v0, v0, v1, v2, v1}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    sput-object v3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->appExecuteRequestFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v0, v0, v1, v2, v1}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    sput-object v3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->appExecuteNotifyFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v0, v0, v1, v2, v1}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v3

    sput-object v3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->sendSaLoggingFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-static {v0, v0, v1, v2, v1}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->syncFolderUnlockFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final synthetic access$getSaLoggingForTapFolder(Lcom/honeyspace/common/utils/OverlayAppsHelper;)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getSaLoggingForTapFolder()Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSaLoggingInfoForAppExecution(Lcom/honeyspace/common/utils/OverlayAppsHelper;Lcom/honeyspace/sdk/source/entity/AppItem;I)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getSaLoggingInfoForAppExecution(Lcom/honeyspace/sdk/source/entity/AppItem;I)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSaLoggingInfoForDragAndDrop(Lcom/honeyspace/common/utils/OverlayAppsHelper;Lcom/honeyspace/sdk/source/entity/AppItem;I)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getSaLoggingInfoForDragAndDrop(Lcom/honeyspace/sdk/source/entity/AppItem;I)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSaLoggingInfoForTapSearchBar(Lcom/honeyspace/common/utils/OverlayAppsHelper;)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getSaLoggingInfoForTapSearchBar()Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getScreenId(Lcom/honeyspace/common/utils/OverlayAppsHelper;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getScreenId()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final addAppExecutionInfo(Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;Lcom/honeyspace/sdk/source/entity/AppItem;I)V
    .locals 0

    invoke-direct {p0, p3}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getDetailForSaLogging(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->setStringValue(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->getDimension()Ljava/util/Map;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-direct {p1, p2, p3}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getPackageNameForSaLogging(Lcom/honeyspace/sdk/source/entity/AppItem;I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "PackageName"

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private final executeApp(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 5

    sget v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x10000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v3

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    if-nez v0, :cond_1

    sget-object v3, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    sget v4, Lcom/honeyspace/common/utils/OverlayAppsHelper;->focusedTaskId:I

    invoke-virtual {v3, v2, v4, v1}, Lcom/honeyspace/common/utils/SemWrapper;->semSetLaunchOverTargetTask(Landroid/content/Intent;IZ)V

    :cond_1
    invoke-direct {p0, p1, p2, v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->makeActivityOptionsForStartActivity(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/AppItem;Z)Landroid/app/ActivityOptions;

    move-result-object v0

    :try_start_0
    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v3

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p2

    invoke-virtual {p1, v2, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;Landroid/os/Bundle;)V

    goto :goto_1

    :cond_2
    new-instance v1, Lcom/honeyspace/common/reflection/ContextReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ContextReflection;-><init>()V

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object p2

    invoke-virtual {v1, p1, v2, v0, p2}, Lcom/honeyspace/common/reflection/ContextReflection;->startActivityAsUser(Ljava/lang/Object;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "executeApp "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method private final executeAppViaEdge(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/AppItem;)V
    .locals 6

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$executeAppViaEdge$1;

    const/4 p0, 0x0

    invoke-direct {v3, p1, p2, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$executeAppViaEdge$1;-><init>(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final getButtonPosition(Landroid/view/View;)[I
    .locals 0

    const/4 p0, 0x2

    new-array p0, p0, [I

    invoke-virtual {p1, p0}, Landroid/view/View;->getLocationOnScreen([I)V

    return-object p0
.end method

.method private final getButtonSize(Landroid/view/View;)[I
    .locals 2

    const/4 p0, 0x2

    new-array p0, p0, [I

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    const/4 v1, 0x0

    aput v0, p0, v1

    const/4 v0, 0x1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    aput p1, p0, v0

    return-object p0
.end method

.method private final getDetailForSaLogging(I)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x1

    if-eq p1, p0, :cond_1

    const/4 p0, 0x2

    if-eq p1, p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    const-string p0, "2"

    goto :goto_0

    :cond_1
    const-string p0, "1"

    :goto_0
    return-object p0
.end method

.method private final getEventIdForAppExecution(I)Ljava/lang/String;
    .locals 2

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    const/4 v0, 0x3

    if-eqz p0, :cond_5

    const/4 v1, 0x1

    if-eq p0, v1, :cond_3

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    if-ne p1, v0, :cond_0

    const-string p0, "2072"

    goto :goto_0

    :cond_0
    const-string p0, "2069"

    goto :goto_0

    :cond_1
    if-ne p1, v0, :cond_2

    const-string p0, "2068"

    goto :goto_0

    :cond_2
    const-string p0, "2065"

    goto :goto_0

    :cond_3
    if-ne p1, v0, :cond_4

    const-string p0, "2064"

    goto :goto_0

    :cond_4
    const-string p0, "2061"

    goto :goto_0

    :cond_5
    if-ne p1, v0, :cond_6

    const-string p0, "9134"

    goto :goto_0

    :cond_6
    const-string p0, "9131"

    :goto_0
    return-object p0
.end method

.method private final getEventIdForDragAndDrop()Ljava/lang/String;
    .locals 1

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const-string p0, "2070"

    goto :goto_0

    :cond_0
    const-string p0, "2066"

    goto :goto_0

    :cond_1
    const-string p0, "2062"

    goto :goto_0

    :cond_2
    const-string p0, "9132"

    :goto_0
    return-object p0
.end method

.method private final getEventIdForTapSearchBar()Ljava/lang/String;
    .locals 1

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const-string p0, "2071"

    goto :goto_0

    :cond_0
    const-string p0, "2067"

    goto :goto_0

    :cond_1
    const-string p0, "2063"

    goto :goto_0

    :cond_2
    const-string p0, "9133"

    :goto_0
    return-object p0
.end method

.method private final getPackageNameForSaLogging(Lcom/honeyspace/sdk/source/entity/AppItem;I)Ljava/lang/String;
    .locals 0

    const/4 p0, 0x2

    if-ne p2, p0, :cond_0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "_Folder"

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private final getSaLoggingForTapFolder()Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 9

    new-instance p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/f;)V

    const-string v0, "9135"

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->setEventId(Ljava/lang/String;)V

    return-object p0
.end method

.method private final getSaLoggingInfoForAppExecution(Lcom/honeyspace/sdk/source/entity/AppItem;I)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 9

    new-instance p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/f;)V

    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-direct {v0, p2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getEventIdForAppExecution(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->setEventId(Ljava/lang/String;)V

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->addAppExecutionInfo(Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    return-object p0
.end method

.method private final getSaLoggingInfoForDragAndDrop(Lcom/honeyspace/sdk/source/entity/AppItem;I)Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 9

    new-instance p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/f;)V

    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getEventIdForDragAndDrop()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->setEventId(Ljava/lang/String;)V

    invoke-direct {v0, p0, p1, p2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->addAppExecutionInfo(Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    return-object p0
.end method

.method private final getSaLoggingInfoForTapSearchBar()Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;
    .locals 9

    new-instance p0, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x1f

    const/4 v8, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;-><init>(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;ILkotlin/jvm/internal/f;)V

    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-direct {v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getEventIdForTapSearchBar()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;->setEventId(Ljava/lang/String;)V

    return-object p0
.end method

.method private final getScreenId()Ljava/lang/String;
    .locals 1

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v0, 0x2

    if-eq p0, v0, :cond_0

    const-string p0, "208"

    goto :goto_0

    :cond_0
    const-string p0, "207"

    goto :goto_0

    :cond_1
    const-string p0, "209"

    goto :goto_0

    :cond_2
    const-string p0, "910"

    :goto_0
    return-object p0
.end method

.method private final isSaLoggingNeeded()Z
    .locals 2

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1

    const/4 v1, 0x2

    if-eq p0, v1, :cond_1

    const/4 v1, 0x3

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method

.method private final makeActivityOptionsForStartActivity(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/AppItem;Z)Landroid/app/ActivityOptions;
    .locals 1

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p0

    const-string v0, "makeBasic()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    if-eqz p3, :cond_0

    sget-object p1, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p2

    invoke-virtual {p1, p3, p2}, Lcom/honeyspace/common/utils/TaskStateChecker;->isShowingComponent(Landroid/content/ComponentName;I)Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {p1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setResumedAffordanceAnimation(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    sget-object p3, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {p3, p1, v0}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isMultiInstanceComponent(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {p1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    const/4 p2, 0x1

    invoke-virtual {p1, p0, p2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setStartedFromWindowTypeLauncher(Ljava/lang/Object;Z)V

    goto :goto_0

    :cond_1
    sget-object p1, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p3

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p3

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p2

    invoke-virtual {p1, p3, p2}, Lcom/honeyspace/common/utils/TaskStateChecker;->isShowingComponent(Landroid/content/ComponentName;I)Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {p1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {p1, p0}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setResumedAffordanceAnimation(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    return-object p0
.end method

.method private final notifyAppExecution()V
    .locals 6

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyAppExecution$1;

    const/4 p0, 0x0

    invoke-direct {v3, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyAppExecution$1;-><init>(Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final sendSaLoggingForAppExecution(Lcom/honeyspace/sdk/source/entity/AppItem;I)V
    .locals 6

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForAppExecution$1;

    const/4 p0, 0x0

    invoke-direct {v3, p1, p2, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForAppExecution$1;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final sendSaLoggingForOpenAllApps(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v1, "content://com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    const-string v2, "loggingAllApps"

    sget v3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/content/ContentResolver;->call(Landroid/net/Uri;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-static {p0, p1, v1, v2, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo$default(Lcom/honeyspace/common/log/LogTag;Ljava/lang/Throwable;ZILjava/lang/Object;)V

    :goto_0
    return-void
.end method

.method public static synthetic show$default(Lcom/honeyspace/common/utils/OverlayAppsHelper;Landroid/content/Context;Landroid/view/View;[IIIILjava/lang/Object;)V
    .locals 6

    and-int/lit8 p7, p6, 0x4

    if-eqz p7, :cond_0

    const/4 p3, 0x2

    new-array p3, p3, [I

    :cond_0
    move-object v3, p3

    and-int/lit8 p3, p6, 0x10

    if-eqz p3, :cond_1

    const/4 p5, -0x1

    :cond_1
    move v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->show(Landroid/content/Context;Landroid/view/View;[III)V

    return-void
.end method


# virtual methods
.method public final clearOverlayAppsInfo()V
    .locals 0

    const/4 p0, -0x1

    sput p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    sput p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->focusedTaskId:I

    return-void
.end method

.method public final executeAppItem(Landroid/content/Context;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/AppItem;I)V
    .locals 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItem"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    sget v1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "execute app from OverlayApps "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " mode = "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p2, p3}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->executeAppViaEdge(Landroid/view/View;Lcom/honeyspace/sdk/source/entity/AppItem;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p3}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->executeApp(Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/AppItem;)V

    :goto_0
    invoke-direct {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyAppExecution()V

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->clearOverlayAppsInfo()V

    invoke-direct {p0, p3, p4}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->sendSaLoggingForAppExecution(Lcom/honeyspace/sdk/source/entity/AppItem;I)V

    return-void
.end method

.method public final executePairAppsItem(Lum/e;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/PairAppsItem;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/e;",
            "Landroid/view/View;",
            "Lcom/honeyspace/sdk/source/entity/PairAppsItem;",
            ")V"
        }
    .end annotation

    const-string v0, "executePairApps"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItem"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "execute pair apps from OverlayApps"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "view.context"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, p3, p2}, Lum/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyAppExecution()V

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->clearOverlayAppsInfo()V

    return-void
.end method

.method public final executeShortcutItem(Lum/f;Landroid/view/View;Lcom/honeyspace/sdk/source/entity/ShortcutItem;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lum/f;",
            "Landroid/view/View;",
            "Lcom/honeyspace/sdk/source/entity/ShortcutItem;",
            "I)V"
        }
    .end annotation

    const-string v0, "executeShortcutApps"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appItem"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "execute shortcut item from OverlayApps"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-interface {p1, p2, p3, p4}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyAppExecution()V

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->clearOverlayAppsInfo()V

    return-void
.end method

.method public final getAppExecuteNotifyFlow()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->appExecuteNotifyFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getAppExecuteRequestFlow()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lmm/f;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->appExecuteRequestFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getMode()I
    .locals 0

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    return p0
.end method

.method public final getSendSaLoggingFlow()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Lcom/honeyspace/common/utils/OverlayAppsHelper$SaLoggingInfo;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->sendSaLoggingFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final getSyncFolderUnlockFlow()Lkotlinx/coroutines/flow/MutableSharedFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/MutableSharedFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->syncFolderUnlockFlow:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final notifyCloseOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V
    .locals 6

    const-string p0, "scope"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "honeySharedData"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyCloseOverlayApps$1;

    const/4 p0, 0x0

    invoke-direct {v3, p2, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyCloseOverlayApps$1;-><init>(Lcom/honeyspace/sdk/HoneySharedData;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final notifyFolderUnlock(I)V
    .locals 6

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDER_LOCK()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyFolderUnlock$1;

    const/4 p0, 0x0

    invoke-direct {v3, p1, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyFolderUnlock$1;-><init>(ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final notifyVisibleOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;I)V
    .locals 6

    const-string p0, "scope"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "honeySharedData"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyVisibleOverlayApps$1;

    const/4 p0, 0x0

    invoke-direct {v3, p2, p3, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$notifyVisibleOverlayApps$1;-><init>(Lcom/honeyspace/sdk/HoneySharedData;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final putExtraForDnDSaLogging(Landroid/content/Intent;)V
    .locals 1

    const-string p0, "intent"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, "appsedge"

    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/IntentExtensionKt;->putExtraForDnDSaLogging(Landroid/content/Intent;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p0, "taskbar"

    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/IntentExtensionKt;->putExtraForDnDSaLogging(Landroid/content/Intent;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final sendSaLoggingForDragAndDrop(Lcom/honeyspace/sdk/source/entity/AppItem;I)V
    .locals 6

    const-string p0, "appItem"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForDragAndDrop$1;

    const/4 p0, 0x0

    invoke-direct {v3, p1, p2, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForDragAndDrop$1;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;ILkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final sendSaLoggingForTapFolder()V
    .locals 6

    sget p0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    if-eqz p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForTapFolder$1;

    const/4 p0, 0x0

    invoke-direct {v3, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForTapFolder$1;-><init>(Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final sendSaLoggingForTapSearchBar()V
    .locals 6

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForTapSearchBar$1;

    const/4 p0, 0x0

    invoke-direct {v3, p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper$sendSaLoggingForTapSearchBar$1;-><init>(Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setModeForSaLogging(I)V
    .locals 0

    sput p1, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    return-void
.end method

.method public final setUpOverlayAppsInfo(Landroid/content/Context;II)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sput p2, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    sput p3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->focusedTaskId:I

    invoke-direct {p0}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->isSaLoggingNeeded()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->sendSaLoggingForOpenAllApps(Landroid/content/Context;)V

    :cond_0
    return-void
.end method

.method public final show(Landroid/content/Context;Landroid/view/View;[III)V
    .locals 5

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "view"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "buttonPosition"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "[HS] OpenOverlayApps"

    if-eqz v0, :cond_0

    invoke-static {v2, v1}, Landroid/os/Trace;->beginAsyncSection(Ljava/lang/String;I)V

    :cond_0
    sput p4, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    sput p4, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromModeForSaLogging:I

    sput p5, Lcom/honeyspace/common/utils/OverlayAppsHelper;->focusedTaskId:I

    new-instance p5, Landroid/content/Intent;

    invoke-direct {p5}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v3, "com.sec.android.app.launcher.overlayapps.OverlayAppsService"

    invoke-virtual {p5, v0, v3}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->fromMode:I

    const/4 v3, 0x1

    const-string v4, "buttonPos"

    if-ne v0, v3, :cond_1

    invoke-virtual {p5, v4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    goto :goto_0

    :cond_1
    sget-object p3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-direct {p3, p2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getButtonPosition(Landroid/view/View;)[I

    move-result-object p3

    invoke-virtual {p5, v4, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    :goto_0
    const-string p3, "launchTaskId"

    sget v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->focusedTaskId:I

    invoke-virtual {p5, p3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    sget-object p3, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-direct {p3, p2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->getButtonSize(Landroid/view/View;)[I

    move-result-object p2

    const-string p3, "buttonSize"

    invoke-virtual {p5, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    const-string p2, "mode"

    invoke-virtual {p5, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :try_start_0
    invoke-virtual {p1, p5}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    sget-object p2, Lcom/honeyspace/common/utils/DeviceType;->Companion:Lcom/honeyspace/common/utils/DeviceType$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/DeviceType$Companion;->getIS_DEBUG_DEVICE()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {v2, v1}, Landroid/os/Trace;->endAsyncSection(Ljava/lang/String;I)V

    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "failed to startService() "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public final showToastInKeyGuardState(Landroid/content/Context;)V
    .locals 4

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget p0, Lcom/honeyspace/common/R$string;->not_support_multiwindow:I

    invoke-virtual {p1, p0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, "context.getString(R.stri\u2026.not_support_multiwindow)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    sget v2, Lcom/honeyspace/common/R$string;->lockscreen:I

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    invoke-static {p0, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "format(format, *args)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, p0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method
