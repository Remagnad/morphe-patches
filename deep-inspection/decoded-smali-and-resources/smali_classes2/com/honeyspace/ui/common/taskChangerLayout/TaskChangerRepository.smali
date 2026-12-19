.class public final Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;

.field private static final KEY_LAYOUT_TYPE:Ljava/lang/String; = "key_layout_type"

.field private static final KEY_TASK_CHANGER_APP_LABEL:Ljava/lang/String; = "task_changer_key_app_label"

.field private static final KEY_TASK_CHANGER_CIRCULAR_LIST:Ljava/lang/String; = "key_circular_list"

.field private static final KEY_TASK_CHANGER_MINI_MODE:Ljava/lang/String; = "task_changer_key_mini_mode"

.field private static final KEY_TASK_CHANGER_SEARCH_BAR:Ljava/lang/String; = "task_changer_key_search_bar"

.field private static final KEY_TASK_CHANGER_TOGGLE:Ljava/lang/String; = "key_toggle_plugin"

.field private static final SWITCH_OFF:I = 0x0

.field private static final SWITCH_ON:I = 0x1

.field private static final TASK_CHANGER_APP_LABEL:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TASK_CHANGER_CIRCULAR_LIST:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TASK_CHANGER_LAYOUT_TYPE:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TASK_CHANGER_MINI_MODE:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TASK_CHANGER_SEARCH_BAR:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final TASK_CHANGER_TOGGLE:Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/sdk/source/entity/SettingsKey<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final defaultLayout:I


# instance fields
.field private final _appLabelEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _circularListEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _homeUpEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _miniModeEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _searchButtonEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _suggestedAppsEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _taskChangerEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final _taskChangerLayout:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final appLabelEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final circularListEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field private final homeUpEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

.field private final miniModeEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final searchButtonEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final suggestedAppsEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final suggestedAppsEnabledFlow:Lsf/e;

.field private final tag:Ljava/lang/String;

.field private final taskChangerEnabled:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final taskChangerLayout:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static constructor <clinit>()V
    .locals 7

    new-instance v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->Companion:Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$Companion;

    sget-object v0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    sput v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->defaultLayout:I

    new-instance v1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v2, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->SECURE:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v3, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "key_toggle_plugin"

    invoke-direct {v1, v2, v6, v3, v5}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v1, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_TOGGLE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v1, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const-string v5, "key_layout_type"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {v1, v2, v5, v3, v0}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v1, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_LAYOUT_TYPE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const-string v1, "task_changer_key_mini_mode"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v0, v2, v1, v3, v5}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_MINI_MODE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const-string v1, "task_changer_key_app_label"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v0, v2, v1, v3, v5}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_APP_LABEL:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v5, "task_changer_key_search_bar"

    invoke-direct {v0, v2, v5, v3, v1}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_SEARCH_BAR:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    new-instance v0, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    const-string v1, "key_circular_list"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_CIRCULAR_LIST:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-void
.end method

