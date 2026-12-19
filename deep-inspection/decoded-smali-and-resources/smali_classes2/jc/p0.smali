.class public final Ljc/p0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public h:I

.field public i:I

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public final synthetic l:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/p0;->k:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput-boolean p2, p0, Ljc/p0;->l:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Ljc/p0;

    iget-object v1, p0, Ljc/p0;->k:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-boolean p0, p0, Ljc/p0;->l:Z

    invoke-direct {v0, v1, p0, p2}, Ljc/p0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZLkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Ljc/p0;->j:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/ui/common/Outcome;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljc/p0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljc/p0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljc/p0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 39

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ljc/p0;->i:I

    const/4 v4, 0x2

    const-string v5, ")"

    const-string v6, ", isTaskbarChild="

    const/4 v7, 0x1

    const/4 v8, 0x0

    iget-object v9, v0, Ljc/p0;->k:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    if-eqz v2, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v4, :cond_0

    iget-object v1, v0, Ljc/p0;->j:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_7

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget v2, v0, Ljc/p0;->h:I

    iget-object v10, v0, Ljc/p0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iget-object v11, v0, Ljc/p0;->j:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Integer;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_6

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ljc/p0;->j:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/ui/common/Outcome;

    instance-of v10, v2, Lcom/honeyspace/ui/common/Outcome$Start;

    if-eqz v10, :cond_3

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->clearJobs()V

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "load hotseat start("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_3
    instance-of v10, v2, Lcom/honeyspace/ui/common/Outcome$Success;

    if-eqz v10, :cond_13

    iget-object v2, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v9}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v10

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v10, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v12, v10, 0x1

    if-ltz v10, :cond_6

    check-cast v11, Lfc/i;

    invoke-virtual {v11}, Lfc/i;->c()I

    move-result v11

    if-eq v10, v11, :cond_5

    :goto_1
    move v2, v7

    goto :goto_2

    :cond_5
    move v10, v12

    goto :goto_0

    :cond_6
    invoke-static {}, Luh/a;->k0()V

    throw v8

    :cond_7
    const/4 v2, 0x0

    :goto_2
    iget-object v15, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    if-eqz v2, :cond_e

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v14, v12, 0x1

    if-ltz v12, :cond_b

    check-cast v13, Lfc/i;

    invoke-virtual {v9}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->L()I

    move-result v3

    if-ge v12, v3, :cond_8

    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    instance-of v3, v13, Lfc/d;

    if-eqz v3, :cond_a

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v7

    if-eqz v3, :cond_9

    invoke-static {v2}, Lnm/l;->B0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lfc/i;

    invoke-virtual {v3}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_9
    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    invoke-virtual {v13}, Lfc/i;->b()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    move v12, v14

    goto :goto_3

    :cond_b
    invoke-static {}, Luh/a;->k0()V

    throw v8

    :cond_c
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v7

    if-eqz v3, :cond_d

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v11, "adjust to max size. update : "

    invoke-direct {v3, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v11, ", exceed : "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v9, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v15}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v15, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-static {v9}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v2, Ljc/v0;

    invoke-direct {v2, v9, v10, v8}, Ljc/v0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    move-object/from16 v20, v2

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_d
    iget-object v2, v0, Ljc/p0;->k:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/16 v24, 0x1

    const/16 v25, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x1

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x34

    move-object/from16 v23, v2

    invoke-static/range {v23 .. v30}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    goto :goto_5

    :cond_e
    iget-object v2, v0, Ljc/p0;->k:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/16 v32, 0x1

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x1

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x36

    move-object/from16 v31, v2

    invoke-static/range {v31 .. v38}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ZZLjava/util/List;ZLum/a;ZI)V

    :goto_5
    iget-object v2, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->y:Lcom/honeyspace/ui/common/dex/CombinedDexInfo;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static {v9}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    new-instance v2, Ljc/n0;

    invoke-direct {v2, v9, v8}, Ljc/n0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/16 v21, 0x3

    const/16 v22, 0x0

    move-object/from16 v20, v2

    invoke-static/range {v17 .. v22}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_f
    iget-object v10, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-static {v9}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v12

    iget-object v13, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->M:Ljava/lang/String;

    const/4 v14, 0x0

    const/16 v2, 0x8

    const/16 v16, 0x0

    move-object v11, v15

    move-object v3, v15

    move v15, v2

    invoke-static/range {v10 .. v16}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppBadgeEvent$default(Lcom/honeyspace/ui/common/model/PackageEventOperator;Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;IILjava/lang/Object;)V

    invoke-static {v9}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    iget-object v10, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {v10, v3, v2}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->registerAppTimerEvent(Ljava/util/List;Lkotlinx/coroutines/CoroutineScope;)V

    new-instance v2, Ljc/v;

    const/4 v11, 0x6

    invoke-direct {v2, v9, v11}, Ljc/v;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-virtual {v10, v3, v2}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->checkValidationForSecureFolder(Ljava/util/List;Lum/c;)V

    iget-object v2, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q:Lcom/honeyspace/ui/common/model/ChangeDialer;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/model/ChangeDialer;->isSupportChangeTDialer()Z

    move-result v3

    if-eqz v3, :cond_11

    sget-object v3, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getDEFAULT_T_DIALER()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v3

    iget-object v10, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->r:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    invoke-interface {v10, v3}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v11, v3

    check-cast v11, Ljava/lang/Integer;

    if-eqz v11, :cond_11

    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v9}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v10

    invoke-virtual {v2, v3, v10}, Lcom/honeyspace/ui/common/model/ChangeDialer;->needToChangeDialer(ILcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v2

    if-eqz v2, :cond_11

    invoke-virtual {v9}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v2

    iput-object v11, v0, Ljc/p0;->j:Ljava/lang/Object;

    iput-object v9, v0, Ljc/p0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput v3, v0, Ljc/p0;->h:I

    iput v7, v0, Ljc/p0;->i:I

    invoke-static {v9, v3, v2, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->c(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_10

    return-object v1

    :cond_10
    move v2, v3

    move-object v10, v9

    :goto_6
    iget-object v3, v10, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->q:Lcom/honeyspace/ui/common/model/ChangeDialer;

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v12

    invoke-virtual {v3, v2, v12}, Lcom/honeyspace/ui/common/model/ChangeDialer;->saveCurrentSetDialerPref(ILcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->F()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    iput-object v11, v0, Ljc/p0;->j:Ljava/lang/Object;

    iput-object v8, v0, Ljc/p0;->e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    iput v4, v0, Ljc/p0;->i:I

    invoke-static {v10, v2, v3, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->p(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;ILcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_11

    return-object v1

    :cond_11
    :goto_7
    iget-object v1, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object v1

    iget-boolean v2, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "load hotseat succeeded("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v9, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v1, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v2, 0x0

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v1, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    invoke-static {v9}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    new-instance v2, Ljc/r;

    invoke-direct {v2, v7, v9}, Ljc/r;-><init>(ILcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;)V

    iget-object v3, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    iget-object v4, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->M:Ljava/lang/String;

    invoke-virtual {v3, v4, v1, v2}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->runPendingPackageOperation(Ljava/lang/String;Lkotlinx/coroutines/CoroutineScope;Lbn/f;)V

    iget-boolean v0, v0, Ljc/p0;->l:Z

    if-eqz v0, :cond_12

    iget-boolean v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    if-nez v0, :cond_12

    invoke-static {v9}, Landroidx/lifecycle/ViewModelKt;->getViewModelScope(Landroidx/lifecycle/ViewModel;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljc/o0;

    invoke-direct {v4, v9, v8}, Ljc/o0;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_12
    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u0:Lum/a;

    if-eqz v0, :cond_1a

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    iput-object v8, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u0:Lum/a;

    goto/16 :goto_8

    :cond_13
    instance-of v0, v2, Lcom/honeyspace/ui/common/Outcome$Failure;

    if-eqz v0, :cond_14

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    const/4 v1, 0x0

    invoke-static {v1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iput-object v8, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->u0:Lum/a;

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    check-cast v2, Lcom/honeyspace/ui/common/Outcome$Failure;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/Outcome$Failure;->getE()Ljava/lang/Throwable;

    move-result-object v2

    invoke-static {v2}, Lk9/c;->S0(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "load hotseat items failed("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ") "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_8

    :cond_14
    instance-of v0, v2, Lcom/honeyspace/ui/common/Outcome$Progress;

    if-eqz v0, :cond_19

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_15

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j0:Lkotlinx/coroutines/flow/MutableStateFlow;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->P:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->j:Lcom/honeyspace/ui/common/model/PackageEventOperator;

    invoke-virtual {v0}, Lcom/honeyspace/ui/common/model/PackageEventOperator;->clearJobs()V

    :cond_15
    check-cast v2, Lcom/honeyspace/ui/common/Outcome$Progress;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/Outcome$Progress;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfc/i;

    const-string v1, "load hotseat progress("

    if-eqz v0, :cond_18

    instance-of v2, v0, Lfc/f;

    if-eqz v2, :cond_16

    move-object v2, v0

    check-cast v2, Lfc/f;

    iget-object v2, v2, Lfc/f;->j:Lcom/honeyspace/sdk/source/entity/FolderItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getFolderEvent()Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;

    move-result-object v2

    new-instance v3, Ljc/q;

    const/4 v4, 0x4

    invoke-direct {v3, v9, v4}, Ljc/q;-><init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;I)V

    invoke-virtual {v2, v3}, Lcom/honeyspace/sdk/source/entity/FolderItem$FolderEvent;->setRemoveFolder(Lum/e;)V

    :cond_16
    instance-of v2, v0, Lfc/d;

    if-eqz v2, :cond_17

    move-object v2, v0

    check-cast v2, Lfc/d;

    iget-object v2, v2, Lfc/d;->j:Lcom/honeyspace/sdk/source/entity/AppsButtonItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppsButtonItem;->getLabel()Landroidx/lifecycle/MutableLiveData;

    move-result-object v2

    iget-object v3, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f13005c

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_17
    const/4 v2, -0x1

    invoke-virtual {v9, v2, v0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->t(ILfc/i;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_18
    iget-object v0, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->o:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v0}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object v0

    iget-boolean v2, v9, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->X:Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v9, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_8

    :cond_19
    instance-of v0, v2, Lcom/honeyspace/ui/common/Outcome$PartialComplete;

    :cond_1a
    :goto_8
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
