.class public final Lcom/honeyspace/gesture/usecase/TopTaskUseCase;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final ACTION_ASK_USER_TO_ALLOW_DATA_CONNECTION:Ljava/lang/String; = "com.samsung.android.app.telephonyui.action.ASK_USER_TO_ALLOW_DATA_CONNECTION"

.field public static final Companion:Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;

.field public static final GOOGLE_SETUP_WIZARD_PACKAGE_NAME:Ljava/lang/String; = "com.google.android.setupwizard"

.field private static final INVALID:Landroid/app/ActivityManager$RunningTaskInfo;

.field public static final KIDS_HOME_PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.kidshome"

.field public static final SEC_SETUP_WIZARD_PACKAGE_NAME:Ljava/lang/String; = "com.sec.android.app.SecSetupWizard"

.field public static final SUB_HOME_CLASS_NAME:Ljava/lang/String; = "com.android.systemui.subscreen.SubHomeActivity"


# instance fields
.field private _topTask:Landroid/app/ActivityManager$RunningTaskInfo;

.field private final dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

.field private final scope:Lkotlinx/coroutines/CoroutineScope;

.field private final tag:Ljava/lang/String;

.field private final topTaskRepository:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->Companion:Lcom/honeyspace/gesture/usecase/TopTaskUseCase$Companion;

    new-instance v0, Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$RunningTaskInfo;-><init>()V

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    iput-object v1, v0, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    sput-object v0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->INVALID:Landroid/app/ActivityManager$RunningTaskInfo;

    return-void
.end method

.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/gesture/repository/task/TopTaskRepository;)V
    .locals 7
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "scope"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "topTaskRepository"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->scope:Lkotlinx/coroutines/CoroutineScope;

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->topTaskRepository:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    const-string p2, "TopTaskUseCase"

    iput-object p2, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->tag:Ljava/lang/String;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    const-string v0, "newSingleThreadExecutor()"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p2}, Lkotlinx/coroutines/ExecutorsKt;->from(Ljava/util/concurrent/ExecutorService;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object v2

    iput-object v2, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->dispatcher:Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    const/4 v3, 0x0

    new-instance v4, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1;

    const/4 p2, 0x0

    invoke-direct {v4, p0, p2}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase$1;-><init>(Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x2

    const/4 v6, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    sget-object p1, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->INVALID:Landroid/app/ActivityManager$RunningTaskInfo;

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    return-void
.end method

.method public static final synthetic access$getINVALID$cp()Landroid/app/ActivityManager$RunningTaskInfo;
    .locals 1

    sget-object v0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->INVALID:Landroid/app/ActivityManager$RunningTaskInfo;

    return-object v0
.end method

.method public static final synthetic access$getScope$p(Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)Lkotlinx/coroutines/CoroutineScope;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->scope:Lkotlinx/coroutines/CoroutineScope;

    return-object p0
.end method

.method public static final synthetic access$getTopTaskRepository$p(Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)Lcom/honeyspace/gesture/repository/task/TopTaskRepository;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->topTaskRepository:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    return-object p0
.end method

.method public static final synthetic access$get_topTask$p(Lcom/honeyspace/gesture/usecase/TopTaskUseCase;)Landroid/app/ActivityManager$RunningTaskInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    return-object p0
.end method

.method public static final synthetic access$set_topTask$p(Lcom/honeyspace/gesture/usecase/TopTaskUseCase;Landroid/app/ActivityManager$RunningTaskInfo;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    return-void
.end method


# virtual methods
.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final getTopTask()Landroid/app/ActivityManager$RunningTaskInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    return-object p0
.end method

.method public final hasFreeForm()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->topTaskRepository:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->getHasFreeForm()Z

    move-result p0

    return p0
.end method

.method public final isDefaultHomeTask(Landroid/content/Context;)Z
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->isHomeTask()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method public final isExcludedAssistant()Z
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {v0}, Lcom/android/systemui/shared/launcher/WindowConfigurationCompat;->getActivityType(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->getTopTask()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Intent;->getFlags()I

    move-result p0

    const/high16 v0, 0x800000

    and-int/2addr p0, v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isHomeTask()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {p0}, Lcom/android/systemui/shared/launcher/WindowConfigurationCompat;->getActivityType(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isIncludeDialogBeforeLauncher()Z
    .locals 6

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->topTaskRepository:Lcom/honeyspace/gesture/repository/task/TopTaskRepository;

    invoke-virtual {p0}, Lcom/honeyspace/gesture/repository/task/TopTaskRepository;->getTopTasks()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Iterable;

    instance-of v0, p0, Ljava/util/Collection;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$RunningTaskInfo;

    sget-object v2, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->INVALID:Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {v0, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-nez v2, :cond_5

    iget-object v2, v0, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v4, "com.samsung.android.app.telephonyui.action.ASK_USER_TO_ALLOW_DATA_CONNECTION"

    invoke-static {v4, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v4

    :goto_0
    const-string v5, "com.sec.android.app.SecSetupWizard"

    invoke-static {v2, v5, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v0, v0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    :cond_3
    const-string v0, "com.google.android.setupwizard"

    invoke-static {v4, v0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    move v0, v3

    goto :goto_1

    :cond_5
    move v0, v1

    :goto_1
    if-eqz v0, :cond_1

    move v1, v3

    :cond_6
    :goto_2
    return v1
.end method

.method public final isKidsHomeTask()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    const-string v1, "com.sec.android.app.kidshome"

    invoke-static {p0, v1, v0}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final isRecentsTaks()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    invoke-static {p0}, Lcom/android/systemui/shared/launcher/WindowConfigurationCompat;->getActivityType(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result p0

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final isRootChooseActivity()Z
    .locals 1

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->baseIntent:Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p0

    const-string v0, "android.intent.action.CHOOSER"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public final isSubHomeTask()Z
    .locals 2

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    iget-object p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->topActivity:Landroid/content/ComponentName;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    const/4 v0, 0x0

    const-string v1, "com.android.systemui.subscreen.SubHomeActivity"

    invoke-static {p0, v1, v0}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public final taskId()I
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/gesture/usecase/TopTaskUseCase;->_topTask:Landroid/app/ActivityManager$RunningTaskInfo;

    iget p0, p0, Landroid/app/ActivityManager$RunningTaskInfo;->taskId:I

    return p0
.end method
