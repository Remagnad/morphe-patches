.class public final Lcom/honeyspace/ui/common/model/WorkProfileStringCache;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/model/WorkProfileStringCache$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final ALL_APPS_PERSONAL_TAB:Ljava/lang/String; = "Launcher.ALL_APPS_PERSONAL_TAB"

.field private static final ALL_APPS_PERSONAL_TAB_ACCESSIBILITY:Ljava/lang/String; = "Launcher.ALL_APPS_PERSONAL_TAB_ACCESSIBILITY"

.field private static final ALL_APPS_WORK_TAB:Ljava/lang/String; = "Launcher.ALL_APPS_WORK_TAB"

.field private static final ALL_APPS_WORK_TAB_ACCESSIBILITY:Ljava/lang/String; = "Launcher.ALL_APPS_WORK_TAB_ACCESSIBILITY"

.field public static final Companion:Lcom/honeyspace/ui/common/model/WorkProfileStringCache$Companion;

.field private static final DISABLED_BY_ADMIN_MESSAGE:Ljava/lang/String; = "Launcher.DISABLED_BY_ADMIN_MESSAGE"

.field private static final PREFIX:Ljava/lang/String; = "Launcher."

.field private static final WIDGETS_PERSONAL_TAB:Ljava/lang/String; = "Launcher.WIDGETS_PERSONAL_TAB"

.field private static final WIDGETS_WORK_TAB:Ljava/lang/String; = "Launcher.WIDGETS_WORK_TAB"

.field public static final WORK_FOLDER_NAME:Ljava/lang/String; = "Launcher.WORK_FOLDER_NAME"

.field private static final WORK_PROFILE_EDU:Ljava/lang/String; = "Launcher.WORK_PROFILE_EDU"

.field private static final WORK_PROFILE_EDU_ACCEPT:Ljava/lang/String; = "Launcher.WORK_PROFILE_EDU_ACCEPT"

.field private static final WORK_PROFILE_ENABLE_BUTTON:Ljava/lang/String; = "Launcher.WORK_PROFILE_ENABLE_BUTTON"

.field private static final WORK_PROFILE_FOLDER_EDU:Ljava/lang/String; = "Launcher.WORK_PROFILE_FOLDER_EDU"

.field private static final WORK_PROFILE_PAUSED_DESCRIPTION:Ljava/lang/String; = "Launcher.WORK_PROFILE_PAUSED_DESCRIPTION"

.field private static final WORK_PROFILE_PAUSED_TITLE:Ljava/lang/String; = "Launcher.WORK_PROFILE_PAUSED_TITLE"

.field private static final WORK_PROFILE_PAUSE_BUTTON:Ljava/lang/String; = "Launcher.WORK_PROFILE_PAUSE_BUTTON"


# instance fields
.field private allAppsPersonalTab:Ljava/lang/String;

.field private allAppsPersonalTabAccessibility:Ljava/lang/String;

.field private allAppsWorkTab:Ljava/lang/String;

.field private allAppsWorkTabAccessibility:Ljava/lang/String;

.field private final applicationScope:Lkotlinx/coroutines/CoroutineScope;

.field private final context:Landroid/content/Context;

.field private disabledByAdminMessage:Ljava/lang/String;

.field private widgetsPersonalTab:Ljava/lang/String;

.field private widgetsWorkTab:Ljava/lang/String;

.field private workFolderName:Ljava/lang/String;

.field private workProfileEdu:Ljava/lang/String;

.field private workProfileEduAccept:Ljava/lang/String;

.field private workProfileEnableButton:Ljava/lang/String;

.field private workProfileFolderEdu:Ljava/lang/String;

.field private workProfilePauseButton:Ljava/lang/String;

.field private workProfilePausedDescription:Ljava/lang/String;

