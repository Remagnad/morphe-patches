.class public final Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field static final synthetic $$delegatedProperties:[Lbn/o;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Lbn/o;"
        }
    .end annotation
.end field

.field private static final ADD_ICON_TO_HOME:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final APP_ICON_BADGES:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final COVER_MAIN_SYNC:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final COVER_MAIN_SYNC_TIME:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field public static final Companion:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$Companion;

.field private static final FILE_NAME:Ljava/lang/String; = "com.sec.android.app.launcher.common.prefs"

.field private static final LEGACY_FILE_NAME:Ljava/lang/String; = "com.sec.android.app.launcher.prefs"

.field private static final LEGACY_HISTORY_TRACER_NAME:Ljava/lang/String; = "com.sec.android.app.launcher.prefs.HistoryTracker"

.field private static final LEGACY_KEY_ADD_ICON_TO_HOME:Ljava/lang/String; = "pref_add_icon_to_home"

.field private static final LEGACY_KEY_APP_ICON_BADGES:Ljava/lang/String; = "pref_app_icon_badges"

.field private static final LEGACY_KEY_COVER_MAIN_SYNC:Ljava/lang/String; = "pref_cover_main_sync"

.field private static final LEGACY_KEY_LOCK_SCREEN_LAYOUT:Ljava/lang/String; = "pref_lock_screen_layout"

.field private static final LEGACY_KEY_NOTIFICATION_PANEL:Ljava/lang/String; = "pref_notification_panel_setting"

.field private static final LEGACY_KEY_QUICK_ACCESS_FINDER:Ljava/lang/String; = "pref_quick_access_finder_setting"

.field private static final LEGACY_MEDIA_PAGE_ENABLED:Ljava/lang/String; = "com.sec.android.app.launcher.zeropage.state.prefs"

.field private static final LEGACY_MINUS_ONE_PAGE_APP:Ljava/lang/String; = "minus_one_page_app"

.field private static final LEGACY_MINUS_ONE_PAGE_CHANGED_APP:Ljava/lang/String; = "minus_one_page_changed_app"

.field private static final LOCK_SCREEN_LAYOUT:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final MEDIA_PAGE:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final MEDIA_PAGE_PACKAGE:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final NOTIFICATION_PANEL_SETTING:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field

.field private static final QUICK_ACCESS_FINDER:Lj1/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/d;"
        }
    .end annotation
.end field


# instance fields
.field private final _addNewAppAutomatic:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _badgeType:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/honeyspace/sdk/source/BadgeType;",
            ">;"
        }
    .end annotation
.end field

.field private final _coverMainSync:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _coverMainSyncTime:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final _mediaPage:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _mediaPageContents:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final _quickAccessFinder:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _showNotificationPanel:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _workspaceLock:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final addNewAppAutomatic:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final badgeType:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/BadgeType;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final coverMainSync:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final coverMainSyncTime:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final dataStore$delegate:Lxm/c;

.field private final mediaPage:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final mediaPageContents:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final quickAccessFinder:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final showNotificationPanel:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final tag:Ljava/lang/String;

