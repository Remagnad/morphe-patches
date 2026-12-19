.class public final Lti/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

.field public final i:Lpi/k;

.field public final j:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;Lpi/k;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemFactory"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "settingUtils"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lti/e0;->e:Landroid/content/Context;

    iput-object p2, p0, Lti/e0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    iput-object p3, p0, Lti/e0;->i:Lpi/k;

    const-string p1, "AppsEdge.Preset"

    iput-object p1, p0, Lti/e0;->j:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Lti/w;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Lti/d0;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lti/d0;

    iget v4, v3, Lti/d0;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lti/d0;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Lti/d0;

    invoke-direct {v3, v0, v2}, Lti/d0;-><init>(Lti/e0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lti/d0;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lti/d0;->k:I

    sget-object v6, Lmm/n;->a:Lmm/n;

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x2

    if-eqz v5, :cond_3

    if-eq v5, v8, :cond_2

    if-ne v5, v9, :cond_1

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v22, v6

    goto/16 :goto_f

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v3, Lti/d0;->h:Ljava/util/ArrayList;

    iget-object v1, v3, Lti/d0;->e:Lti/w;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v22, v6

    goto/16 :goto_c

    :cond_3
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v5, Lcom/honeyspace/sdk/ComponentConstants;->INSTANCE:Lcom/honeyspace/sdk/ComponentConstants;

    const-string v9, "Y29tLnNhbXN1bmcuYW5kcm9pZC5tZXNzYWdpbmc="

    invoke-virtual {v5, v9}, Lcom/honeyspace/sdk/ComponentConstants;->getComponent(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-boolean v9, Lpi/g;->a:Z

    iget-object v10, v0, Lti/e0;->i:Lpi/k;

    if-eqz v9, :cond_6

    sget-object v9, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v9}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiSplit()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-virtual {v10}, Lpi/k;->e()Z

    move-result v9

    if-eqz v9, :cond_4

    sget-object v9, Lti/g0;->f:Ljava/util/List;

    goto :goto_1

    :cond_4
    sget-boolean v9, Lki/c;->a:Z

    if-eqz v9, :cond_5

    sget-object v9, Lti/g0;->d:Ljava/util/List;

    goto :goto_1

    :cond_5
    sget-object v9, Lti/g0;->e:Ljava/util/List;

    goto :goto_1

    :cond_6
    sget-object v9, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v9}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiSplit()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-virtual {v10}, Lpi/k;->e()Z

    move-result v9

    if-eqz v9, :cond_7

    sget-object v9, Lti/g0;->c:Ljava/util/List;

    goto :goto_1

    :cond_7
    sget-boolean v9, Lki/c;->a:Z

    if-eqz v9, :cond_8

    sget-object v9, Lti/g0;->b:Ljava/util/List;

    goto :goto_1

    :cond_8
    sget-object v9, Lti/g0;->a:Ljava/util/List;

    :goto_1
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "addDefaultItems: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v10}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_19

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    const-string v11, ","

    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v13

    iget-object v7, v0, Lti/e0;->h:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    const-string v11, "context.packageManager"

    iget-object v12, v0, Lti/e0;->e:Landroid/content/Context;

    if-eqz v13, :cond_14

    const/4 v14, 0x4

    if-eq v13, v14, :cond_9

    move-object/from16 v23, v4

    move-object/from16 v22, v6

    move-object/from16 p2, v9

    goto/16 :goto_8

    :cond_9
    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, ";"

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v15

    invoke-static {v8, v15}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_11

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v15

    const/4 v0, 0x2

    if-eq v15, v0, :cond_a

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    const/4 v15, 0x3

    if-eq v0, v15, :cond_a

    goto/16 :goto_5

    :cond_a
    invoke-virtual {v12}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v15, 0x0

    invoke-interface {v8, v15}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-static {v0, v15}, Ltm/a;->z(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    goto/16 :goto_5

    :cond_b
    invoke-virtual {v12}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v15

    invoke-static {v15, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 p2, v9

    const/4 v9, 0x1

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v15, v9}, Ltm/a;->z(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v9

    if-eqz v9, :cond_10

    invoke-virtual {v9}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_c

    goto :goto_4

    :cond_c
    sget-object v15, Lcom/honeyspace/common/utils/MultiWindowUtils;->INSTANCE:Lcom/honeyspace/common/utils/MultiWindowUtils;

    invoke-virtual {v15}, Lcom/honeyspace/common/utils/MultiWindowUtils;->isSupportMultiSplit()Z

    move-result v15

    if-eqz v15, :cond_d

    const/4 v15, 0x2

    goto :goto_3

    :cond_d
    const/4 v15, 0x3

    :goto_3
    move-object/from16 v22, v6

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v6

    move-object/from16 v23, v4

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ";0.5;0.5;"

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":"

    invoke-static {v10, v0, v4, v6, v14}, Lcom/honeyspace/ui/common/parser/a;->x(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    const/4 v9, 0x3

    if-ne v0, v9, :cond_f

    invoke-virtual {v12}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-static {v0, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v9, 0x2

    invoke-interface {v8, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v0, v8}, Ltm/a;->z(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_e

    goto :goto_6

    :cond_e
    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_f
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_7

    :cond_10
    :goto_4
    move-object/from16 v23, v4

    move-object/from16 v22, v6

    goto :goto_6

    :cond_11
    :goto_5
    move-object/from16 v23, v4

    move-object/from16 v22, v6

    move-object/from16 p2, v9

    :cond_12
    :goto_6
    const/4 v0, 0x0

    :goto_7
    move-object/from16 v20, v0

    if-eqz v20, :cond_13

    new-instance v0, Lui/i;

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v21, 0x1fb

    move-object v11, v0

    invoke-direct/range {v11 .. v21}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    invoke-virtual {v7, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_13
    :goto_8
    const/4 v0, 0x0

    move v7, v0

    goto/16 :goto_b

    :cond_14
    move-object/from16 v23, v4

    move-object/from16 v22, v6

    move-object/from16 p2, v9

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v5, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    new-instance v0, Lcom/samsung/android/app/SemRoleManager;

    invoke-direct {v0, v12}, Lcom/samsung/android/app/SemRoleManager;-><init>(Landroid/content/Context;)V

    const-string v4, "android.app.role.SMS"

    invoke-virtual {v0, v4}, Lcom/samsung/android/app/SemRoleManager;->getRoleHolders(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    const-string v4, "null cannot be cast to non-null type kotlin.collections.List<kotlin.String>"

    invoke-static {v0, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_15

    const/4 v0, 0x0

    const/4 v4, 0x0

    goto :goto_9

    :cond_15
    const/4 v4, 0x0

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :goto_9
    if-nez v0, :cond_17

    move-object v0, v5

    goto :goto_a

    :cond_16
    const/4 v4, 0x0

    :cond_17
    :goto_a
    invoke-virtual {v12}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-static {v6, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v6, v0}, Ltm/a;->z(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_18

    new-instance v0, Lui/i;

    const/4 v12, 0x0

    const/4 v14, 0x0

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v16

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x3cb

    move-object v11, v0

    invoke-direct/range {v11 .. v21}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    invoke-virtual {v7, v0}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    :cond_18
    move v7, v4

    :goto_b
    const/4 v8, 0x1

    move-object/from16 v0, p0

    move-object/from16 v9, p2

    move-object/from16 v6, v22

    move-object/from16 v4, v23

    goto/16 :goto_2

    :cond_19
    move-object/from16 v23, v4

    move-object/from16 v22, v6

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    const/4 v4, 0x1

    xor-int/2addr v0, v4

    if-eqz v0, :cond_1d

    iput-object v1, v3, Lti/d0;->e:Lti/w;

    iput-object v2, v3, Lti/d0;->h:Ljava/util/ArrayList;

    iput v4, v3, Lti/d0;->k:I

    invoke-virtual {v1, v3}, Lti/w;->g(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v4, v23

    if-ne v0, v4, :cond_1a

    return-object v4

    :cond_1a
    move-object v0, v2

    :goto_c
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1b

    add-int/lit8 v5, v7, 0x1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v6

    invoke-virtual {v6, v7}, Lui/i;->d(I)V

    move v7, v5

    goto :goto_d

    :cond_1b
    new-instance v2, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v0, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v5}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getData()Lui/i;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e

    :cond_1c
    const/4 v0, 0x0

    iput-object v0, v3, Lti/d0;->e:Lti/w;

    iput-object v0, v3, Lti/d0;->h:Ljava/util/ArrayList;

    const/4 v0, 0x2

    iput v0, v3, Lti/d0;->k:I

    invoke-virtual {v1, v2, v3}, Lti/w;->o(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_1d

    return-object v4

    :cond_1d
    :goto_f
    return-object v22
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lti/e0;->j:Ljava/lang/String;

    return-object p0
.end method