.field private workProfilePausedTitle:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->Companion:Lcom/honeyspace/ui/common/model/WorkProfileStringCache$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/common/utils/BroadcastDispatcher;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadcastDispatcher"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->loadString()V

    const-string p1, "android.app.action.DEVICE_POLICY_RESOURCE_UPDATED"

    const-string v0, "android.intent.action.LOCALE_CHANGED"

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Lcom/honeyspace/common/utils/BroadcastDispatcher;->invoke([Ljava/lang/String;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p1

    new-instance p3, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$1;

    const/4 v0, 0x0

    invoke-direct {p3, p0, v0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$1;-><init>(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Lkotlin/coroutines/Continuation;)V

    invoke-static {p1, p3}, Lkotlinx/coroutines/flow/FlowKt;->onEach(Lkotlinx/coroutines/flow/Flow;Lum/e;)Lkotlinx/coroutines/flow/Flow;

    move-result-object p0

    invoke-static {p0, p2}, Lkotlinx/coroutines/flow/FlowKt;->launchIn(Lkotlinx/coroutines/flow/Flow;Lkotlinx/coroutines/CoroutineScope;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static synthetic a(Landroid/content/Context;I)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getEnterpriseString$lambda$0(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$getEnterpriseString(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->getEnterpriseString(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private final getEnterpriseString(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    const-class p0, Landroid/app/admin/DevicePolicyManager;

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/admin/DevicePolicyManager;

    new-instance v0, Lcom/honeyspace/ui/common/model/a;

    invoke-direct {v0, p1, p3}, Lcom/honeyspace/ui/common/model/a;-><init>(Landroid/content/Context;I)V

    invoke-static {p0, p2, v0}, Lcom/android/systemui/shared/launcher/DevicePolicyManagerCompat;->getString(Landroid/app/admin/DevicePolicyManager;Ljava/lang/String;Ljava/util/function/Supplier;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static final getEnterpriseString$lambda$0(Landroid/content/Context;I)Ljava/lang/String;
    .locals 1

    const-string v0, "$context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final getAllAppsPersonalTab()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsPersonalTab:Ljava/lang/String;

    return-object p0
.end method

.method public final getAllAppsPersonalTabAccessibility()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsPersonalTabAccessibility:Ljava/lang/String;

    return-object p0
.end method

.method public final getAllAppsWorkTab()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsWorkTab:Ljava/lang/String;

    return-object p0
.end method

.method public final getAllAppsWorkTabAccessibility()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsWorkTabAccessibility:Ljava/lang/String;

    return-object p0
.end method

.method public final getDisabledByAdminMessage()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->disabledByAdminMessage:Ljava/lang/String;

    return-object p0
.end method

.method public final getSupportKnox()Z
    .locals 1

    invoke-static {}, Lcom/samsung/android/knox/EnterpriseDeviceManager;->getAPILevel()I

    move-result p0

    const/4 v0, 0x6

    if-lt p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final getWidgetsPersonalTab()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->widgetsPersonalTab:Ljava/lang/String;

    return-object p0
.end method

.method public final getWidgetsWorkTab()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->widgetsWorkTab:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkFolderName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workFolderName:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkProfileEdu()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileEdu:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkProfileEduAccept()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileEduAccept:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkProfileEnableButton()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileEnableButton:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkProfileFolderEdu()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileFolderEdu:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkProfilePauseButton()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfilePauseButton:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkProfilePausedDescription()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfilePausedDescription:Ljava/lang/String;

    return-object p0
.end method

.method public final getWorkProfilePausedTitle()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfilePausedTitle:Ljava/lang/String;

    return-object p0
.end method

.method public final loadString()V
    .locals 6

    iget-object v0, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache$loadString$1;-><init>(Lcom/honeyspace/ui/common/model/WorkProfileStringCache;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final setAllAppsPersonalTab(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsPersonalTab:Ljava/lang/String;

    return-void
.end method

.method public final setAllAppsPersonalTabAccessibility(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsPersonalTabAccessibility:Ljava/lang/String;

    return-void
.end method

.method public final setAllAppsWorkTab(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsWorkTab:Ljava/lang/String;

    return-void
.end method

.method public final setAllAppsWorkTabAccessibility(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->allAppsWorkTabAccessibility:Ljava/lang/String;

    return-void
.end method

.method public final setDisabledByAdminMessage(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->disabledByAdminMessage:Ljava/lang/String;

    return-void
.end method

.method public final setWidgetsPersonalTab(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->widgetsPersonalTab:Ljava/lang/String;

    return-void
.end method

.method public final setWidgetsWorkTab(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->widgetsWorkTab:Ljava/lang/String;

    return-void
.end method

.method public final setWorkFolderName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workFolderName:Ljava/lang/String;

    return-void
.end method

.method public final setWorkProfileEdu(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileEdu:Ljava/lang/String;

    return-void
.end method

.method public final setWorkProfileEduAccept(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileEduAccept:Ljava/lang/String;

    return-void
.end method

.method public final setWorkProfileEnableButton(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileEnableButton:Ljava/lang/String;

    return-void
.end method

.method public final setWorkProfileFolderEdu(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfileFolderEdu:Ljava/lang/String;

    return-void
.end method

.method public final setWorkProfilePauseButton(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfilePauseButton:Ljava/lang/String;

    return-void
.end method

.method public final setWorkProfilePausedDescription(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfilePausedDescription:Ljava/lang/String;

    return-void
.end method

.method public final setWorkProfilePausedTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->workProfilePausedTitle:Ljava/lang/String;

    return-void
.end method
