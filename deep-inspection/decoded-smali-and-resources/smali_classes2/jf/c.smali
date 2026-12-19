.class public final Ljf/c;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Lkotlin/jvm/internal/x;

.field public j:Lmf/a;

.field public k:Ljf/q;

.field public l:Lcom/honeyspace/sdk/HoneyState;

.field public m:Ljava/util/Iterator;

.field public n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

.field public o:Ljava/util/Iterator;

.field public p:Llf/i0;

.field public q:I

.field public r:I

.field public synthetic s:Ljava/lang/Object;

.field public final synthetic t:Lmf/a;

.field public final synthetic u:Ljf/q;

.field public final synthetic v:I

.field public final synthetic w:I

.field public final synthetic x:Lcom/honeyspace/sdk/HoneyState;


# direct methods
.method public constructor <init>(Lmf/a;Ljf/q;IILcom/honeyspace/sdk/HoneyState;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljf/c;->t:Lmf/a;

    iput-object p2, p0, Ljf/c;->u:Ljf/q;

    iput p3, p0, Ljf/c;->v:I

    iput p4, p0, Ljf/c;->w:I

    iput-object p5, p0, Ljf/c;->x:Lcom/honeyspace/sdk/HoneyState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    new-instance v7, Ljf/c;

    iget-object v1, p0, Ljf/c;->t:Lmf/a;

    iget-object v2, p0, Ljf/c;->u:Ljf/q;

    iget v3, p0, Ljf/c;->v:I

    iget v4, p0, Ljf/c;->w:I

    iget-object v5, p0, Ljf/c;->x:Lcom/honeyspace/sdk/HoneyState;

    move-object v0, v7

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Ljf/c;-><init>(Lmf/a;Ljf/q;IILcom/honeyspace/sdk/HoneyState;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v7, Ljf/c;->s:Ljava/lang/Object;

    return-object v7
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/flow/FlowCollector;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ljf/c;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ljf/c;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ljf/c;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 31

    move-object/from16 v7, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v8

    iget v0, v7, Ljf/c;->r:I

    sget-object v9, Lmf/a;->e:Lmf/a;

    sget-object v10, Lmm/n;->a:Lmm/n;

    sget-object v11, Lmf/a;->j:Lmf/a;

    iget v12, v7, Ljf/c;->w:I

    iget-object v13, v7, Ljf/c;->t:Lmf/a;

    iget-object v14, v7, Ljf/c;->u:Ljf/q;

    packed-switch v0, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget-object v0, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/Collection;

    iget-object v1, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v2, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v3, 0x0

    move-object v6, v3

    move-object/from16 v3, p1

    goto/16 :goto_29

    :pswitch_1
    iget-object v0, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v1, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v2, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v3, v2

    move-object v2, v1

    move-object v1, v0

    move-object/from16 v0, p1

    goto/16 :goto_28

    :pswitch_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2a

    :pswitch_3
    iget-object v0, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/ui/common/Outcome$Companion;

    iget-object v1, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v2, 0x0

    move-object v3, v0

    move-object/from16 v0, p1

    goto/16 :goto_27

    :pswitch_4
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_26

    :pswitch_5
    iget v0, v7, Ljf/c;->q:I

    iget-object v1, v7, Ljf/c;->m:Ljava/util/Iterator;

    iget-object v2, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iget-object v3, v7, Ljf/c;->k:Ljf/q;

    iget-object v4, v7, Ljf/c;->j:Lmf/a;

    iget-object v5, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v6, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v6, Ljava/util/List;

    iget-object v12, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v12, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v13, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v13, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v14, 0x0

    goto/16 :goto_24

    :pswitch_6
    iget v0, v7, Ljf/c;->q:I

    iget-object v1, v7, Ljf/c;->p:Llf/i0;

    iget-object v2, v7, Ljf/c;->o:Ljava/util/Iterator;

    iget-object v3, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    iget-object v5, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iget-object v6, v7, Ljf/c;->k:Ljf/q;

    iget-object v12, v7, Ljf/c;->j:Lmf/a;

    iget-object v13, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v14, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v14, Ljava/util/List;

    iget-object v15, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v15, Lcom/honeyspace/sdk/database/field/DisplayType;

    move/from16 v16, v0

    iget-object v0, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/16 v17, 0x0

    :goto_0
    move-object/from16 p0, v0

    goto/16 :goto_17

    :pswitch_7
    iget v0, v7, Ljf/c;->q:I

    iget-object v1, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v2, v7, Ljf/c;->m:Ljava/util/Iterator;

    iget-object v3, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iget-object v4, v7, Ljf/c;->k:Ljf/q;

    iget-object v5, v7, Ljf/c;->j:Lmf/a;

    iget-object v6, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v12, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v14, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v14, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v15, 0x0

    move-object/from16 v24, v9

    move-object v9, v8

    move-object/from16 v8, p1

    goto/16 :goto_15

    :pswitch_8
    iget v0, v7, Ljf/c;->q:I

    iget-object v1, v7, Ljf/c;->p:Llf/i0;

    iget-object v2, v7, Ljf/c;->o:Ljava/util/Iterator;

    iget-object v3, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    iget-object v5, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iget-object v6, v7, Ljf/c;->k:Ljf/q;

    iget-object v12, v7, Ljf/c;->j:Lmf/a;

    iget-object v13, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v14, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v14, Ljava/util/List;

    iget-object v15, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v15, Lcom/honeyspace/sdk/database/field/DisplayType;

    move/from16 v16, v0

    iget-object v0, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/16 v17, 0x0

    move/from16 p0, v16

    move-object/from16 v16, v15

    move-object v15, v0

    goto/16 :goto_1e

    :pswitch_9
    iget v0, v7, Ljf/c;->q:I

    iget-object v1, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v2, v7, Ljf/c;->m:Ljava/util/Iterator;

    iget-object v3, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iget-object v4, v7, Ljf/c;->k:Ljf/q;

    iget-object v5, v7, Ljf/c;->j:Lmf/a;

    iget-object v6, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v12, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v14, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v14, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v15, 0x0

    move-object/from16 v25, v4

    move-object/from16 v4, p1

    goto/16 :goto_1c

    :pswitch_a
    iget v0, v7, Ljf/c;->q:I

    iget-object v1, v7, Ljf/c;->p:Llf/i0;

    iget-object v2, v7, Ljf/c;->o:Ljava/util/Iterator;

    iget-object v3, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    iget-object v5, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iget-object v6, v7, Ljf/c;->k:Ljf/q;

    iget-object v12, v7, Ljf/c;->j:Lmf/a;

    iget-object v13, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v14, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v14, Ljava/util/List;

    iget-object v15, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v15, Lcom/honeyspace/sdk/database/field/DisplayType;

    move/from16 v16, v0

    iget-object v0, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/16 v17, 0x0

    move-object/from16 p0, v0

    move-object/from16 v29, v9

    move-object v9, v1

    move/from16 v1, v16

    move-object/from16 v16, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move-object/from16 v10, v29

    goto/16 :goto_14

    :pswitch_b
    iget v0, v7, Ljf/c;->q:I

    iget-object v1, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iget-object v2, v7, Ljf/c;->m:Ljava/util/Iterator;

    iget-object v3, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iget-object v4, v7, Ljf/c;->k:Ljf/q;

    iget-object v5, v7, Ljf/c;->j:Lmf/a;

    iget-object v6, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v12, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v12, Ljava/util/List;

    iget-object v13, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v13, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v14, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v14, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v15, 0x0

    move-object/from16 v24, v9

    move-object v9, v8

    move-object/from16 v8, p1

    goto/16 :goto_12

    :pswitch_c
    iget-object v0, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iget-object v1, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    iget-object v2, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v3, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v3, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v4, 0x0

    goto/16 :goto_e

    :pswitch_d
    iget-object v0, v7, Ljf/c;->h:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    iget-object v1, v7, Ljf/c;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/database/field/DisplayType;

    iget-object v2, v7, Ljf/c;->s:Ljava/lang/Object;

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    const/4 v3, 0x1

    const/4 v4, 0x0

    goto/16 :goto_6

    :pswitch_e
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v7, Ljf/c;->s:Ljava/lang/Object;

    move-object v2, v0

    check-cast v2, Lkotlinx/coroutines/flow/FlowCollector;

    iget v0, v7, Ljf/c;->v:I

    if-ne v13, v11, :cond_0

    iget v1, v14, Ljf/q;->L:I

    const/4 v3, -0x1

    if-ne v1, v3, :cond_1

    :cond_0
    iput v0, v14, Ljf/q;->L:I

    :cond_1
    iget-object v1, v14, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v1, v0}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(I)Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getDisplayType()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    iget-object v1, v14, Ljf/q;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v1, v4, v5, v3}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCurrentDisplay$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v1

    move v3, v4

    :goto_2
    iget-object v4, v14, Ljf/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v4, v0, v1}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyGroupData(ILcom/honeyspace/sdk/database/field/DisplayType;)Ljava/util/List;

    move-result-object v4

    if-eq v13, v11, :cond_4

    iget-object v5, v14, Ljf/q;->z:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v14}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v6

    invoke-virtual {v5, v3, v6}, Lcom/honeyspace/ui/common/model/ChangeMessage;->needToChangeMessage(ZLcom/honeyspace/sdk/database/field/DisplayType;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    :goto_3
    iput-boolean v3, v14, Ljf/q;->I:Z

    invoke-virtual {v13}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v3

    iget v5, v14, Ljf/q;->L:I

    iget-boolean v6, v14, Ljf/q;->G:Z

    if-eqz v6, :cond_5

    const-string v6, "HomeOnly mode."

    goto :goto_4

    :cond_5
    const-string v6, "HomeAndApps mode."

    :goto_4
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " load workspace("

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " - "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ") item for "

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v13}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " - GET : "

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v14, v3}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_5

    :cond_6
    iget-object v0, v14, Ljf/q;->k:Lcom/honeyspace/sdk/source/HoneySpacePackageSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getActiveItems()Ljava/util/List;

    move-result-object v3

    iput-object v3, v14, Ljf/q;->J:Ljava/util/List;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/HoneySpacePackageSource;->getHiddenItems()Ljava/util/List;

    move-result-object v0

    iput-object v0, v14, Ljf/q;->K:Ljava/util/List;

    sget-object v0, Lmf/a;->h:Lmf/a;

    if-eq v13, v0, :cond_a

    sget-object v0, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v15, 0x2

    invoke-static {v0, v3, v6, v15, v5}, Lcom/honeyspace/ui/common/Outcome$Companion;->start$default(Lcom/honeyspace/ui/common/Outcome$Companion;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v0

    iput-object v2, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v1, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v4, v7, Ljf/c;->h:Ljava/lang/Object;

    const/4 v3, 0x1

    iput v3, v7, Ljf/c;->r:I

    invoke-interface {v2, v0, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_7

    return-object v8

    :cond_7
    move-object v0, v4

    move v4, v6

    :goto_6
    iget-boolean v5, v14, Ljf/q;->G:Z

    if-eqz v5, :cond_9

    if-eq v13, v11, :cond_8

    goto :goto_7

    :cond_8
    move v3, v4

    :goto_7
    const/4 v5, 0x4

    invoke-static {v14, v0, v3, v5}, Ljf/q;->m(Ljf/q;Ljava/util/List;ZI)Ljava/util/ArrayList;

    :cond_9
    move-object v15, v0

    move-object v6, v1

    move-object v5, v2

    goto :goto_8

    :cond_a
    const/4 v0, 0x0

    move-object v6, v1

    move-object v5, v2

    move-object v15, v4

    move v4, v0

    :goto_8
    new-instance v3, Lkotlin/jvm/internal/x;

    invoke-direct {v3}, Lkotlin/jvm/internal/x;-><init>()V

    if-ltz v12, :cond_b

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v0

    if-ge v12, v0, :cond_b

    move v0, v12

    goto :goto_9

    :cond_b
    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    if-ne v6, v0, :cond_d

    iget-object v0, v14, Ljf/q;->p:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultCoverHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    if-eqz v0, :cond_c

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_9

    :cond_c
    move v0, v4

    goto :goto_9

    :cond_d
    iget-object v0, v14, Ljf/q;->p:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-interface {v0}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getDefaultHomePage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    invoke-interface {v0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_9
    iput v0, v3, Lkotlin/jvm/internal/x;->e:I

    invoke-interface {v15}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v2

    move-object/from16 p1, v0

    iget v0, v3, Lkotlin/jvm/internal/x;->e:I

    if-ne v2, v0, :cond_e

    const/4 v0, 0x1

    goto :goto_b

    :cond_e
    move v0, v4

    :goto_b
    if-eqz v0, :cond_f

    goto :goto_c

    :cond_f
    move-object/from16 v0, p1

    goto :goto_a

    :cond_10
    const/4 v1, 0x0

    :goto_c
    if-nez v1, :cond_14

    iget v0, v3, Lkotlin/jvm/internal/x;->e:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wrong default page "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v14, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {v15}, Lnm/m;->I0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v4

    :cond_11
    iput v4, v3, Lkotlin/jvm/internal/x;->e:I

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->getDISPLAY_COVER()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    if-ne v6, v0, :cond_12

    const-string v0, "pref_default_cover_home_page"

    goto :goto_d

    :cond_12
    const-string v0, "pref_default_home_page"

    :goto_d
    move-object v1, v0

    iget-object v0, v14, Ljf/q;->p:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget v2, v3, Lkotlin/jvm/internal/x;->e:I

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v16, 0x4

    const/16 v17, 0x0

    iput-object v5, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v6, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v15, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    const/4 v4, 0x2

    iput v4, v7, Ljf/c;->r:I

    const/16 v18, 0x0

    move-object/from16 v19, v3

    const/4 v3, 0x0

    move-object/from16 v4, p0

    move-object/from16 v20, v5

    move/from16 v5, v16

    move-object/from16 v16, v6

    move-object/from16 v6, v17

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/sdk/source/PreferenceDataSource$DefaultImpls;->save$default(Lcom/honeyspace/sdk/source/PreferenceDataSource;Ljava/lang/String;Ljava/lang/Object;Lcom/honeyspace/sdk/database/field/DisplayType;Lkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_13

    return-object v8

    :cond_13
    move-object v1, v15

    move-object/from16 v2, v16

    move/from16 v4, v18

    move-object/from16 v0, v19

    move-object/from16 v3, v20

    :goto_e
    move-object v15, v1

    move-object v6, v2

    move-object v5, v3

    move-object v3, v0

    goto :goto_f

    :cond_14
    move-object/from16 v19, v3

    move-object/from16 v20, v5

    move-object/from16 v16, v6

    :goto_f
    iget-object v0, v14, Ljf/q;->y:Lcom/honeyspace/common/utils/CoverSyncHelper;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v3, Lkotlin/jvm/internal/x;->e:I

    if-ne v13, v11, :cond_15

    const/16 v16, 0x1

    move-object/from16 p1, v5

    move/from16 v5, v16

    goto :goto_10

    :cond_15
    move-object/from16 p1, v5

    move v5, v4

    :goto_10
    invoke-virtual {v0, v1, v2, v5}, Lcom/honeyspace/common/utils/CoverSyncHelper;->getCoverSyncPlusPageRank(IIZ)I

    move-result v0

    iget v1, v3, Lkotlin/jvm/internal/x;->e:I

    const-string v2, "load workspace default page : "

    const-string v5, " first load page : "

    move-object/from16 v16, v6

    const-string v6, " cover sync plus page "

    invoke-static {v2, v1, v5, v12, v6}, Landroid/support/v4/media/e;->s(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v14, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 v1, 0x2

    new-array v1, v1, [Lum/c;

    new-instance v2, Ljc/q1;

    const/16 v5, 0x8

    invoke-direct {v2, v5, v3}, Ljc/q1;-><init>(ILjava/lang/Object;)V

    aput-object v2, v1, v4

    sget-object v2, Ljc/c0;->C:Ljc/c0;

    const/4 v5, 0x1

    aput-object v2, v1, v5

    invoke-static {v1}, Lgi/k;->p([Lum/c;)Lcom/honeyspace/ui/common/widget/c;

    move-result-object v1

    invoke-static {v15, v1}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object v2, v7, Ljf/c;->x:Lcom/honeyspace/sdk/HoneyState;

    move-object v6, v3

    move/from16 v17, v4

    move-object v12, v15

    move-object/from16 v3, v16

    move-object v4, v2

    move-object v15, v8

    move-object/from16 v16, v10

    move-object v10, v14

    move-object v2, v1

    move-object v14, v9

    move-object/from16 v1, p1

    move-object/from16 v29, v13

    move-object v13, v11

    move-object/from16 v11, v29

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v11}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    if-eqz v8, :cond_20

    if-eq v8, v5, :cond_1b

    const/4 v5, 0x3

    move-object/from16 p0, v13

    const/4 v13, 0x2

    if-eq v8, v13, :cond_17

    if-eq v8, v5, :cond_16

    move-object v13, v1

    move-object v1, v2

    move-object v2, v4

    move-object v5, v6

    move-object v4, v11

    move-object v6, v12

    move-object v8, v15

    move-object/from16 v11, p0

    move-object v12, v3

    move-object v3, v10

    move-object v10, v9

    move-object v9, v14

    move/from16 v14, v17

    goto/16 :goto_1f

    :cond_16
    move-object/from16 v23, p0

    move-object/from16 v26, v2

    move-object/from16 v18, v4

    move-object/from16 p0, v9

    move-object v4, v10

    move-object/from16 v27, v11

    move-object v5, v12

    goto/16 :goto_19

    :cond_17
    iget-object v13, v10, Ljf/q;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v1, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v12, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v6, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v11, v7, Ljf/c;->j:Lmf/a;

    iput-object v10, v7, Ljf/c;->k:Ljf/q;

    iput-object v4, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v2, v7, Ljf/c;->m:Ljava/util/Iterator;

    iput-object v9, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput v0, v7, Ljf/c;->q:I

    iput v5, v7, Ljf/c;->r:I

    invoke-virtual {v10}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v5

    const/16 v18, 0x0

    new-instance v8, Ljf/h;

    const/16 v19, 0x0

    move-object/from16 p1, v8

    move-object/from16 v20, v9

    move-object v9, v4

    move-object/from16 v21, v10

    move-object/from16 v10, v20

    move-object/from16 v22, v11

    move-object v11, v5

    move-object v5, v12

    move-object/from16 v12, v21

    move-object/from16 v23, p0

    move-object/from16 p0, v13

    move-object/from16 v13, v19

    move-object/from16 v24, v14

    move-object/from16 v14, p0

    move-object/from16 v19, v2

    move-object v2, v15

    move/from16 v15, v18

    invoke-direct/range {v8 .. v15}, Ljf/h;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;Lkotlin/coroutines/CoroutineContext;Z)V

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    invoke-static {v8, v9, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_18

    return-object v2

    :cond_18
    move-object v14, v1

    move-object v9, v2

    move-object v13, v3

    move-object v3, v4

    move-object v12, v5

    move-object/from16 v10, v16

    move/from16 v15, v17

    move-object/from16 v2, v19

    move-object/from16 v1, v20

    move-object/from16 v4, v21

    move-object/from16 v5, v22

    move-object/from16 v11, v23

    :goto_12
    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move/from16 v17, v15

    move-object v15, v13

    move-object v13, v6

    move-object v6, v4

    move-object v4, v2

    move-object v2, v8

    move-object v8, v9

    move-object/from16 v9, v24

    move-object/from16 v29, v1

    move v1, v0

    move-object v0, v14

    move-object v14, v12

    move-object v12, v5

    move-object v5, v3

    move-object/from16 v3, v29

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 p0, v9

    move-object/from16 v9, v16

    check-cast v9, Llf/i0;

    move-object/from16 p1, v10

    sget-object v10, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v10, v9}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v10

    iput-object v0, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v15, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v14, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v13, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v12, v7, Ljf/c;->j:Lmf/a;

    iput-object v6, v7, Ljf/c;->k:Ljf/q;

    iput-object v5, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    iput-object v3, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v2, v7, Ljf/c;->o:Ljava/util/Iterator;

    iput-object v9, v7, Ljf/c;->p:Llf/i0;

    iput v1, v7, Ljf/c;->q:I

    move/from16 v16, v1

    const/4 v1, 0x4

    iput v1, v7, Ljf/c;->r:I

    invoke-interface {v0, v10, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v8, :cond_19

    return-object v8

    :cond_19
    move-object/from16 v10, p0

    move-object/from16 p0, v0

    move/from16 v1, v16

    move-object/from16 v16, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object/from16 v11, p1

    :goto_14
    new-instance v0, Ljava/lang/StringBuilder;

    move/from16 p1, v1

    const-string v1, "all loading item Added : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object v9, v10

    move-object v10, v11

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object v14, v15

    move-object/from16 v15, v16

    goto :goto_13

    :cond_1a
    move/from16 v16, v1

    move-object/from16 p0, v9

    move-object/from16 p1, v10

    move-object v10, v3

    move-object v1, v4

    move-object v2, v5

    move-object v3, v6

    move-object v4, v12

    move-object v5, v13

    move-object v6, v14

    move-object v12, v15

    move/from16 v14, v17

    move-object v13, v0

    move/from16 v0, v16

    move-object/from16 v16, p1

    goto/16 :goto_1f

    :cond_1b
    move-object/from16 v19, v2

    move-object/from16 v20, v9

    move-object/from16 v21, v10

    move-object/from16 v22, v11

    move-object v5, v12

    move-object/from16 v23, v13

    move-object/from16 v24, v14

    move-object v2, v15

    invoke-virtual/range {v20 .. v20}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v8

    iget v9, v6, Lkotlin/jvm/internal/x;->e:I

    if-eq v8, v9, :cond_1f

    const/4 v8, -0x1

    if-eq v0, v8, :cond_1c

    invoke-virtual/range {v20 .. v20}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v8

    if-ne v8, v0, :cond_1c

    goto/16 :goto_18

    :cond_1c
    move-object/from16 v15, v21

    iget-object v14, v15, Ljf/q;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    iput-object v1, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v5, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v6, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    move-object/from16 v13, v22

    iput-object v13, v7, Ljf/c;->j:Lmf/a;

    iput-object v15, v7, Ljf/c;->k:Ljf/q;

    iput-object v4, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    move-object/from16 v12, v19

    iput-object v12, v7, Ljf/c;->m:Ljava/util/Iterator;

    move-object/from16 v11, v20

    iput-object v11, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput v0, v7, Ljf/c;->q:I

    const/4 v8, 0x7

    iput v8, v7, Ljf/c;->r:I

    invoke-virtual {v15}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v18

    const/16 v19, 0x0

    new-instance v10, Ljf/h;

    const/16 v20, 0x0

    move-object v8, v10

    move-object v9, v4

    move-object/from16 v25, v10

    move-object v10, v11

    move-object/from16 p0, v11

    move-object/from16 v11, v18

    move-object/from16 v26, v12

    move-object v12, v15

    move-object/from16 v27, v13

    move-object/from16 v13, v20

    move-object/from16 p1, v14

    move-object/from16 v18, v4

    move-object v4, v15

    move/from16 v15, v19

    invoke-direct/range {v8 .. v15}, Ljf/h;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;Lkotlin/coroutines/CoroutineContext;Z)V

    move-object/from16 v8, p1

    move-object/from16 v9, v25

    invoke-static {v8, v9, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v2, :cond_1d

    return-object v2

    :cond_1d
    move-object v14, v1

    move-object v9, v2

    move-object v13, v3

    move-object v12, v5

    move-object/from16 v10, v16

    move/from16 v15, v17

    move-object/from16 v3, v18

    move-object/from16 v11, v23

    move-object/from16 v2, v26

    move-object/from16 v5, v27

    move-object/from16 v1, p0

    :goto_15
    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move/from16 v17, v15

    move-object v15, v13

    move-object v13, v6

    move-object v6, v4

    move-object v4, v2

    move-object v2, v8

    move-object v8, v9

    move-object/from16 v9, v24

    move-object/from16 v29, v1

    move v1, v0

    move-object v0, v14

    move-object v14, v12

    move-object v12, v5

    move-object v5, v3

    move-object/from16 v3, v29

    :goto_16
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_1a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 p0, v9

    move-object/from16 v9, v16

    check-cast v9, Llf/i0;

    move-object/from16 p1, v10

    sget-object v10, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v10, v9}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v10

    iput-object v0, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v15, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v14, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v13, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v12, v7, Ljf/c;->j:Lmf/a;

    iput-object v6, v7, Ljf/c;->k:Ljf/q;

    iput-object v5, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    iput-object v3, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v2, v7, Ljf/c;->o:Ljava/util/Iterator;

    iput-object v9, v7, Ljf/c;->p:Llf/i0;

    iput v1, v7, Ljf/c;->q:I

    move/from16 v16, v1

    const/16 v1, 0x8

    iput v1, v7, Ljf/c;->r:I

    invoke-interface {v0, v10, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v8, :cond_1e

    return-object v8

    :cond_1e
    move-object/from16 v10, p1

    move-object v1, v9

    move-object/from16 v9, p0

    goto/16 :goto_0

    :goto_17
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 p1, v2

    const-string v2, "others loading item Added : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    move/from16 v1, v16

    goto :goto_16

    :cond_1f
    :goto_18
    move-object/from16 v18, v4

    move-object/from16 v26, v19

    move-object/from16 v4, v21

    move-object/from16 v27, v22

    goto :goto_1a

    :cond_20
    move-object/from16 v26, v2

    move-object/from16 v18, v4

    move-object/from16 p0, v9

    move-object v4, v10

    move-object/from16 v27, v11

    move-object v5, v12

    move-object/from16 v23, v13

    :goto_19
    move-object/from16 v24, v14

    move-object v2, v15

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v8

    iget v9, v6, Lkotlin/jvm/internal/x;->e:I

    if-eq v8, v9, :cond_22

    const/4 v8, -0x1

    if-eq v0, v8, :cond_21

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v8

    if-eq v8, v0, :cond_22

    :cond_21
    :goto_1a
    move-object v15, v2

    move-object v10, v4

    move-object v12, v5

    move-object/from16 v4, v18

    move-object/from16 v13, v23

    move-object/from16 v14, v24

    move-object/from16 v2, v26

    move-object/from16 v11, v27

    goto/16 :goto_25

    :cond_22
    iget-object v15, v4, Ljf/q;->o:Lkotlinx/coroutines/CoroutineDispatcher;

    move-object/from16 v13, v23

    move-object/from16 v14, v27

    if-ne v14, v13, :cond_23

    const/4 v8, 0x1

    move/from16 v19, v8

    goto :goto_1b

    :cond_23
    move/from16 v19, v17

    :goto_1b
    iput-object v1, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v5, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v6, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v14, v7, Ljf/c;->j:Lmf/a;

    iput-object v4, v7, Ljf/c;->k:Ljf/q;

    move-object/from16 v12, v18

    iput-object v12, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    move-object/from16 v11, v26

    iput-object v11, v7, Ljf/c;->m:Ljava/util/Iterator;

    move-object/from16 v10, p0

    iput-object v10, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput v0, v7, Ljf/c;->q:I

    const/4 v8, 0x5

    iput v8, v7, Ljf/c;->r:I

    new-instance v9, Ljf/h;

    const/16 v18, 0x0

    move-object v8, v9

    move-object/from16 v28, v9

    move-object v9, v12

    move-object/from16 v20, v10

    move-object/from16 v21, v11

    move-object v11, v3

    move-object/from16 v22, v12

    move-object v12, v4

    move/from16 v23, v0

    move-object v0, v13

    move-object/from16 v13, v18

    move-object/from16 v18, v14

    move-object v14, v15

    move-object/from16 v25, v4

    move-object v4, v15

    move/from16 v15, v19

    invoke-direct/range {v8 .. v15}, Ljf/h;-><init>(Lcom/honeyspace/sdk/HoneyState;Lcom/honeyspace/sdk/database/entity/ItemGroupData;Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;Lkotlin/coroutines/CoroutineContext;Z)V

    move-object/from16 v8, v28

    invoke-static {v4, v8, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v2, :cond_24

    return-object v2

    :cond_24
    move-object v11, v0

    move-object v14, v1

    move-object v8, v2

    move-object v13, v3

    move-object v12, v5

    move-object/from16 v10, v16

    move/from16 v15, v17

    move-object/from16 v5, v18

    move-object/from16 v1, v20

    move-object/from16 v2, v21

    move-object/from16 v3, v22

    move/from16 v0, v23

    move-object/from16 v9, v24

    :goto_1c
    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move/from16 v17, v15

    move-object v15, v13

    move-object v13, v6

    move-object/from16 v6, v25

    move-object/from16 v29, v3

    move-object v3, v1

    move-object v1, v12

    move-object v12, v5

    move-object/from16 v5, v29

    move-object/from16 v30, v4

    move-object v4, v2

    move-object/from16 v2, v30

    :goto_1d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_26

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 p0, v9

    move-object/from16 v9, v16

    check-cast v9, Llf/i0;

    move-object/from16 p1, v10

    sget-object v10, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v10, v9}, Lcom/honeyspace/ui/common/Outcome$Companion;->loading(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v10

    iput-object v14, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v15, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v1, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v13, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v12, v7, Ljf/c;->j:Lmf/a;

    iput-object v6, v7, Ljf/c;->k:Ljf/q;

    iput-object v5, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    iput-object v3, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v2, v7, Ljf/c;->o:Ljava/util/Iterator;

    iput-object v9, v7, Ljf/c;->p:Llf/i0;

    iput v0, v7, Ljf/c;->q:I

    move/from16 v16, v0

    const/4 v0, 0x6

    iput v0, v7, Ljf/c;->r:I

    invoke-interface {v14, v10, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_25

    return-object v8

    :cond_25
    move-object/from16 v10, p1

    move-object/from16 v29, v9

    move-object/from16 v9, p0

    move/from16 p0, v16

    move-object/from16 v16, v15

    move-object v15, v14

    move-object v14, v1

    move-object/from16 v1, v29

    :goto_1e
    new-instance v0, Ljava/lang/StringBuilder;

    move-object/from16 p1, v2

    const-string v2, "default loading item Added : "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    move/from16 v0, p0

    move-object/from16 v2, p1

    move-object v1, v14

    move-object v14, v15

    move-object/from16 v15, v16

    goto :goto_1d

    :cond_26
    move/from16 v16, v0

    move-object/from16 p0, v9

    move-object/from16 p1, v10

    move-object v10, v3

    move-object v2, v5

    move-object v3, v6

    move-object v5, v13

    move-object v13, v14

    move/from16 v14, v17

    move-object/from16 v16, p1

    move-object v6, v1

    move-object v1, v4

    move-object v4, v12

    move-object v12, v15

    :goto_1f
    if-ne v4, v9, :cond_2a

    const/4 v15, -0x1

    if-eq v0, v15, :cond_28

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v15

    if-ne v15, v0, :cond_27

    goto :goto_21

    :cond_27
    move-object/from16 v17, v9

    goto :goto_20

    :cond_28
    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v15

    move-object/from16 v17, v9

    iget v9, v5, Lkotlin/jvm/internal/x;->e:I

    if-ne v15, v9, :cond_29

    goto :goto_22

    :cond_29
    :goto_20
    move v9, v14

    goto :goto_23

    :cond_2a
    :goto_21
    move-object/from16 v17, v9

    :goto_22
    const/4 v9, 0x1

    :goto_23
    sget-object v15, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v10

    invoke-virtual {v15, v10, v9}, Lcom/honeyspace/ui/common/Outcome$Companion;->pageLoadingComplete(IZ)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v9

    iput-object v13, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v12, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v6, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v5, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v4, v7, Ljf/c;->j:Lmf/a;

    iput-object v3, v7, Ljf/c;->k:Ljf/q;

    iput-object v2, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v1, v7, Ljf/c;->m:Ljava/util/Iterator;

    const/4 v10, 0x0

    iput-object v10, v7, Ljf/c;->n:Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    iput-object v10, v7, Ljf/c;->o:Ljava/util/Iterator;

    iput-object v10, v7, Ljf/c;->p:Llf/i0;

    iput v0, v7, Ljf/c;->q:I

    const/16 v10, 0x9

    iput v10, v7, Ljf/c;->r:I

    invoke-interface {v13, v9, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v8, :cond_2b

    return-object v8

    :cond_2b
    move-object/from16 v10, v16

    move-object/from16 v9, v17

    :goto_24
    move-object v15, v8

    move-object/from16 v16, v10

    move/from16 v17, v14

    move-object v10, v3

    move-object v14, v9

    move-object v3, v12

    move-object v12, v6

    move-object v6, v5

    move-object/from16 v29, v2

    move-object v2, v1

    move-object v1, v13

    move-object v13, v11

    move-object v11, v4

    move-object/from16 v4, v29

    :goto_25
    const/4 v5, 0x1

    goto/16 :goto_11

    :cond_2c
    move-object v5, v12

    move-object v0, v13

    move-object/from16 v24, v14

    move-object v2, v15

    iget-object v4, v7, Ljf/c;->t:Lmf/a;

    if-ne v4, v14, :cond_2d

    return-object v16

    :cond_2d
    if-ne v4, v0, :cond_2f

    sget-object v0, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v0, v3, v4, v3}, Lcom/honeyspace/ui/common/Outcome$Companion;->success$default(Lcom/honeyspace/ui/common/Outcome$Companion;Ljava/lang/Object;ILjava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v0

    iput-object v3, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v3, v7, Ljf/c;->j:Lmf/a;

    iput-object v3, v7, Ljf/c;->k:Ljf/q;

    iput-object v3, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v3, v7, Ljf/c;->m:Ljava/util/Iterator;

    const/16 v3, 0xa

    iput v3, v7, Ljf/c;->r:I

    invoke-interface {v1, v0, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_2e

    return-object v2

    :cond_2e
    move-object/from16 v10, v16

    :goto_26
    return-object v10

    :cond_2f
    iget-object v0, v7, Ljf/c;->u:Ljf/q;

    iget-boolean v4, v0, Ljf/q;->G:Z

    iget-object v6, v0, Ljf/q;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz v4, :cond_31

    sget-object v3, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput-object v1, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v3, v7, Ljf/c;->e:Ljava/lang/Object;

    const/4 v4, 0x0

    iput-object v4, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v4, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v4, v7, Ljf/c;->j:Lmf/a;

    iput-object v4, v7, Ljf/c;->k:Ljf/q;

    iput-object v4, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    const/16 v8, 0xb

    iput v8, v7, Ljf/c;->r:I

    new-instance v8, Ljf/n;

    invoke-direct {v8, v0, v5, v4}, Ljf/n;-><init>(Ljf/q;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v8, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_30

    return-object v2

    :cond_30
    move-object v8, v2

    move-object v2, v4

    move-object/from16 v10, v16

    :goto_27
    invoke-virtual {v3, v0}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v0

    iput-object v2, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v2, v7, Ljf/c;->e:Ljava/lang/Object;

    const/16 v2, 0xc

    iput v2, v7, Ljf/c;->r:I

    invoke-interface {v1, v0, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_34

    return-object v8

    :cond_31
    const/4 v4, 0x0

    sget-object v5, Lcom/honeyspace/ui/common/Outcome;->Companion:Lcom/honeyspace/ui/common/Outcome$Companion;

    iput-object v3, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v1, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v5, v7, Ljf/c;->h:Ljava/lang/Object;

    iput-object v4, v7, Ljf/c;->i:Lkotlin/jvm/internal/x;

    iput-object v4, v7, Ljf/c;->j:Lmf/a;

    iput-object v4, v7, Ljf/c;->k:Ljf/q;

    iput-object v4, v7, Ljf/c;->l:Lcom/honeyspace/sdk/HoneyState;

    iput-object v4, v7, Ljf/c;->m:Ljava/util/Iterator;

    const/16 v8, 0xd

    iput v8, v7, Ljf/c;->r:I

    new-instance v8, Ljf/m;

    invoke-direct {v8, v3, v0, v4}, Ljf/m;-><init>(Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;)V

    invoke-static {v6, v8, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v2, :cond_32

    return-object v2

    :cond_32
    move-object v8, v2

    move-object/from16 v10, v16

    move-object v2, v1

    move-object v1, v5

    :goto_28
    check-cast v0, Ljava/util/Collection;

    iput-object v2, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v1, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v0, v7, Ljf/c;->h:Ljava/lang/Object;

    const/16 v4, 0xe

    iput v4, v7, Ljf/c;->r:I

    iget-object v4, v7, Ljf/c;->u:Ljf/q;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Ljf/i;

    const/4 v6, 0x0

    invoke-direct {v5, v3, v4, v6}, Ljf/i;-><init>(Lcom/honeyspace/sdk/database/field/DisplayType;Ljf/q;Lkotlin/coroutines/Continuation;)V

    iget-object v3, v4, Ljf/q;->m:Lkotlinx/coroutines/CoroutineDispatcher;

    invoke-static {v3, v5, v7}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v8, :cond_33

    return-object v8

    :cond_33
    :goto_29
    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3, v0}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/Outcome$Companion;->success(Ljava/lang/Object;)Lcom/honeyspace/ui/common/Outcome;

    move-result-object v0

    iput-object v6, v7, Ljf/c;->s:Ljava/lang/Object;

    iput-object v6, v7, Ljf/c;->e:Ljava/lang/Object;

    iput-object v6, v7, Ljf/c;->h:Ljava/lang/Object;

    const/16 v1, 0xf

    iput v1, v7, Ljf/c;->r:I

    invoke-interface {v2, v0, v7}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v8, :cond_34

    return-object v8

    :cond_34
    :goto_2a
    iget-object v0, v7, Ljf/c;->u:Ljf/q;

    iget-object v1, v0, Ljf/q;->D:Lkotlinx/coroutines/CoroutineScope;

    const/4 v2, 0x0

    const/4 v3, 0x0

    new-instance v4, Ljf/b;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5, v5}, Ljf/b;-><init>(Ljf/q;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    const/4 v5, 0x3

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v1, v0, Ljf/q;->s:Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHostHolder;->getCurrentHost()Lcom/honeyspace/ui/common/widget/HoneyAppWidgetHost;

    move-result-object v1

    iget-object v2, v0, Ljf/q;->t:Lcom/honeyspace/sdk/database/DataSanitizer;

    invoke-interface {v2, v1}, Lcom/honeyspace/sdk/database/DataSanitizer;->sanitizeAppWidget(Landroid/appwidget/AppWidgetHost;)V

    invoke-interface {v2}, Lcom/honeyspace/sdk/database/DataSanitizer;->sanitizeDeepShortcut()V

    iget-boolean v1, v0, Ljf/q;->G:Z

    if-eqz v1, :cond_35

    iget-object v1, v0, Ljf/q;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v1

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/IconSource;->runValidation()V

    :cond_35
    iget-boolean v1, v0, Ljf/q;->I:Z

    if-eqz v1, :cond_36

    iget-object v1, v0, Ljf/q;->z:Lcom/honeyspace/ui/common/model/ChangeMessage;

    invoke-virtual {v0}, Ljf/q;->o()Lcom/honeyspace/sdk/database/field/DisplayType;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/honeyspace/ui/common/model/ChangeMessage;->setWorkspaceCompleted(Lcom/honeyspace/sdk/database/field/DisplayType;)V

    :cond_36
    return-object v10

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
