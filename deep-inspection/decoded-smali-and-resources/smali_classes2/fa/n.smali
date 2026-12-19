.class public final Lfa/n;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Lkotlin/jvm/internal/z;

.field public i:Lfa/q;

.field public j:Ljava/util/Iterator;

.field public k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public l:I

.field public m:I

.field public n:I

.field public final synthetic o:Lfa/q;

.field public final synthetic p:Ljava/util/List;

.field public final synthetic q:I


# direct methods
.method public constructor <init>(Lfa/q;Ljava/util/List;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lfa/n;->o:Lfa/q;

    iput-object p2, p0, Lfa/n;->p:Ljava/util/List;

    iput p3, p0, Lfa/n;->q:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lfa/n;

    iget-object v0, p0, Lfa/n;->p:Ljava/util/List;

    iget v1, p0, Lfa/n;->q:I

    iget-object p0, p0, Lfa/n;->o:Lfa/q;

    invoke-direct {p1, p0, v0, v1, p2}, Lfa/n;-><init>(Lfa/q;Ljava/util/List;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lfa/n;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lfa/n;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lfa/n;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 23

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lfa/n;->n:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    iget v2, v0, Lfa/n;->m:I

    iget v6, v0, Lfa/n;->l:I

    iget-object v7, v0, Lfa/n;->k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v8, v0, Lfa/n;->j:Ljava/util/Iterator;

    iget-object v9, v0, Lfa/n;->i:Lfa/q;

    iget-object v10, v0, Lfa/n;->h:Lkotlin/jvm/internal/z;

    iget-object v11, v0, Lfa/n;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v11

    move-object/from16 v11, p1

    goto/16 :goto_7

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v0, Lfa/n;->o:Lfa/q;

    invoke-virtual {v6}, Lfa/q;->o()Z

    move-result v7

    if-eqz v7, :cond_2

    return-object v2

    :cond_2
    new-instance v7, Lkotlin/jvm/internal/z;

    invoke-direct {v7}, Lkotlin/jvm/internal/z;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iget-object v9, v0, Lfa/n;->p:Ljava/util/List;

    invoke-virtual {v6, v9, v5, v4}, Lfa/q;->h(Ljava/util/List;ZZ)Ljava/util/ArrayList;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :cond_3
    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getType()Lcom/honeyspace/sdk/database/field/ItemType;

    move-result-object v12

    sget-object v13, Lcom/honeyspace/sdk/database/field/ItemType;->APP:Lcom/honeyspace/sdk/database/field/ItemType;

    if-ne v12, v13, :cond_3

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_3

    new-instance v13, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v11

    invoke-direct {v13, v12, v11}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-nez v10, :cond_5

    const/4 v9, 0x0

    goto :goto_2

    :cond_5
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-nez v11, :cond_6

    :goto_1
    move-object v9, v10

    goto :goto_2

    :cond_6
    move-object v11, v10

    check-cast v11, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v11}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v11

    :cond_7
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    invoke-virtual {v13}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getRank()I

    move-result v13

    if-ge v11, v13, :cond_8

    move-object v10, v12

    move v11, v13

    :cond_8
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_7

    goto :goto_1

    :goto_2
    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemGroupData;

    if-eqz v9, :cond_9

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemGroupData;->getId()I

    move-result v9

    goto :goto_3

    :cond_9
    move v9, v3

    :goto_3
    iget v10, v6, Lfa/q;->y:I

    iget v11, v0, Lfa/n;->q:I

    if-eq v11, v10, :cond_a

    move v10, v5

    goto :goto_4

    :cond_a
    move v10, v4

    :goto_4
    iget-object v11, v6, Lfa/q;->w:Ljava/util/List;

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_b
    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v14

    xor-int/2addr v14, v5

    if-eqz v14, :cond_b

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_c
    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move-object/from16 v21, v7

    move-object v7, v2

    move v2, v10

    move-object/from16 v10, v21

    move/from16 v22, v9

    move-object v9, v6

    move/from16 v6, v22

    :goto_6
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    move-object v15, v11

    check-cast v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v11, v9, Lfa/q;->l:Lcom/honeyspace/ui/common/model/AppItemCreator;

    iget-object v12, v9, Lfa/q;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v12}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v12

    const/4 v13, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x18

    const/16 v19, 0x0

    iput-object v7, v0, Lfa/n;->e:Ljava/util/List;

    iput-object v10, v0, Lfa/n;->h:Lkotlin/jvm/internal/z;

    iput-object v9, v0, Lfa/n;->i:Lfa/q;

    iput-object v8, v0, Lfa/n;->j:Ljava/util/Iterator;

    iput-object v15, v0, Lfa/n;->k:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v6, v0, Lfa/n;->l:I

    iput v2, v0, Lfa/n;->m:I

    iput v5, v0, Lfa/n;->n:I

    move-object v14, v15

    move-object/from16 v20, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move-object/from16 v17, v0

    invoke-static/range {v11 .. v19}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v1, :cond_d

    return-object v1

    :cond_d
    move-object v12, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v7

    move-object/from16 v7, v20

    :goto_7
    check-cast v11, Lcom/honeyspace/sdk/source/entity/AppItem;

    new-instance v13, Lha/c;

    const v14, 0x7fffffff

    invoke-direct {v13, v11, v3, v14}, Lha/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;II)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    sget-object v11, Lcom/honeyspace/ui/common/model/ChangeMessage;->Companion:Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;

    invoke-virtual {v11}, Lcom/honeyspace/ui/common/model/ChangeMessage$Companion;->getCOMPONENT_NAME_SM()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_e

    iput-object v13, v12, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    goto :goto_9

    :cond_e
    if-eqz v2, :cond_f

    move v7, v5

    goto :goto_8

    :cond_f
    move v7, v4

    :goto_8
    invoke-static {v10, v13, v8, v6, v7}, Lfa/q;->c(Lfa/q;Lha/c;Ljava/util/List;IZ)V

    :goto_9
    move-object v7, v8

    move-object v8, v9

    move-object v9, v10

    move-object v10, v12

    goto :goto_6

    :cond_10
    iget-object v1, v10, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v1, Lha/c;

    if-eqz v1, :cond_12

    if-eqz v2, :cond_11

    move v4, v5

    :cond_11
    iget-object v0, v0, Lfa/n;->o:Lfa/q;

    invoke-static {v0, v1, v7, v6, v4}, Lfa/q;->c(Lfa/q;Lha/c;Ljava/util/List;IZ)V

    :cond_12
    return-object v7
.end method
