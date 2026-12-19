.class public final Lf9/l;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "honeySystemSource"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf9/l;->a:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p1, "AppSearchProviderImpl"

    iput-object p1, p0, Lf9/l;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    instance-of v3, v2, Lf9/k;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Lf9/k;

    iget v4, v3, Lf9/k;->r:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Lf9/k;->r:I

    goto :goto_0

    :cond_0
    new-instance v3, Lf9/k;

    invoke-direct {v3, v0, v2}, Lf9/k;-><init>(Lf9/l;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Lf9/k;->p:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Lf9/k;->r:I

    const/4 v6, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-eqz v5, :cond_3

    if-eq v5, v8, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v0, v3, Lf9/k;->n:Ljava/lang/Object;

    check-cast v0, Ljava/util/Collection;

    iget-object v1, v3, Lf9/k;->m:Ljava/lang/Object;

    check-cast v1, Lc9/b;

    iget-object v5, v3, Lf9/k;->l:Ljava/lang/Object;

    check-cast v5, Lc9/b;

    iget-object v7, v3, Lf9/k;->k:Ljava/lang/Object;

    check-cast v7, Lc9/b;

    iget-object v8, v3, Lf9/k;->j:Ljava/lang/Object;

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v9, v3, Lf9/k;->i:Ljava/lang/Object;

    check-cast v9, Ljava/util/Iterator;

    iget-object v10, v3, Lf9/k;->h:Ljava/util/Collection;

    iget-object v11, v3, Lf9/k;->e:Lf9/l;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move/from16 v18, v6

    move-object v6, v5

    move/from16 v5, v18

    goto/16 :goto_a

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-wide v0, v3, Lf9/k;->o:J

    iget-object v5, v3, Lf9/k;->n:Ljava/lang/Object;

    check-cast v5, Lkotlin/jvm/internal/v;

    iget-object v9, v3, Lf9/k;->m:Ljava/lang/Object;

    check-cast v9, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v10, v3, Lf9/k;->l:Ljava/lang/Object;

    iget-object v11, v3, Lf9/k;->k:Ljava/lang/Object;

    check-cast v11, Ljava/util/Iterator;

    iget-object v12, v3, Lf9/k;->j:Ljava/lang/Object;

    check-cast v12, Ljava/util/Collection;

    iget-object v13, v3, Lf9/k;->i:Ljava/lang/Object;

    check-cast v13, Ljava/util/Map;

    iget-object v14, v3, Lf9/k;->h:Ljava/util/Collection;

    check-cast v14, Ljava/util/List;

    iget-object v15, v3, Lf9/k;->e:Lf9/l;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-wide/from16 v18, v0

    move-object v1, v9

    move-object v0, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object v12, v11

    move-object v11, v10

    move-wide/from16 v9, v18

    goto/16 :goto_5

    :cond_3
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "getApplicationPredictions: "

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-wide/from16 v9, p2

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v11, v0, Lf9/l;->b:Ljava/lang/String;

    invoke-static {v11, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v11

    add-int/2addr v11, v8

    invoke-direct {v5, v11}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Ljava/lang/String;

    if-eqz v11, :cond_6

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    if-nez v11, :cond_5

    goto :goto_2

    :cond_5
    move v11, v7

    goto :goto_3

    :cond_6
    :goto_2
    move v11, v8

    :goto_3
    if-nez v11, :cond_4

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_7
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v5, v0, Lf9/l;->a:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v5

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v5

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object v13, v1

    move-object v14, v2

    move-object v12, v11

    move-object v11, v5

    :goto_4
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v5, Lkotlin/jvm/internal/v;

    invoke-direct {v5}, Lkotlin/jvm/internal/v;-><init>()V

    iget-object v15, v0, Lf9/l;->a:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v15}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v15

    iput-object v0, v3, Lf9/k;->e:Lf9/l;

    iput-object v14, v3, Lf9/k;->h:Ljava/util/Collection;

    iput-object v13, v3, Lf9/k;->i:Ljava/lang/Object;

    iput-object v12, v3, Lf9/k;->j:Ljava/lang/Object;

    iput-object v11, v3, Lf9/k;->k:Ljava/lang/Object;

    iput-object v1, v3, Lf9/k;->l:Ljava/lang/Object;

    iput-object v2, v3, Lf9/k;->m:Ljava/lang/Object;

    iput-object v5, v3, Lf9/k;->n:Ljava/lang/Object;

    iput-wide v9, v3, Lf9/k;->o:J

    iput v8, v3, Lf9/k;->r:I

    invoke-interface {v15, v2, v3}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v15

    if-ne v15, v4, :cond_8

    return-object v4

    :cond_8
    move-object/from16 v18, v11

    move-object v11, v1

    move-object v1, v2

    move-object v2, v15

    move-object v15, v14

    move-object v14, v13

    move-object v13, v12

    move-object/from16 v12, v18

    :goto_5
    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v2, :cond_b

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    if-eqz v2, :cond_b

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_6
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_b

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v6, v17

    check-cast v6, Ljava/lang/String;

    invoke-static {v2, v6, v8}, Ldn/n;->h0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v17

    if-eqz v17, :cond_a

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v14, v1, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    const/4 v7, 0x1

    add-int/2addr v8, v7

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v14, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v6, v7}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    if-eqz v6, :cond_9

    const/4 v6, 0x0

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v14, v1, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    add-int/2addr v8, v7

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v14, v1, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    :cond_9
    const/4 v6, 0x0

    :goto_7
    iput-boolean v7, v5, Lkotlin/jvm/internal/v;->e:Z

    goto :goto_8

    :cond_a
    move v6, v7

    move v7, v8

    :goto_8
    move v8, v7

    move v7, v6

    const/4 v6, 0x2

    goto :goto_6

    :cond_b
    move v6, v7

    move v7, v8

    iget-boolean v1, v5, Lkotlin/jvm/internal/v;->e:Z

    if-eqz v1, :cond_c

    invoke-interface {v13, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_c
    move v8, v7

    move-object v11, v12

    move-object v12, v13

    move-object v13, v14

    move-object v14, v15

    move v7, v6

    const/4 v6, 0x2

    goto/16 :goto_4

    :cond_d
    check-cast v12, Ljava/util/List;

    long-to-int v1, v9

    invoke-static {v12, v1}, Lnm/m;->S0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v1

    new-instance v2, Le0/g;

    const/4 v5, 0x4

    invoke-direct {v2, v5, v13}, Le0/g;-><init>(ILjava/lang/Object;)V

    invoke-static {v1, v2}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v1, v5}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move-object v11, v0

    move-object v9, v1

    move-object v0, v2

    :goto_9
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    new-instance v1, Lc9/b;

    invoke-direct {v1}, Lc9/b;-><init>()V

    iget-object v2, v11, Lf9/l;->a:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    iput-object v11, v3, Lf9/k;->e:Lf9/l;

    iput-object v0, v3, Lf9/k;->h:Ljava/util/Collection;

    iput-object v9, v3, Lf9/k;->i:Ljava/lang/Object;

    iput-object v8, v3, Lf9/k;->j:Ljava/lang/Object;

    iput-object v1, v3, Lf9/k;->k:Ljava/lang/Object;

    iput-object v1, v3, Lf9/k;->l:Ljava/lang/Object;

    iput-object v1, v3, Lf9/k;->m:Ljava/lang/Object;

    iput-object v0, v3, Lf9/k;->n:Ljava/lang/Object;

    const/4 v5, 0x2

    iput v5, v3, Lf9/k;->r:I

    invoke-interface {v2, v8, v3}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_e

    return-object v4

    :cond_e
    move-object v10, v0

    move-object v6, v1

    move-object v7, v6

    :goto_a
    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v2, :cond_f

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v2

    goto :goto_b

    :cond_f
    const/4 v2, 0x0

    :goto_b
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v2, v1, Lc9/i0;->a:Ljava/lang/String;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "it.componentName.packageName"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object v1, v6, Lc9/b;->m:Ljava/lang/String;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "it.componentName.className"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v6, Lc9/b;->n:Ljava/lang/String;

    invoke-virtual {v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v1

    iput v1, v6, Lc9/b;->o:I

    invoke-interface {v0, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object v0, v10

    goto :goto_9

    :cond_10
    check-cast v0, Ljava/util/List;

    return-object v0
.end method
