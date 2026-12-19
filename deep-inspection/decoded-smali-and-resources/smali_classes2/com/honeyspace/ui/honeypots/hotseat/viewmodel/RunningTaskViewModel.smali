.class public final Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;
.super Landroidx/lifecycle/ViewModel;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final A:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final B:Lkotlinx/coroutines/flow/StateFlow;

.field public final C:Landroidx/lifecycle/MutableLiveData;

.field public final D:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final E:Lkotlinx/coroutines/flow/StateFlow;

.field public final F:Ljava/lang/String;

.field public final G:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final H:Lkotlinx/coroutines/flow/StateFlow;

.field public I:I

.field public J:I

.field public K:I

.field public displayHelper:Lcom/honeyspace/common/utils/DisplayHelper;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public final h:Lgc/b;

.field public final i:Lgc/a;

.field public final j:Lcom/honeyspace/sdk/HoneyActionController;

.field public final k:Lcom/honeyspace/sdk/HoneySharedData;

.field public final l:Lcom/honeyspace/sdk/source/BadgeDataSource;

.field public final m:Lcc/f;

.field public final n:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

.field public final o:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

.field public final p:Lcom/honeyspace/common/log/SALogging;

.field public final q:Lcc/c;

.field public final r:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

.field public final s:Lcom/honeyspace/ui/common/model/PackageEventOperator;

.field public final t:Lcom/honeyspace/common/reflection/UserManagerReflection;

.field public final u:Ljava/lang/String;

.field public final v:Ljava/util/ArrayList;

.field public final w:Landroidx/lifecycle/MutableLiveData;

.field public final x:Landroidx/lifecycle/MutableLiveData;

.field public final y:Lkotlinx/coroutines/flow/MutableStateFlow;

