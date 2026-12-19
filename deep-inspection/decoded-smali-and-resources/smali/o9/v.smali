.class public final Lo9/v;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lo9/k0;

.field public final synthetic i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/v;->h:Lo9/k0;

    iput-object p2, p0, Lo9/v;->i:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lo9/v;

    iget-object v0, p0, Lo9/v;->h:Lo9/k0;

    iget-object p0, p0, Lo9/v;->i:Ljava/lang/String;

    invoke-direct {p1, v0, p0, p2}, Lo9/v;-><init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lo9/v;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lo9/v;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lo9/v;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lo9/v;->e:I

    const/4 v3, 0x1

    iget-object v4, v0, Lo9/v;->h:Lo9/k0;

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v4, Lo9/k0;->h:Ll9/b;

    invoke-static {v4}, Lo9/k0;->b(Lo9/k0;)Lg9/w;

    move-result-object v11

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v5, "context"

    iget-object v12, v4, Lo9/k0;->e:Landroid/content/Context;

    invoke-static {v12, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v10, v0, Lo9/v;->i:Ljava/lang/String;

    const-string v5, "keyword"

    invoke-static {v10, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "dataModelDependencies"

    invoke-static {v11, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v12, v10, v11}, Ll9/b;->a(Landroid/content/Context;Ljava/lang/String;Lg9/w;)Ljava/util/ArrayList;

    move-result-object v9

    new-instance v5, Ll9/a;

    new-instance v6, Lg9/u1;

    move-object v8, v11

    check-cast v8, Lgl/t;

    invoke-virtual {v8}, Lgl/t;->m0()Lf9/t0;

    move-result-object v15

    iget-object v7, v8, Lgl/t;->w0:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    move-object/from16 v16, v7

    check-cast v16, Lg9/c;

    iget-object v7, v2, Ll9/b;->m:Lf9/f;

    iget-object v13, v8, Lgl/t;->z0:Ljavax/inject/Provider;

    invoke-interface {v13}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v13

    move-object/from16 v18, v13

    check-cast v18, Lf9/r1;

    iget-object v14, v2, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v13, v6

    move-object/from16 v19, v14

    move-object v14, v10

    move-object/from16 v17, v7

    invoke-direct/range {v13 .. v19}, Lg9/u1;-><init>(Ljava/lang/String;Lf9/t0;Lg9/c;Lf9/f;Lf9/r1;Lcom/honeyspace/sdk/HoneySystemSource;)V

    invoke-direct {v5, v6}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v5, Ll9/a;

    new-instance v6, Lg9/t2;

    invoke-virtual {v8}, Lgl/t;->m0()Lf9/t0;

    move-result-object v7

    iget-object v13, v2, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v6, v10, v7, v13}, Lg9/t2;-><init>(Ljava/lang/String;Lf9/t0;Lcom/honeyspace/sdk/HoneySystemSource;)V

    invoke-direct {v5, v6}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v13, v2, Ll9/b;->e:Lf9/p1;

    invoke-virtual {v13}, Lf9/p1;->getCandidateSearchableKeys()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_0
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v15, v5

    check-cast v15, Ljava/lang/String;

    invoke-virtual {v13, v15}, Lf9/p1;->getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {v12}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v5, "context.contentResolver"

    invoke-static {v7, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    const-string v3, "context.packageManager"

    invoke-static {v5, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v5

    move-object v5, v2

    move-object/from16 v17, v7

    move-object v7, v10

    move-object/from16 p1, v8

    move-object/from16 v8, v17

    move-object/from16 v17, v13

    move-object v13, v9

    move-object v9, v3

    move-object v3, v10

    move-object v10, v11

    invoke-virtual/range {v5 .. v10}, Ll9/b;->b(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;Landroid/content/pm/PackageManager;Lg9/w;)Lg9/f0;

    move-result-object v5

    if-eqz v5, :cond_2

    new-instance v6, Ll9/a;

    invoke-direct {v6, v5}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    goto :goto_1

    :cond_2
    const/4 v5, 0x0

    :goto_1
    if-nez v5, :cond_4

    goto :goto_2

    :cond_3
    move-object/from16 p1, v8

    move-object v3, v10

    move-object/from16 v17, v13

    move-object v13, v9

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getFullSearchWorkers: no engine for  "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    move-object/from16 v8, p1

    move-object v10, v3

    move-object v9, v13

    move-object/from16 v13, v17

    const/4 v3, 0x1

    goto :goto_0

    :cond_5
    move-object/from16 p1, v8

    move-object v13, v9

    move-object v3, v10

    sget-boolean v2, Le9/c;->a:Z

    if-eqz v2, :cond_6

    new-instance v2, Ll9/a;

    new-instance v5, Lg9/i3;

    invoke-virtual/range {p1 .. p1}, Lgl/t;->m0()Lf9/t0;

    move-result-object v6

    invoke-virtual {v12}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    invoke-direct {v5, v6, v7, v3}, Lg9/i3;-><init>(Lf9/t0;Landroid/content/ContentResolver;Ljava/lang/String;)V

    invoke-direct {v2, v5}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    new-instance v2, Ll9/a;

    new-instance v5, Lg9/k2;

    invoke-virtual {v12}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    move-object/from16 v11, p1

    iget-object v7, v11, Lgl/t;->x0:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lf9/m0;

    invoke-direct {v5, v3, v6, v7}, Lg9/k2;-><init>(Ljava/lang/String;Landroid/content/ContentResolver;Lf9/m0;)V

    invoke-direct {v2, v5}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface/range {p0 .. p0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v2

    invoke-static {v2}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v2

    if-eqz v2, :cond_8

    new-instance v2, Ll9/d;

    iget-object v3, v4, Lo9/k0;->n:Ljava/util/List;

    invoke-direct {v2, v3, v13}, Ll9/d;-><init>(Ljava/util/List;Ljava/util/ArrayList;)V

    const/4 v3, 0x1

    iput v3, v0, Lo9/v;->e:I

    iget-object v3, v4, Lo9/k0;->s:Lo9/u;

    invoke-virtual {v2, v3, v0}, Ll9/d;->g(Lo9/u;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_7

    return-object v1

    :cond_7
    :goto_3
    const/4 v0, 0x3

    iput v0, v4, Lo9/k0;->r:I

    :cond_8
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
