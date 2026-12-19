.class public final Lf9/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public final b:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public final c:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final d:Lf9/s;

.field public final e:Ljava/lang/String;

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:Z

.field public final j:Z

.field public k:I

.field public l:Z

.field public final m:I

.field public final n:I

.field public final o:I

.field public final p:I

.field public q:I

.field public r:I

.field public final s:[Ljava/lang/Integer;

.field public final t:[Ljava/lang/Integer;

.field public final u:[Ljava/lang/Integer;

.field public final v:Lkotlinx/coroutines/flow/MutableSharedFlow;


# direct methods
.method public constructor <init>(Lkotlinx/coroutines/CoroutineScope;Lcom/honeyspace/sdk/source/PreferenceDataSource;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/CoverSyncHelper;Lf9/s;)V
    .locals 20
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    const-string v5, "spaceScope"

    move-object/from16 v6, p1

    invoke-static {v6, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "preferenceDataSource"

    invoke-static {v1, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "honeySpaceInfo"

    invoke-static {v2, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "coverSyncHelper"

    invoke-static {v3, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "foldStateManager"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, v0, Lf9/f;->a:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object v2, v0, Lf9/f;->b:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object v3, v0, Lf9/f;->c:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iput-object v4, v0, Lf9/f;->d:Lf9/s;

    const-string v1, "AppGridManager"

    iput-object v1, v0, Lf9/f;->e:Ljava/lang/String;

    const/4 v1, 0x3

    iput v1, v0, Lf9/f;->f:I

    const/16 v2, 0xc

    iput v2, v0, Lf9/f;->g:I

    iput v1, v0, Lf9/f;->h:I

    sget-object v4, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v5

    iput-boolean v5, v0, Lf9/f;->i:Z

    invoke-virtual {v4}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v4

    iput-boolean v4, v0, Lf9/f;->j:Z

    const/4 v4, -0x1

    iput v4, v0, Lf9/f;->k:I

    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iput v5, v0, Lf9/f;->m:I

    iput v5, v0, Lf9/f;->n:I

    const/16 v8, 0x8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iput v8, v0, Lf9/f;->o:I

    const/4 v10, 0x6

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    iput v10, v0, Lf9/f;->p:I

    iput v4, v0, Lf9/f;->q:I

    iput v4, v0, Lf9/f;->r:I

    const/4 v4, 0x5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-array v13, v4, [Ljava/lang/Integer;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/4 v15, 0x0

    aput-object v14, v13, v15

    const/4 v14, 0x1

    aput-object v7, v13, v14

    const/16 v16, 0x2

    aput-object v12, v13, v16

    aput-object v11, v13, v1

    const/4 v8, 0x7

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    aput-object v17, v13, v5

    iput-object v13, v0, Lf9/f;->s:[Ljava/lang/Integer;

    const/16 v13, 0x9

    new-array v2, v13, [Ljava/lang/Integer;

    aput-object v7, v2, v15

    aput-object v12, v2, v14

    aput-object v11, v2, v16

    aput-object v17, v2, v1

    aput-object v9, v2, v5

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v2, v4

    const/16 v13, 0xa

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    aput-object v13, v2, v10

    const/16 v18, 0xb

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    aput-object v18, v2, v8

    const/16 v18, 0xc

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const/16 v19, 0x8

    aput-object v18, v2, v19

    iput-object v2, v0, Lf9/f;->t:[Ljava/lang/Integer;

    new-array v2, v10, [Ljava/lang/Integer;

    aput-object v7, v2, v15

    aput-object v12, v2, v14

    aput-object v11, v2, v16

    aput-object v17, v2, v1

    aput-object v9, v2, v5

    aput-object v13, v2, v4

    iput-object v2, v0, Lf9/f;->u:[Ljava/lang/Integer;

    const/4 v2, 0x0

    invoke-static {v15, v15, v2, v8, v2}, Lkotlinx/coroutines/flow/SharedFlowKt;->MutableSharedFlow$default(IILkotlinx/coroutines/channels/BufferOverflow;ILjava/lang/Object;)Lkotlinx/coroutines/flow/MutableSharedFlow;

    move-result-object v4

    iput-object v4, v0, Lf9/f;->v:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-virtual/range {p0 .. p0}, Lf9/f;->a()V

    invoke-static {v3, v15, v14, v2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    if-ne v3, v4, :cond_0

    move v1, v15

    :cond_0
    iput v1, v0, Lf9/f;->k:I

    const/4 v1, 0x0

    const/4 v3, 0x0

    new-instance v4, Lf9/d;

    invoke-direct {v4, v0, v2}, Lf9/d;-><init>(Lf9/f;Lkotlin/coroutines/Continuation;)V

    const/4 v0, 0x3

    const/4 v2, 0x0

    move-object/from16 p0, p1

    move-object/from16 p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move/from16 p4, v0

    move-object/from16 p5, v2

    invoke-static/range {p0 .. p5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 10

    iget v0, p0, Lf9/f;->q:I

    iput v0, p0, Lf9/f;->r:I

    iget-object v0, p0, Lf9/f;->c:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-virtual {v0}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result v0

    const/4 v1, 0x1

    iget v2, p0, Lf9/f;->h:I

    if-eqz v0, :cond_0

    iget v0, p0, Lf9/f;->k:I

    if-ne v0, v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v3, p0, Lf9/f;->e:Ljava/lang/String;

    if-eqz v0, :cond_1

    const-string v1, "full sync state"

    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x2

    :cond_1
    iget-object v4, p0, Lf9/f;->b:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {v4}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result v4

    iget-boolean v5, p0, Lf9/f;->i:Z

    iget-object v6, p0, Lf9/f;->a:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v4, :cond_4

    if-eqz v5, :cond_3

    iget v4, p0, Lf9/f;->k:I

    if-eqz v4, :cond_2

    if-eqz v0, :cond_3

    :cond_2
    invoke-interface {v6}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lf9/f;->q:I

    goto :goto_1

    :cond_3
    invoke-interface {v6}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lf9/f;->q:I

    goto :goto_1

    :cond_4
    if-eqz v5, :cond_6

    iget v4, p0, Lf9/f;->k:I

    if-eqz v4, :cond_5

    if-eqz v0, :cond_6

    :cond_5
    invoke-interface {v6}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lf9/f;->q:I

    goto :goto_1

    :cond_6
    invoke-interface {v6}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iput v0, p0, Lf9/f;->q:I

    :cond_7
    :goto_1
    iget v0, p0, Lf9/f;->q:I

    mul-int/2addr v0, v1

    iput v0, p0, Lf9/f;->q:I

    iget v1, p0, Lf9/f;->g:I

    if-le v1, v0, :cond_8

    goto :goto_2

    :cond_8
    move v0, v1

    :goto_2
    iget v1, p0, Lf9/f;->f:I

    if-ge v1, v0, :cond_9

    goto :goto_3

    :cond_9
    move v0, v1

    :goto_3
    iput v0, p0, Lf9/f;->q:I

    iget-boolean v1, p0, Lf9/f;->l:Z

    if-eqz v1, :cond_a

    iget v0, p0, Lf9/f;->m:I

    iput v0, p0, Lf9/f;->q:I

    goto :goto_4

    :cond_a
    iget-boolean v1, p0, Lf9/f;->j:Z

    if-eqz v1, :cond_b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v4, p0, Lf9/f;->t:[Ljava/lang/Integer;

    invoke-static {v0, v4}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    iget v0, p0, Lf9/f;->o:I

    iput v0, p0, Lf9/f;->q:I

    goto :goto_4

    :cond_b
    if-eqz v5, :cond_c

    iget v0, p0, Lf9/f;->k:I

    if-ne v0, v2, :cond_c

    iget v0, p0, Lf9/f;->q:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v2, p0, Lf9/f;->u:[Ljava/lang/Integer;

    invoke-static {v0, v2}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    iget v0, p0, Lf9/f;->p:I

    iput v0, p0, Lf9/f;->q:I

    goto :goto_4

    :cond_c
    if-nez v1, :cond_d

    if-nez v5, :cond_d

    iget v0, p0, Lf9/f;->q:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lf9/f;->s:[Ljava/lang/Integer;

    invoke-static {v0, v1}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    iget v0, p0, Lf9/f;->n:I

    iput v0, p0, Lf9/f;->q:I

    :cond_d
    :goto_4
    iget v0, p0, Lf9/f;->r:I

    iget v1, p0, Lf9/f;->q:I

    if-eq v0, v1, :cond_e

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    new-instance v7, Lf9/e;

    const/4 v0, 0x0

    invoke-direct {v7, p0, v0}, Lf9/e;-><init>(Lf9/f;Lkotlin/coroutines/Continuation;)V

    const/4 v8, 0x3

    const/4 v9, 0x0

    invoke-static/range {v4 .. v9}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_e
    iget v0, p0, Lf9/f;->q:I

    iget p0, p0, Lf9/f;->k:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "updateGrid() : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " fold="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