.field private final workspaceLock:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/t;

    const-class v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-direct {v1, v2}, Lkotlin/jvm/internal/t;-><init>(Ljava/lang/Class;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->$$delegatedProperties:[Lbn/o;

    new-instance v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->Companion:Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$Companion;

    const-string v0, "pref_media_page_enabled"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->MEDIA_PAGE:Lj1/d;

    new-instance v0, Lj1/d;

    const-string v1, "pref_media_page_package"

    invoke-direct {v0, v1}, Lj1/d;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->MEDIA_PAGE_PACKAGE:Lj1/d;

    const-string v0, "pref_lock_screen_layout"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->LOCK_SCREEN_LAYOUT:Lj1/d;

    const-string v0, "pref_add_icon_to_home"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->ADD_ICON_TO_HOME:Lj1/d;

    const-string v0, "pref_notification_panel_setting"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->NOTIFICATION_PANEL_SETTING:Lj1/d;

    const-string v0, "pref_quick_access_finder_setting"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->QUICK_ACCESS_FINDER:Lj1/d;

    const-string v0, "pref_app_icon_badges"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->APP_ICON_BADGES:Lj1/d;

    const-string v0, "pref_cover_main_sync"

    invoke-static {v0}, Ltm/a;->b(Ljava/lang/String;)Lj1/d;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->COVER_MAIN_SYNC:Lj1/d;

    new-instance v0, Lj1/d;

    const-string v1, "cover_main_sync_time"

    invoke-direct {v0, v1}, Lj1/d;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->COVER_MAIN_SYNC_TIME:Lj1/d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 5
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

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    const-string p1, "CommonSettingsDataSourceImpl"

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->tag:Ljava/lang/String;

    const-string p1, "com.sec.android.app.launcher.common.prefs"

    invoke-static {p1}, Lzn/a;->S(Ljava/lang/String;)Li1/b;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->dataStore$delegate:Lxm/c;

    sget-object p1, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->MEDIA_PAGE:Lj1/d;

    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$1;

    const/4 v1, 0x0

    invoke-direct {v0, p0, p2, p1, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$1;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    const/4 p1, 0x1

    invoke-static {v1, v0, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_mediaPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->mediaPage:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->MEDIA_PAGE_PACKAGE:Lj1/d;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getMediaPageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$2;

    invoke-direct {v3, p0, v2, v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$2;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_mediaPageContents:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->mediaPageContents:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->LOCK_SCREEN_LAYOUT:Lj1/d;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v3, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$3;

    invoke-direct {v3, p0, v2, v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$3;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_workspaceLock:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->workspaceLock:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->ADD_ICON_TO_HOME:Lj1/d;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getAddIconDefaultValue()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    new-instance v4, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$4;

    invoke-direct {v4, p0, v3, v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$4;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v4, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_addNewAppAutomatic:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->addNewAppAutomatic:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->NOTIFICATION_PANEL_SETTING:Lj1/d;

    new-instance v3, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$5;

    invoke-direct {v3, p0, p2, v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$5;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_showNotificationPanel:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->showNotificationPanel:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->QUICK_ACCESS_FINDER:Lj1/d;

    new-instance v3, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$6;

    invoke-direct {v3, p0, p2, v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlow$6;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_quickAccessFinder:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->quickAccessFinder:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->APP_ICON_BADGES:Lj1/d;

    new-instance v3, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$default$1;

    invoke-direct {v3, p0, p2, v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$default$1;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-direct {p0, p2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->toBadgeType(Z)Lcom/honeyspace/sdk/source/BadgeType;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_badgeType:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->badgeType:Lkotlinx/coroutines/flow/StateFlow;

    sget-object p2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->COVER_MAIN_SYNC:Lj1/d;

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v3

    if-nez v3, :cond_0

    move-object p2, v1

    goto :goto_0

    :cond_0
    new-instance v3, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1;

    invoke-direct {v3, p0, v2, p2, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$1;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v3, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p2

    :goto_0
    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_coverMainSync:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p2, :cond_1

    invoke-static {p2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    goto :goto_1

    :cond_1
    move-object p2, v1

    :goto_1
    iput-object p2, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->coverMainSync:Lkotlinx/coroutines/flow/StateFlow;

    sget-object p2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->COVER_MAIN_SYNC_TIME:Lj1/d;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_2

    move-object p1, v1

    goto :goto_2

    :cond_2
    new-instance v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$2;

    const-string v2, ""

    invoke-direct {v0, p0, v2, p2, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$special$$inlined$createFlowForCover$2;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/Object;Lj1/d;Lkotlin/coroutines/Continuation;)V

    invoke-static {v1, v0, p1, v1}, Lkotlinx/coroutines/BuildersKt;->runBlocking$default(Lkotlin/coroutines/CoroutineContext;Lum/e;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p1

    :goto_2
    iput-object p1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_coverMainSyncTime:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p1, :cond_3

    invoke-static {p1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    :cond_3
    iput-object v1, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->coverMainSyncTime:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public static final synthetic access$getADD_ICON_TO_HOME$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->ADD_ICON_TO_HOME:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getAPP_ICON_BADGES$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->APP_ICON_BADGES:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getCOVER_MAIN_SYNC$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->COVER_MAIN_SYNC:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getCOVER_MAIN_SYNC_TIME$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->COVER_MAIN_SYNC_TIME:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getDataStore(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Landroid/content/Context;)Lg1/h;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getDataStore(Landroid/content/Context;)Lg1/h;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getLOCK_SCREEN_LAYOUT$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->LOCK_SCREEN_LAYOUT:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getMEDIA_PAGE$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->MEDIA_PAGE:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getMEDIA_PAGE_PACKAGE$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->MEDIA_PAGE_PACKAGE:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getNOTIFICATION_PANEL_SETTING$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->NOTIFICATION_PANEL_SETTING:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$getQUICK_ACCESS_FINDER$cp()Lj1/d;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->QUICK_ACCESS_FINDER:Lj1/d;

    return-object v0
.end method

.method public static final synthetic access$get_addNewAppAutomatic$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_addNewAppAutomatic:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_badgeType$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_badgeType:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_coverMainSync$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_coverMainSync:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_coverMainSyncTime$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_coverMainSyncTime:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_mediaPage$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_mediaPage:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_mediaPageContents$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_mediaPageContents:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_quickAccessFinder$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_quickAccessFinder:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_showNotificationPanel$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_showNotificationPanel:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_workspaceLock$p(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->_workspaceLock:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$toBadgeType(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Z)Lcom/honeyspace/sdk/source/BadgeType;
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->toBadgeType(Z)Lcom/honeyspace/sdk/source/BadgeType;

    move-result-object p0

    return-object p0
.end method

.method private final createFlow(Lj1/d;Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lj1/d;",
            "TT;)",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "TT;>;"
        }
    .end annotation

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method private final createFlowForCover(Lj1/d;Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lj1/d;",
            "TT;)",
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "TT;>;"
        }
    .end annotation

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    invoke-static {}, Lgi/k;->Y()V

    throw p1
.end method

.method private final default(Lj1/d;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            "R:",
            "Ljava/lang/Object;",
            ">(",
            "Lj1/d;",
            "TR;)TR;"
        }
    .end annotation

    invoke-static {}, Lgi/k;->Y()V

    const/4 p0, 0x0

    throw p0
.end method

.method private final getAddIconDefaultValue()Z
    .locals 0

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getENABLE_ADD_TO_HOME_APPS()Z

    move-result p0

    return p0
.end method

.method private final getDataStore(Landroid/content/Context;)Lg1/h;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Lg1/h;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->dataStore$delegate:Lxm/c;

    sget-object v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->$$delegatedProperties:[Lbn/o;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-interface {p0, p1, v0}, Lxm/c;->getValue(Ljava/lang/Object;Lbn/o;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lg1/h;

    return-object p0
.end method

.method private final getMediaPageName()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "com.samsung.android.app.spage"

    goto :goto_0

    :cond_0
    const-string p0, "com.google.android.googlequicksearchbox"

    :goto_0
    return-object p0
.end method

.method private final toBadgeType(Z)Lcom/honeyspace/sdk/source/BadgeType;
    .locals 0

    if-eqz p1, :cond_0

    sget-object p0, Lcom/honeyspace/sdk/source/BadgeType;->NUMBER:Lcom/honeyspace/sdk/source/BadgeType;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/honeyspace/sdk/source/BadgeType;->NONE:Lcom/honeyspace/sdk/source/BadgeType;

    :goto_0
    return-object p0
.end method


# virtual methods
.method public get(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "key"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "pref_media_page_enabled"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "pref_app_icon_badges"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getBadgeType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    sget-object p1, Lcom/honeyspace/sdk/source/BadgeType;->NONE:Lcom/honeyspace/sdk/source/BadgeType;

    if-eq p0, p1, :cond_7

    const/4 v1, 0x1

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "pref_add_icon_to_home"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getAddNewAppAutomatic()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "pref_cover_main_sync"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_1

    :sswitch_4
    const-string v0, "pref_quick_access_finder_setting"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getQuickAccessFinder()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_1

    :sswitch_5
    const-string v0, "pref_lock_screen_layout"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_1

    :sswitch_6
    const-string v0, "pref_notification_panel_setting"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_1

    :goto_0
    const-string v0, "Not Supported Key : "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return v1

    :sswitch_data_0
    .sparse-switch
        -0x758d49a3 -> :sswitch_6
        -0x3ca6761b -> :sswitch_5
        -0x366c717c -> :sswitch_4
        -0x1e52df43 -> :sswitch_3
        0x2e177d7 -> :sswitch_2
        0x2948507c -> :sswitch_1
        0x449e35a8 -> :sswitch_0
    .end sparse-switch
.end method

.method public getAddNewAppAutomatic()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->addNewAppAutomatic:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getBadgeType()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/honeyspace/sdk/source/BadgeType;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->badgeType:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->coverMainSync:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getCoverMainSyncTime()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->coverMainSyncTime:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getMediaPage()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->mediaPage:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->mediaPageContents:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getQuickAccessFinder()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->quickAccessFinder:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getShowNotificationPanel()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->showNotificationPanel:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->workspaceLock:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public migrate(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 22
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

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    instance-of v2, v1, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;

    iget v3, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->label:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->label:I

    goto :goto_0

    :cond_0
    new-instance v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;

    invoke-direct {v2, v0, v1}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->label:I

    const-string v5, " to "

    const-string v6, "migrate : "

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-eqz v4, :cond_3

    if-eq v4, v9, :cond_2

    if-ne v4, v7, :cond_1

    iget-object v0, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/util/Iterator;

    iget-object v10, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$2:Ljava/lang/Object;

    check-cast v10, Landroid/content/SharedPreferences$Editor;

    iget-object v11, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$1:Ljava/lang/Object;

    check-cast v11, Landroid/content/SharedPreferences;

    iget-object v12, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v1, v12

    move v12, v7

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$4:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    iget-object v4, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/util/Iterator;

    iget-object v10, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$2:Ljava/lang/Object;

    check-cast v10, Landroid/content/SharedPreferences$Editor;

    iget-object v11, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$1:Ljava/lang/Object;

    check-cast v11, Landroid/content/SharedPreferences;

    iget-object v12, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$0:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    const-string v4, "com.sec.android.app.launcher.prefs.HistoryTracker"

    invoke-virtual {v1, v4}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z

    iget-object v1, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    const-string v4, "com.sec.android.app.launcher.prefs"

    invoke-virtual {v1, v4, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const/4 v10, 0x7

    new-array v10, v10, [Lmm/f;

    new-instance v11, Lmm/f;

    const-string v12, "com.sec.android.app.launcher.zeropage.state.prefs"

    const-string v13, "pref_media_page_enabled"

    invoke-direct {v11, v12, v13}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v11, v10, v8

    new-instance v11, Lmm/f;

    const-string v12, "pref_lock_screen_layout"

    invoke-direct {v11, v12, v12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v11, v10, v9

    new-instance v11, Lmm/f;

    const-string v12, "pref_add_icon_to_home"

    invoke-direct {v11, v12, v12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v11, v10, v7

    new-instance v11, Lmm/f;

    const-string v12, "pref_notification_panel_setting"

    invoke-direct {v11, v12, v12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v12, 0x3

    aput-object v11, v10, v12

    new-instance v11, Lmm/f;

    const-string v12, "pref_app_icon_badges"

    invoke-direct {v11, v12, v12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v12, 0x4

    aput-object v11, v10, v12

    new-instance v11, Lmm/f;

    const-string v12, "pref_quick_access_finder_setting"

    invoke-direct {v11, v12, v12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v12, 0x5

    aput-object v11, v10, v12

    new-instance v11, Lmm/f;

    const-string v12, "pref_cover_main_sync"

    invoke-direct {v11, v12, v12}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v12, 0x6

    aput-object v11, v10, v12

    invoke-static {v10}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v10

    invoke-interface {v10}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move-object/from16 v21, v10

    move-object v10, v4

    move-object/from16 v4, v21

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/util/Map$Entry;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    move-object v15, v12

    check-cast v15, Ljava/lang/String;

    invoke-interface {v11}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    move-object v14, v11

    check-cast v14, Ljava/lang/String;

    invoke-interface {v1, v15}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v1, v15, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13

    iget-object v12, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    iget-object v11, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v16, 0x0

    const/16 v17, 0x8

    const/16 v18, 0x0

    move-object/from16 v19, v11

    move-object v11, v0

    move v7, v13

    move-object/from16 v13, v19

    move-object/from16 v20, v14

    move-object v14, v8

    move-object v8, v15

    move-object/from16 v15, v16

    move/from16 v16, v17

    move-object/from16 v17, v18

    invoke-static/range {v11 .. v17}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    iput-object v0, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$0:Ljava/lang/Object;

    iput-object v1, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$1:Ljava/lang/Object;

    iput-object v10, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$2:Ljava/lang/Object;

    iput-object v4, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$3:Ljava/lang/Object;

    iput-object v8, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$4:Ljava/lang/Object;

    iput v9, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->label:I

    move-object/from16 v11, v20

    invoke-virtual {v0, v11, v7, v2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v7

    if-ne v7, v3, :cond_4

    return-object v3

    :cond_4
    move-object v12, v0

    move-object v11, v1

    move-object v0, v8

    :goto_2
    invoke-interface {v10, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-object v1, v11

    move-object v0, v12

    :cond_5
    const/4 v7, 0x2

    const/4 v8, 0x0

    goto :goto_1

    :cond_6
    move v4, v7

    new-array v7, v4, [Lmm/f;

    new-instance v4, Lmm/f;

    const-string v8, "minus_one_page_app"

    const-string v11, "pref_media_page_package"

    invoke-direct {v4, v8, v11}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v8, 0x0

    aput-object v4, v7, v8

    new-instance v4, Lmm/f;

    const-string v12, "minus_one_page_changed_app"

    invoke-direct {v4, v12, v11}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    aput-object v4, v7, v9

    invoke-static {v7}, Lnm/u;->u0([Lmm/f;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v11, v1

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v11, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_a

    const-string v12, ""

    invoke-interface {v11, v7, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iget-object v13, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    iget-object v14, v0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->scope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x0

    const/16 v18, 0x8

    const/16 v19, 0x0

    move-object v12, v0

    move-object v8, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v19

    invoke-static/range {v12 .. v18}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    if-eqz v8, :cond_9

    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-lez v12, :cond_7

    move v12, v9

    goto :goto_4

    :cond_7
    const/4 v12, 0x0

    :goto_4
    if-eqz v12, :cond_9

    iput-object v0, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$0:Ljava/lang/Object;

    iput-object v11, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$1:Ljava/lang/Object;

    iput-object v10, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$2:Ljava/lang/Object;

    iput-object v4, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$3:Ljava/lang/Object;

    iput-object v7, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->L$4:Ljava/lang/Object;

    const/4 v12, 0x2

    iput v12, v2, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$migrate$1;->label:I

    invoke-virtual {v0, v1, v8, v2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->save(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_8

    return-object v3

    :cond_8
    move-object v1, v0

    move-object v0, v7

    :goto_5
    move-object v7, v0

    move-object v0, v1

    goto :goto_6

    :cond_9
    const/4 v12, 0x2

    :goto_6
    invoke-interface {v10, v7}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_7

    :cond_a
    const/4 v12, 0x2

    :goto_7
    const/4 v8, 0x0

    goto :goto_3

    :cond_b
    invoke-interface {v10}, Landroid/content/SharedPreferences$Editor;->commit()Z

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method

.method public save(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getDataStore(Landroid/content/Context;)Lg1/h;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$4;

    const/4 v2, 0x0

    invoke-direct {v1, p1, p0, p2, v2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$4;-><init>(Ljava/lang/String;Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p3}, Lxn/s;->p(Lg1/h;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public save(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lmm/n;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->context:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;->getDataStore(Landroid/content/Context;)Lg1/h;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;

    const/4 v2, 0x0

    invoke-direct {v1, p0, p1, p2, v2}, Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl$save$2;-><init>(Lcom/honeyspace/ui/common/preference/CommonSettingsDataSourceImpl;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    invoke-static {v0, v1, p3}, Lxn/s;->p(Lg1/h;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_0

    return-object p0

    :cond_0
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