.field public final z:Lkotlinx/coroutines/flow/MutableStateFlow;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lgc/b;Lgc/a;Lcom/honeyspace/sdk/HoneyActionController;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/sdk/source/BadgeDataSource;Lcc/f;Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Lcom/honeyspace/common/log/SALogging;Lcc/c;Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;Lcom/honeyspace/ui/common/model/PackageEventOperator;Lcom/honeyspace/common/reflection/UserManagerReflection;)V
    .locals 21
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lgc/b;",
            "Lgc/a;",
            "Lcom/honeyspace/sdk/HoneyActionController;",
            "Lcom/honeyspace/sdk/HoneySharedData;",
            "Lcom/honeyspace/sdk/source/BadgeDataSource;",
            "Lcc/f;",
            "Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;",
            "Lcom/honeyspace/ui/common/dex/CombinedDexInfo;",
            "Lcom/honeyspace/common/log/SALogging;",
            "Lcc/c;",
            "Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;",
            "Lcom/honeyspace/ui/common/model/PackageEventOperator<",
            "Lyc/g;",
            ">;",
            "Lcom/honeyspace/common/reflection/UserManagerReflection;",
            ")V"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    move-object/from16 v11, p11

    move-object/from16 v12, p12

    move-object/from16 v13, p13

    move-object/from16 v14, p14

    const-string v15, "context"

    invoke-static {v1, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "runningTaskRepository"

    invoke-static {v2, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "hotseatRepository"

    invoke-static {v3, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "honeyActionController"

    invoke-static {v4, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "honeySharedData"

    invoke-static {v5, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "badgeDataSource"

    invoke-static {v6, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "taskUtil"

    invoke-static {v7, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "globalSettingsDataSource"

    invoke-static {v8, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "combinedDexInfo"

    invoke-static {v9, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "saLogging"

    invoke-static {v10, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "previewPresenter"

    invoke-static {v11, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "quickOptionUtil"

    invoke-static {v12, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "packageEventOperator"

    invoke-static {v13, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v15, "userManagerReflection"

    invoke-static {v14, v15}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Landroidx/lifecycle/ViewModel;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->e:Landroid/content/Context;

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->h:Lgc/b;

    iput-object v3, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->i:Lgc/a;

    iput-object v4, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->j:Lcom/honeyspace/sdk/HoneyActionController;

    iput-object v5, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->k:Lcom/honeyspace/sdk/HoneySharedData;

    iput-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->l:Lcom/honeyspace/sdk/source/BadgeDataSource;

    iput-object v7, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->m:Lcc/f;

    iput-object v8, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->n:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    iput-object v9, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->o:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    iput-object v10, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->p:Lcom/honeyspace/common/log/SALogging;

    iput-object v11, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    iput-object v12, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->r:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    iput-object v13, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->s:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iput-object v14, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->t:Lcom/honeyspace/common/reflection/UserManagerReflection;

    const-string v1, "RunningTaskViewModel"

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->u:Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->w:Landroidx/lifecycle/MutableLiveData;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->x:Landroidx/lifecycle/MutableLiveData;

    const-string v1, "MoreTaskVisible"

    invoke-static {v5, v1}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    if-nez v1, :cond_0

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    :cond_0
    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->y:Lkotlinx/coroutines/flow/MutableStateFlow;

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->z:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->B:Lkotlinx/coroutines/flow/StateFlow;

    new-instance v1, Landroidx/lifecycle/MutableLiveData;

    new-instance v15, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v2, v15

    const/16 v3, 0x30

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    move-object/from16 v20, v15

    move-object/from16 v15, v16

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x5ffc

    const/16 v19, 0x0

    invoke-direct/range {v2 .. v19}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    move-object/from16 v2, v20

    invoke-direct {v1, v2}, Landroidx/lifecycle/MutableLiveData;-><init>(Ljava/lang/Object;)V

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->C:Landroidx/lifecycle/MutableLiveData;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->D:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->E:Lkotlinx/coroutines/flow/StateFlow;

    const-string v2, "com.sec.android.app.sbrowser/com.sec.android.app.sbrowser.webapp.WebApkActivity"

    iput-object v2, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->F:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->G:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v1}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    iput-object v1, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->H:Lkotlinx/coroutines/flow/StateFlow;

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljc/j1;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Ljc/j1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    move-object/from16 p0, v1

    move-object/from16 p1, v2

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move/from16 p4, v0

    move-object/from16 p5, v5

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final a(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v2, v1, Ljc/n1;

    if-eqz v2, :cond_0

    move-object v2, v1

    check-cast v2, Ljc/n1;

    iget v3, v2, Ljc/n1;->k:I

    const/high16 v4, -0x80000000

    and-int v5, v3, v4

    if-eqz v5, :cond_0

    sub-int/2addr v3, v4

    iput v3, v2, Ljc/n1;->k:I

    goto :goto_0

    :cond_0
    new-instance v2, Ljc/n1;

    invoke-direct {v2, v0, v1}, Ljc/n1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v2, Ljc/n1;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v2, Ljc/n1;->k:I

    sget-object v5, Lmm/n;->a:Lmm/n;

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v6, :cond_1

    iget-object v0, v2, Ljc/n1;->h:Lyc/g;

    iget-object v2, v2, Ljc/n1;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, v2

    move-object/from16 v19, v1

    move-object v1, v0

    move-object/from16 v0, v19

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Lyc/g;->a()Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-static {v1}, Lcom/honeyspace/ui/common/dex/ExclusiveTasksKt;->checkExclusiveTask(Landroid/content/ComponentName;)Z

    move-result v1

    if-nez v1, :cond_17

    invoke-virtual/range {p1 .. p1}, Lyc/g;->d()Z

    move-result v1

    if-eqz v1, :cond_3

    goto/16 :goto_12

    :cond_3
    invoke-virtual/range {p1 .. p1}, Lyc/g;->a()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual/range {p1 .. p1}, Lyc/g;->f()I

    move-result v4

    invoke-static {v4}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v4

    const-string v7, "semOf(event.userId)"

    invoke-static {v4, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, v2, Ljc/n1;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;

    move-object/from16 v7, p1

    iput-object v7, v2, Ljc/n1;->h:Lyc/g;

    iput v6, v2, Ljc/n1;->k:I

    iget-object v6, v0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->i:Lgc/a;

    check-cast v6, Ldc/m;

    invoke-virtual {v6, v1, v4, v2}, Ldc/m;->g(Landroid/content/ComponentName;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v3, :cond_4

    goto/16 :goto_13

    :cond_4
    move-object v9, v0

    move-object v0, v1

    move-object v1, v7

    :goto_1
    if-eqz v0, :cond_5

    goto/16 :goto_12

    :cond_5
    invoke-virtual {v1}, Lyc/g;->e()I

    move-result v0

    invoke-virtual {v9, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->d(I)Lyc/g;

    move-result-object v0

    if-nez v0, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "addRunningTaskApp() Enter  taskId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, v1, Lyc/g;->e:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", userId="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lyc/g;->h:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", cn="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, v1, Lyc/g;->i:Landroid/content/ComponentName;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->o:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->getPrimaryDisplayId()I

    move-result v0

    iget v8, v1, Lyc/g;->m:I

    if-eq v0, v8, :cond_6

    goto/16 :goto_12

    :cond_6
    iget-object v8, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->m:Lcc/f;

    invoke-virtual {v8, v4, v7}, Lcc/f;->a(ILandroid/content/ComponentName;)Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v8, v7}, Lcc/f;->c(Landroid/content/ComponentName;)Z

    move-result v12

    iget-object v11, v8, Lcc/f;->e:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v13, 0x0

    const/16 v14, 0x80

    if-eqz v10, :cond_7

    :try_start_0
    invoke-virtual {v0, v10, v14}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_7
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_8

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v0, :cond_8

    const-string v15, "com.samsung.android.dex.mainactivity.ignore"

    invoke-virtual {v0, v15, v13}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v13
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_4

    :catch_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v15, "isMultiInstanceMainActivityIgnore occur NullPointerException!! cName="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_4

    :goto_3
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_8
    :goto_4
    if-eqz v10, :cond_a

    if-eqz v12, :cond_a

    if-eqz v13, :cond_a

    if-eqz v7, :cond_9

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_9
    const/4 v0, 0x0

    :goto_5
    invoke-virtual {v10}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "addRunningTaskApp() MultiInstance Main activity shows dummy. ignored it!!!::taskId="

    invoke-static {v0, v2, v3, v4, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_12

    :cond_a
    if-eqz v10, :cond_c

    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    :try_start_1
    invoke-virtual {v0, v10, v14}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    if-eqz v0, :cond_b

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    if-eqz v0, :cond_b

    const-string v13, "com.samsung.android.multiwindow.activity.alias.targetactivity"

    invoke-virtual {v0, v13}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_2

    goto :goto_7

    :catch_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v13, "getMultiInstanceLaunchActivity occur NullPointerException!! cName="

    invoke-direct {v0, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_6

    :catch_3
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_b
    :goto_6
    const/4 v0, 0x0

    :goto_7
    if-eqz v0, :cond_c

    invoke-virtual {v10}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_c

    new-instance v15, Landroid/content/ComponentName;

    invoke-direct {v15, v13, v0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_8

    :cond_c
    const/4 v15, 0x0

    :goto_8
    if-eqz v12, :cond_e

    if-eqz v15, :cond_e

    if-eqz v7, :cond_d

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_d
    const/4 v0, 0x0

    :goto_9
    invoke-virtual {v15}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v0, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    const-string v0, "addRunningTaskApp() MultiInstance Launch activity shows dummy. ignored it!!!::taskId="

    invoke-static {v0, v2, v3, v4, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", isMultiInstance="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_12

    :cond_e
    invoke-virtual {v11}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-eqz v7, :cond_f

    :try_start_2
    invoke-virtual {v0, v7, v14}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    goto :goto_a

    :catch_4
    move-exception v0

    goto :goto_b

    :cond_f
    const/4 v0, 0x0

    :goto_a
    if-eqz v0, :cond_10

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    if-eqz v0, :cond_10

    const-string v11, "com.samsung.android.dex.specificactivity.ignore"
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_6

    const/4 v13, 0x0

    :try_start_3
    invoke-virtual {v0, v11, v13}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0
    :try_end_3
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_3 .. :try_end_3} :catch_5
    .catch Ljava/lang/NullPointerException; {:try_start_3 .. :try_end_3} :catch_7

    goto :goto_e

    :catch_5
    move-exception v0

    goto :goto_c

    :catch_6
    const/4 v13, 0x0

    :catch_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v11, "isDeXSpecificActivityIgnore occur NullPointerException!! cName="

    invoke-direct {v0, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_d

    :goto_b
    const/4 v13, 0x0

    :goto_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_d
    move v0, v13

    goto :goto_e

    :cond_10
    const/4 v0, 0x0

    :goto_e
    if-eqz v0, :cond_11

    const-string v0, "addRunningTaskApp() MultiInstance specific activity shows dummy. ignored it!!!::taskId="

    invoke-static {v0, v2, v3, v4, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_12

    :cond_11
    if-nez v10, :cond_12

    goto :goto_10

    :cond_12
    if-eqz v7, :cond_13

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v15

    goto :goto_f

    :cond_13
    const/4 v15, 0x0

    :goto_f
    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->F:Ljava/lang/String;

    invoke-static {v15, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "addRunningTaskApp() WebApkActivity should not combined. taskId="

    invoke-static {v0, v2, v3, v4, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_10
    move-object v8, v7

    goto :goto_11

    :cond_14
    move-object v8, v10

    :goto_11
    invoke-virtual {v9, v4, v8}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->c(ILandroid/content/ComponentName;)Lyc/g;

    move-result-object v0

    if-nez v0, :cond_15

    iget v7, v1, Lyc/g;->e:I

    invoke-static {v9}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v13

    const/4 v14, 0x0

    const/4 v15, 0x0

    new-instance v16, Ljc/m1;

    const/4 v11, 0x0

    move-object/from16 v6, v16

    move-object v10, v1

    invoke-direct/range {v6 .. v12}, Ljc/m1;-><init>(ILandroid/content/ComponentName;Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lyc/g;Lkotlin/coroutines/Continuation;Z)V

    const/16 v17, 0x3

    const/16 v18, 0x0

    invoke-static/range {v13 .. v18}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const/4 v0, 0x1

    iput-boolean v0, v1, Lyc/g;->r:Z

    goto :goto_12

    :cond_15
    iget-object v3, v0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v4, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v3, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v3

    if-eq v3, v2, :cond_17

    iget-object v1, v1, Lyc/g;->j:Landroid/app/ActivityManager$TaskDescription;

    invoke-virtual {v9, v0, v2, v1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->h(Lyc/g;ILandroid/app/ActivityManager$TaskDescription;)V

    goto :goto_12

    :cond_16
    invoke-virtual {v1}, Lyc/g;->e()I

    move-result v0

    invoke-virtual {v1}, Lyc/g;->b()Landroid/app/ActivityManager$TaskDescription;

    move-result-object v1

    invoke-virtual {v9, v1, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->i(Landroid/app/ActivityManager$TaskDescription;I)V

    :cond_17
    :goto_12
    move-object v3, v5

    :goto_13
    return-object v3
.end method

.method public static final b(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;I)V
    .locals 7

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->d(I)Lyc/g;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v1, v0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    if-eqz v1, :cond_4

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->m:Lcc/f;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-gt v2, v5, :cond_1

    invoke-virtual {v1, p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->removeTaskId(I)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    new-instance v1, Ljc/q1;

    invoke-direct {v1, v6, v0}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    new-instance v2, Lcom/honeyspace/ui/common/widget/d;

    const/16 v6, 0xe

    invoke-direct {v2, v6, v1}, Lcom/honeyspace/ui/common/widget/d;-><init>(ILum/c;)V

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->g()V

    goto :goto_1

    :cond_1
    invoke-virtual {v1, p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->removeTaskId(I)Z

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string v2, "appItem.runningTaskIdList[0]"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->setRunningTaskId(I)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result p1

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v1

    invoke-virtual {v4, v1}, Lcc/f;->b(I)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, v1, Landroid/app/ActivityManager$RunningTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    goto :goto_0

    :cond_2
    move-object v1, v3

    :goto_0
    invoke-virtual {p0, v1, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->i(Landroid/app/ActivityManager$TaskDescription;I)V

    :goto_1
    iget-object p1, v0, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-le v0, v5, :cond_6

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result p1

    invoke-virtual {v4, p1}, Lcc/f;->b(I)Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object v3, p1, Landroid/app/ActivityManager$RunningTaskInfo;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    :cond_3
    invoke-virtual {p0, v3, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->i(Landroid/app/ActivityManager$TaskDescription;I)V

    goto :goto_2

    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Invalid app item"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeRunningTaskApp()::Stop  Not in the list!!  taskId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_6
    :goto_2
    return-void
.end method


# virtual methods
.method public final c(ILandroid/content/ComponentName;)Lyc/g;
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lyc/g;

    iget-object v2, v1, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-static {v2, p2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget v1, v1, Lyc/g;->h:I

    if-ne v1, p1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    check-cast v0, Lyc/g;

    return-object v0
.end method

.method public final d(I)Lyc/g;
    .locals 4

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lyc/g;

    iget-object v2, v1, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v3, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v2, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v2

    if-eq v2, p1, :cond_2

    iget-object v1, v1, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-static {v1, v3}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-eqz v1, :cond_0

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    check-cast v0, Lyc/g;

    return-object v0
.end method

.method public final e(ILandroid/view/View;Lcom/honeyspace/sdk/source/entity/IconItem;)V
    .locals 8

    sget-object v0, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->Companion:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil$Companion;->isShowQuickOption()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->r:Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;

    invoke-interface {p0}, Lcom/honeyspace/sdk/quickoption/QuickOptionUtil;->close()V

    return-void

    :cond_0
    sget-object v0, Lcom/honeyspace/common/utils/OverlayAppsHelper;->INSTANCE:Lcom/honeyspace/common/utils/OverlayAppsHelper;

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->k:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/common/utils/OverlayAppsHelper;->notifyCloseOverlayApps(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/HoneySharedData;)V

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->o:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->p:Lcom/honeyspace/common/log/SALogging;

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->e:Landroid/content/Context;

    const-string v3, "900"

    const-string v4, "D081"

    const-string v6, "RunningLocation"

    move v5, p1

    move-object v7, p3

    invoke-virtual/range {v1 .. v7}, Lcom/honeyspace/common/log/SALogging;->loggingForLaunchingIconDeX(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Lcom/honeyspace/sdk/source/entity/BaseItem;)V

    :cond_1
    move-object p1, p3

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->isRunning()Z

    move-result v0

    const-string v1, "view.context"

    iget-object v2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->j:Lcom/honeyspace/sdk/HoneyActionController;

    const/4 v3, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskIdList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->q:Lcc/c;

    const/4 v5, 0x1

    if-le v0, v5, :cond_2

    sget-object p0, Lcom/honeyspace/common/data/PanelState;->OPEN:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {v4, p2, p0}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    return-void

    :cond_2
    iput-boolean v5, v4, Lcc/c;->g:Z

    sget-object v0, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {v4, v3, v0}, Lcc/c;->b(Landroid/view/View;Lcom/honeyspace/common/data/PanelState;)Lkotlinx/coroutines/Job;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v0

    iget-object v4, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->m:Lcc/f;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Lcc/f;->e(I)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result v0

    invoke-virtual {v4, v0}, Lcc/f;->d(I)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p2

    invoke-virtual {p2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "itemClick(minimize) - "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getRunningTaskId()I

    move-result p1

    invoke-static {}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->getInstance()Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/android/systemui/shared/system/MultiWindowManagerWrapper;->minimizeTaskById(I)Z

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object p1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "itemClick(start) - "

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyActionController;->getStartActivity()Lum/f;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, p2, v3, p3}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    invoke-virtual {p2, v3}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneyActionController;->getStartActivity()Lum/f;

    move-result-object p1

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1, p2, v3, p3}, Lum/f;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    sget-object p1, Lcom/honeyspace/common/data/PanelState;->CLOSE:Lcom/honeyspace/common/data/PanelState;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->f(Lcom/honeyspace/common/data/PanelState;)V

    return-void
.end method

.method public final f(Lcom/honeyspace/common/data/PanelState;)V
    .locals 7

    const-string v0, "state"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljc/s1;

    const/4 v0, 0x0

    invoke-direct {v4, p0, p1, v0}, Ljc/s1;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;Lcom/honeyspace/common/data/PanelState;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final g()V
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->A:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->u:Ljava/lang/String;

    return-object p0
.end method

.method public final h(Lyc/g;ILandroid/app/ActivityManager$TaskDescription;)V
    .locals 2

    if-nez p3, :cond_0

    return-void

    :cond_0
    iget-object p3, p1, Lyc/g;->n:Lcom/honeyspace/sdk/source/entity/IconItem;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {p3, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p3, p2}, Lcom/honeyspace/sdk/source/entity/AppItem;->addTaskId(I)Z

    iget-object p2, p0, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->v:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_2

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    invoke-virtual {p2, v0, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->g()V

    return-void
.end method

.method public final i(Landroid/app/ActivityManager$TaskDescription;I)V
    .locals 1

    invoke-virtual {p0, p2}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->d(I)Lyc/g;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v0, p2, p1}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/RunningTaskViewModel;->h(Lyc/g;ILandroid/app/ActivityManager$TaskDescription;)V

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "updateRunningTaskApp()::Update  Not in the list!! taskId="

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public final onCleared()V
    .locals 1

    invoke-super {p0}, Landroidx/lifecycle/ViewModel;->onCleared()V

    const-string v0, "onCleared"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method