.method public constructor <init>(Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lsf/e;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;)V
    .locals 8
    .param p3    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v4, "globalSettingsDataSource"

    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "suggestedAppsEnabledFlow"

    invoke-static {p2, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "context"

    invoke-static {p3, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "scope"

    invoke-static {p4, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "immediateDispatcher"

    invoke-static {p5, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->suggestedAppsEnabledFlow:Lsf/e;

    iput-object p3, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->context:Landroid/content/Context;

    iput-object p4, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p5, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const-string v1, "TaskChangerRepository"

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->tag:Ljava/lang/String;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_homeUpEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->homeUpEnabled:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_taskChangerEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->taskChangerEnabled:Lkotlinx/coroutines/flow/StateFlow;

    sget v2, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->defaultLayout:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_taskChangerLayout:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->taskChangerLayout:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_miniModeEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->miniModeEnabled:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_appLabelEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->appLabelEnabled:Lkotlinx/coroutines/flow/StateFlow;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_searchButtonEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->searchButtonEnabled:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_suggestedAppsEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->suggestedAppsEnabled:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_circularListEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->circularListEnabled:Lkotlinx/coroutines/flow/StateFlow;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$1;

    const/4 v7, 0x0

    invoke-direct {v4, p0, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$1;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p4

    move-object v2, p5

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2;

    invoke-direct {v4, p0, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$2;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$3;

    invoke-direct {v4, p0, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$3;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$4;

    invoke-direct {v4, p0, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$4;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$5;

    invoke-direct {v4, p0, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$5;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$6;

    invoke-direct {v4, p0, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$6;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;

    invoke-direct {v3, p0, v7}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$7;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x2

    const/4 v5, 0x0

    move-object v0, p4

    move-object v1, p5

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getDefaultLayout$cp()I
    .locals 1

    sget v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->defaultLayout:I

    return v0
.end method

.method public static final synthetic access$getGlobalSettingsDataSource$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    return-object p0
.end method

.method public static final synthetic access$getPreferenceDataSource(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSuggestedAppsEnabledFlow$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lsf/e;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->suggestedAppsEnabledFlow:Lsf/e;

    return-object p0
.end method

.method public static final synthetic access$getTASK_CHANGER_APP_LABEL$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_APP_LABEL:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object v0
.end method

.method public static final synthetic access$getTASK_CHANGER_CIRCULAR_LIST$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_CIRCULAR_LIST:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object v0
.end method

.method public static final synthetic access$getTASK_CHANGER_LAYOUT_TYPE$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_LAYOUT_TYPE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object v0
.end method

.method public static final synthetic access$getTASK_CHANGER_MINI_MODE$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_MINI_MODE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object v0
.end method

.method public static final synthetic access$getTASK_CHANGER_SEARCH_BAR$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_SEARCH_BAR:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object v0
.end method

.method public static final synthetic access$getTASK_CHANGER_TOGGLE$cp()Lcom/honeyspace/sdk/source/entity/SettingsKey;
    .locals 1

    sget-object v0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->TASK_CHANGER_TOGGLE:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    return-object v0
.end method

.method public static final synthetic access$get_appLabelEnabled$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_appLabelEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_circularListEnabled$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_circularListEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_miniModeEnabled$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_miniModeEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_searchButtonEnabled$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_searchButtonEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_suggestedAppsEnabled$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_suggestedAppsEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_taskChangerEnabled$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_taskChangerEnabled:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method public static final synthetic access$get_taskChangerLayout$p(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;)Lkotlinx/coroutines/flow/MutableStateFlow;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->_taskChangerLayout:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object p0
.end method

.method private final getPreferenceDataSource()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 3

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->context:Landroid/content/Context;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    const-class v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {p0, v2, v0, v1}, Lcom/honeyspace/common/utils/HoneySpaceUtility$DefaultImpls;->getPreferenceDataSource$default(Lcom/honeyspace/common/utils/HoneySpaceUtility;IILjava/lang/Object;)Lcom/honeyspace/sdk/source/PreferenceDataSource;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final collectTaskChangerOption(Lkotlinx/coroutines/CoroutineScope;Lum/a;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lum/a;",
            ")V"
        }
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "callback"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->immediateDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p2, v0}, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository$collectTaskChangerOption$1;-><init>(Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;Lum/a;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final getAppLabelEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->appLabelEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getCircularListEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->circularListEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getHomeUpEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->homeUpEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getMiniModeEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->miniModeEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getSearchButtonEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->searchButtonEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getSuggestedAppsEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->suggestedAppsEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTaskChangerEnabled()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->taskChangerEnabled:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method

.method public final getTaskChangerLayout()Lkotlinx/coroutines/flow/StateFlow;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskChangerLayout/TaskChangerRepository;->taskChangerLayout:Lkotlinx/coroutines/flow/StateFlow;

    return-object p0
.end method
