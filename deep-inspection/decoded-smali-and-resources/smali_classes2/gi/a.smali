.class public final Lgi/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lli/b;

.field public final i:Lmi/e;

.field public final j:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final k:Lli/c;

.field public final l:Lgi/l;

.field public final m:Lpi/k;

.field public final n:Lgi/b;

.field public final o:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lli/b;Lmi/e;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lli/c;Lgi/l;Lpi/k;Lgi/b;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "multiWindowLauncher"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "reflectionContainer"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "globalSettingsDataSource"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "runningTaskStateChecker"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "logger"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "settingUtils"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "broadCaster"

    invoke-static {p8, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgi/a;->e:Landroid/content/Context;

    iput-object p2, p0, Lgi/a;->h:Lli/b;

    iput-object p3, p0, Lgi/a;->i:Lmi/e;

    iput-object p4, p0, Lgi/a;->j:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object p5, p0, Lgi/a;->k:Lli/c;

    iput-object p6, p0, Lgi/a;->l:Lgi/l;

    iput-object p7, p0, Lgi/a;->m:Lpi/k;

    iput-object p8, p0, Lgi/a;->n:Lgi/b;

    const-string p1, "AppsEdge.Launcher"

    iput-object p1, p0, Lgi/a;->o:Ljava/lang/String;

    return-void
.end method

.method public static a(Landroid/content/ComponentName;Z)Landroid/content/Intent;
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "cn.packageName"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "com.samsung.android.visionintelligence"

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    const-string v1, "android.intent.action.MAIN"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :cond_0
    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3, v1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_1

    const-string v1, "android.intent.category.LAUNCHER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    :cond_1
    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v1, 0x200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    if-eqz p1, :cond_2

    const-string p1, "com.google.android.youtube"

    invoke-virtual {p0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const-string p0, "android.intent.extra.REFERRER_NAME"

    const-string p1, "samsung.edgepanel"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_2
    return-object v0
.end method


# virtual methods
.method public final b(Lcom/honeyspace/sdk/source/entity/AppItem;)Landroid/content/Intent;
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "getSingleItemLauncherIntent "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const-string v1, "com.samsung.app.honeyspace.edge.appsedge.action.LAUNCH_COMPONENT_ITEM"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object p0, p0, Lgi/a;->e:Landroid/content/Context;

    const-string v1, "com.samsung.app.honeyspace.edge.appsedge.app.AppLauncherService"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 p0, 0x10000000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "activity_launch_component"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result p0

    const-string p1, "activity_user_id"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p0, "isActivity"

    const/4 p1, 0x1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object v0
.end method

.method public final c()Landroid/content/Intent;
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object p0, p0, Lgi/a;->e:Landroid/content/Context;

    const-string v1, "com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeSettings"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    const p0, 0x8000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 p0, 0x10000000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string p0, "FromPanel"

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-object v0
.end method

.method public final d(Landroid/content/Intent;ZZI)V
    .locals 3

    const-string v0, "startActivityAsUser()"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    new-instance v1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v1, v0, v2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setSplashscreenStyle(Ljava/lang/Object;I)V

    if-eqz p3, :cond_0

    new-instance p3, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {p3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {p3, v0}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setResumedAffordanceAnimation(Ljava/lang/Object;)V

    :cond_0
    if-eqz p2, :cond_1

    new-instance p2, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {p2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {p2, v0, v2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setForceLaunchWindowingMode(Ljava/lang/Object;I)V

    new-instance p2, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {p2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {p2, v0, v2}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setSplashscreenStyle(Ljava/lang/Object;I)V

    :cond_1
    new-instance p2, Lcom/honeyspace/common/reflection/ContextReflection;

    invoke-direct {p2}, Lcom/honeyspace/common/reflection/ContextReflection;-><init>()V

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p3

    invoke-static {p4}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p4

    iget-object p0, p0, Lgi/a;->e:Landroid/content/Context;

    invoke-virtual {p2, p0, p1, p3, p4}, Lcom/honeyspace/common/reflection/ContextReflection;->startActivityAsUser(Ljava/lang/Object;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    return-void
.end method

.method public final e(Landroid/content/Context;Landroid/content/ComponentName;II)V
    .locals 2

    const-string v0, "cn"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startActivityFromRecent() cn="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", userId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", taskId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object p0

    const-string v0, "makeBasic()"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setSplashscreenStyle(Ljava/lang/Object;I)V

    sget-object v0, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v0, p1, p2}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isMultiInstanceComponent(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {v0, p0, v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setStartedFromWindowTypeLauncher(Ljava/lang/Object;Z)V

    :cond_0
    new-instance v0, Lcom/honeyspace/common/reflection/ContextReflection;

    invoke-direct {v0}, Lcom/honeyspace/common/reflection/ContextReflection;-><init>()V

    const/4 v1, 0x0

    invoke-static {p2, v1}, Lgi/a;->a(Landroid/content/ComponentName;Z)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p2, p4, v1}, Landroid/content/Intent;->semSetLaunchOverTargetTask(IZ)V

    invoke-virtual {p0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object p0

    invoke-static {p3}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object p3

    invoke-virtual {v0, p1, p2, p0, p3}, Lcom/honeyspace/common/reflection/ContextReflection;->startActivityAsUser(Ljava/lang/Object;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    return-void
.end method

.method public final f(Landroid/content/Intent;)V
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v2, "intent"

    invoke-static {v1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "activity_launch_component"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Lhi/a;->I0()I

    move-result v3

    const-string v4, "activity_user_id"

    invoke-virtual {v1, v4, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "activity_stage_position"

    const/4 v5, -0x1

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    if-eqz v2, :cond_19

    invoke-static {v2}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v2

    if-nez v2, :cond_0

    return-void

    :cond_0
    const/4 v4, 0x1

    iget-object v6, v0, Lgi/a;->h:Lli/b;

    const-string v7, ", userId="

    const-string v8, "startActivity cn="

    if-eq v1, v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " ,stagePosition="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v2, v4}, Lgi/a;->a(Landroid/content/ComponentName;Z)Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v5

    const/4 v7, 0x7

    iput v7, v5, Landroid/os/Message;->what:I

    sget-object v7, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-virtual {v7, v3}, Lcom/honeyspace/common/utils/SemWrapper;->semOf(I)Landroid/os/UserHandle;

    move-result-object v7

    new-instance v8, Lli/d;

    invoke-direct {v8}, Lli/d;-><init>()V

    iput-object v4, v8, Lli/d;->k:Landroid/content/Intent;

    iput-object v7, v8, Lli/d;->l:Landroid/os/UserHandle;

    iput v1, v8, Lli/d;->m:I

    invoke-virtual {v8}, Lli/d;->a()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    invoke-virtual {v6, v5}, Lli/b;->c(Landroid/os/Message;)V

    move-object v7, v0

    move v4, v3

    goto/16 :goto_f

    :cond_1
    sget-object v1, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSYSTEM_SETTINGS_NEW_DEX()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v1

    iget-object v5, v0, Lgi/a;->j:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v5, v1}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v4, :cond_3

    move v1, v4

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v1, 0x0

    :goto_1
    if-nez v1, :cond_5

    sget-object v9, Lki/a;->g:Lcom/honeyspace/sdk/source/entity/SettingsKey;

    invoke-interface {v5, v9}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v5

    invoke-interface {v5}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v4, :cond_5

    move v5, v4

    goto :goto_3

    :cond_5
    :goto_2
    const/4 v5, 0x0

    :goto_3
    sget-object v9, Lcom/honeyspace/common/utils/TaskStateChecker;->INSTANCE:Lcom/honeyspace/common/utils/TaskStateChecker;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    const-string v11, "cn.packageName"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9, v10, v3}, Lcom/honeyspace/common/utils/TaskStateChecker;->isShowingPackage(Ljava/lang/String;I)Z

    move-result v9

    iget-object v10, v0, Lgi/a;->k:Lli/c;

    invoke-virtual {v10}, Lli/c;->b()Z

    move-result v12

    sget-object v13, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v11, v0, Lgi/a;->e:Landroid/content/Context;

    invoke-virtual {v13, v11, v14, v3}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiWindow(Landroid/content/Context;Ljava/lang/String;I)Z

    move-result v14

    invoke-virtual {v13, v11, v2}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isMultiInstanceComponent(Landroid/content/Context;Landroid/content/ComponentName;)Z

    move-result v13

    invoke-static {v2, v4}, Lgi/a;->a(Landroid/content/ComponentName;Z)Landroid/content/Intent;

    move-result-object v4

    sget-object v15, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->INSTANCE:Lcom/honeyspace/common/utils/KeyguardManagerHelper;

    invoke-virtual {v15, v11}, Lcom/honeyspace/common/utils/KeyguardManagerHelper;->isKeyguardState(Landroid/content/Context;)Z

    move-result v15

    move-object/from16 p1, v11

    iget-object v11, v10, Lli/c;->h:Lmi/e;

    invoke-virtual {v11}, Lmi/e;->b()Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lcom/honeyspace/common/reflection/MultiWindowManagerReflection;->getVisibleTasks()Ljava/util/List;

    move-result-object v16

    const/16 v17, 0x0

    if-eqz v16, :cond_c

    invoke-interface/range {v16 .. v16}, Ljava/util/List;->isEmpty()Z

    move-result v18

    if-eqz v18, :cond_6

    move/from16 v23, v3

    move-object/from16 v19, v4

    move-object/from16 v18, v6

    move/from16 v21, v13

    move/from16 v22, v15

    goto/16 :goto_9

    :cond_6
    invoke-static/range {v16 .. v16}, Lnm/m;->G0(Ljava/lang/Iterable;)Ljava/util/ArrayList;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_c

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v19, v4

    move-object/from16 v4, v18

    check-cast v4, Landroid/app/ActivityManager$RunningTaskInfo;

    move-object/from16 v18, v6

    iget-object v6, v11, Lmi/e;->j:Lge/a;

    invoke-virtual {v6, v4}, Lge/a;->b(Landroid/app/ActivityManager$RunningTaskInfo;)I

    move-result v6

    if-nez v6, :cond_b

    invoke-static {v4}, Lge/a;->a(Landroid/app/ActivityManager$RunningTaskInfo;)Landroid/content/res/Configuration;

    move-result-object v6

    iget-object v0, v11, Lmi/e;->k:Lge/a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v6}, Lge/a;->e(Landroid/content/res/Configuration;)I

    move-result v0

    move-object/from16 v20, v11

    const-class v11, Landroid/content/res/Configuration;

    move/from16 v21, v13

    const-string v13, "windowConfiguration"

    invoke-virtual {v11, v13}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    const-string v11, "android.app.WindowConfiguration"

    invoke-static {v11}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v11

    const/4 v13, 0x0

    move/from16 v22, v15

    new-array v15, v13, [Ljava/lang/Class;

    move/from16 v23, v3

    const-string v3, "isAlwaysOnTop"

    invoke-virtual {v11, v3, v15}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    new-array v11, v13, [Ljava/lang/Object;

    invoke-virtual {v3, v6, v11}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_7

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    goto :goto_5

    :cond_7
    const/4 v3, 0x0

    :goto_5
    const/4 v6, 0x6

    if-ne v0, v6, :cond_8

    if-eqz v3, :cond_8

    const/4 v3, 0x1

    goto :goto_6

    :cond_8
    const/4 v3, 0x0

    :goto_6
    const/4 v6, 0x2

    if-eq v0, v6, :cond_9

    const/4 v6, 0x5

    if-eq v0, v6, :cond_9

    if-nez v3, :cond_9

    const/4 v0, 0x1

    goto :goto_7

    :cond_9
    const/4 v0, 0x0

    :goto_7
    if-eqz v0, :cond_a

    iget-object v0, v4, Landroid/app/ActivityManager$RunningTaskInfo;->baseActivity:Landroid/content/ComponentName;

    goto :goto_8

    :cond_a
    move-object/from16 v0, p0

    move-object/from16 v6, v18

    move-object/from16 v4, v19

    move-object/from16 v11, v20

    move/from16 v13, v21

    move/from16 v15, v22

    move/from16 v3, v23

    goto/16 :goto_4

    :cond_b
    move-object/from16 v0, p0

    move-object/from16 v6, v18

    move-object/from16 v4, v19

    goto/16 :goto_4

    :cond_c
    move/from16 v23, v3

    move-object/from16 v19, v4

    move-object/from16 v18, v6

    move/from16 v21, v13

    move/from16 v22, v15

    move-object/from16 v0, v17

    :goto_8
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.samsung.app.honeyspace.edge.fromrecent.FromRecentActivity"

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d

    const/4 v0, 0x0

    goto :goto_b

    :cond_d
    const-string v3, "com.sec.android.desktopmode.uiservice.activity.touchpad.TouchpadActivity"

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    :goto_9
    const/4 v0, 0x1

    goto :goto_b

    :cond_e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Landroid/content/Intent;

    const-string v6, "android.intent.action.MAIN"

    invoke-direct {v4, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v6, "android.intent.category.HOME"

    invoke-virtual {v4, v6}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    const-string v6, "Intent(Intent.ACTION_MAI\u2026ory(Intent.CATEGORY_HOME)"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v10, Lli/c;->e:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    const/high16 v11, 0x10000

    invoke-virtual {v6, v4, v11}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v4

    const-string v6, "context.packageManager.q\u2026CH_DEFAULT_ONLY\n        )"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_f
    :goto_a
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/content/pm/ResolveInfo;

    iget-object v11, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v11, v11, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v13, "com.android.settings"

    invoke-static {v11, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_f

    iget-object v6, v6, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_10
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v17

    :cond_11
    move-object/from16 v0, v17

    invoke-static {v3, v0}, Lnm/m;->D0(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v0

    :goto_b
    if-nez v9, :cond_14

    if-nez v5, :cond_12

    if-eqz v12, :cond_12

    if-eqz v1, :cond_13

    :cond_12
    if-eqz v5, :cond_14

    if-eqz v12, :cond_14

    if-nez v14, :cond_14

    :cond_13
    const/4 v1, 0x1

    goto :goto_c

    :cond_14
    const/4 v1, 0x0

    :goto_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v4, v23

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " [isSplitMode="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ", isShowing="

    const-string v7, ", isSplitShowing="

    invoke-static {v3, v5, v6, v9, v7}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v6, ", isKeyguard="

    const-string v7, ", isLauncherShowing="

    move/from16 v8, v22

    invoke-static {v3, v12, v6, v8, v7}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    const-string v6, ", isFullWindow="

    const-string v7, ", isMultiInstance="

    invoke-static {v3, v0, v6, v1, v7}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    move/from16 v6, v21

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "]"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object/from16 v7, p0

    invoke-static {v7, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v5, :cond_18

    if-nez v0, :cond_18

    if-nez v8, :cond_18

    if-eqz v9, :cond_15

    if-nez v6, :cond_15

    goto/16 :goto_e

    :cond_15
    if-eqz v14, :cond_17

    invoke-virtual {v10}, Lli/c;->a()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v0, v19

    invoke-static {v0, v4}, Lli/b;->b(Landroid/content/Intent;I)Landroid/os/Message;

    move-result-object v0

    move-object/from16 v1, v18

    invoke-virtual {v1, v0}, Lli/b;->c(Landroid/os/Message;)V

    goto :goto_f

    :cond_16
    const-string v0, "startPopupWindowAsUser"

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    new-instance v1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    const/4 v3, 0x5

    invoke-virtual {v1, v0, v3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setForceLaunchWindowingMode(Ljava/lang/Object;I)V

    new-instance v1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setLaunchActivityType(Ljava/lang/Object;I)V

    new-instance v1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {v1, v0, v3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setStartedFromWindowTypeLauncher(Ljava/lang/Object;Z)V

    const-string v1, "opt"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;-><init>()V

    invoke-virtual {v1, v0, v3}, Lcom/honeyspace/common/reflection/ActivityOptionsReflection;->setSplashscreenStyle(Ljava/lang/Object;I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    new-instance v1, Lcom/honeyspace/common/reflection/ContextReflection;

    invoke-direct {v1}, Lcom/honeyspace/common/reflection/ContextReflection;-><init>()V

    invoke-static {v2, v3}, Lgi/a;->a(Landroid/content/ComponentName;Z)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    invoke-static {v4}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v5

    move-object/from16 v6, p1

    invoke-virtual {v1, v6, v3, v0, v5}, Lcom/honeyspace/common/reflection/ContextReflection;->startActivityAsUser(Ljava/lang/Object;Landroid/content/Intent;Landroid/os/Bundle;Landroid/os/UserHandle;)V

    goto :goto_d

    :cond_17
    move-object/from16 v6, p1

    move-object/from16 v0, v19

    invoke-virtual {v7, v0, v1, v9, v4}, Lgi/a;->d(Landroid/content/Intent;ZZI)V

    :goto_d
    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f130060

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v6, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_f

    :cond_18
    :goto_e
    move-object/from16 v0, v19

    invoke-virtual {v7, v0, v1, v9, v4}, Lgi/a;->d(Landroid/content/Intent;ZZI)V

    :goto_f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startComponentItem cn="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " ,userId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v7, Lgi/a;->l:Lgi/l;

    iget-object v2, v7, Lgi/a;->o:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lgi/l;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lgi/a;->o:Ljava/lang/String;

    return-object p0
.end method
