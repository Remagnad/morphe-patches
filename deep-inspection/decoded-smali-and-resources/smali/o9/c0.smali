.class public final Lo9/c0;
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

    iput-object p1, p0, Lo9/c0;->h:Lo9/k0;

    iput-object p2, p0, Lo9/c0;->i:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lo9/c0;

    iget-object v0, p0, Lo9/c0;->h:Lo9/k0;

    iget-object p0, p0, Lo9/c0;->i:Ljava/lang/String;

    invoke-direct {p1, v0, p0, p2}, Lo9/c0;-><init>(Lo9/k0;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lo9/c0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lo9/c0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lo9/c0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lo9/c0;->e:I

    const/4 v3, 0x1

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

    iget-object v2, v0, Lo9/c0;->h:Lo9/k0;

    iget-object v4, v2, Lo9/k0;->i:Lo9/q;

    iget-object v13, v0, Lo9/c0;->i:Ljava/lang/String;

    invoke-virtual {v4, v13}, Lo9/q;->b(Ljava/lang/String;)V

    invoke-static {v2}, Lo9/k0;->b(Lo9/k0;)Lg9/w;

    move-result-object v4

    iget-object v14, v2, Lo9/k0;->h:Ll9/b;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v5, "context"

    iget-object v15, v2, Lo9/k0;->e:Landroid/content/Context;

    invoke-static {v15, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "dataModelDependencies"

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ll9/a;

    new-instance v6, Lg9/g3;

    move-object v11, v4

    check-cast v11, Lgl/t;

    iget-object v7, v11, Lgl/t;->j0:Ljavax/inject/Provider;

    invoke-interface {v7}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lf9/k2;

    invoke-direct {v6, v7, v13}, Lg9/g3;-><init>(Lf9/k2;Ljava/lang/String;)V

    invoke-direct {v5, v6}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v12, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v10, Ll9/a;

    new-instance v9, Lg9/l1;

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v7

    const-string v8, "context.contentResolver"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v14, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-virtual {v11}, Lgl/t;->m0()Lf9/t0;

    move-result-object v16

    iget-object v5, v14, Ll9/b;->i:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iget-object v3, v14, Ll9/b;->m:Lf9/f;

    move-object/from16 p1, v5

    iget-object v5, v11, Lgl/t;->z0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v17, v5

    check-cast v17, Lf9/r1;

    move-object/from16 v18, p1

    move-object v5, v9

    move-object/from16 v19, v6

    move-object v6, v13

    move-object/from16 v20, v1

    move-object v1, v8

    move-object/from16 v8, v19

    move-object v0, v9

    move-object/from16 v9, v16

    move-object/from16 v16, v2

    move-object v2, v10

    move-object/from16 v10, v18

    move-object/from16 p1, v11

    move-object v11, v3

    move-object v3, v12

    move-object/from16 v12, v17

    invoke-direct/range {v5 .. v12}, Lg9/l1;-><init>(Ljava/lang/String;Landroid/content/ContentResolver;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/t0;Lcom/honeyspace/sdk/database/HoneyDataSource;Lf9/f;Lf9/r1;)V

    invoke-direct {v2, v0}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ll9/a;

    new-instance v2, Lg9/u1;

    invoke-virtual/range {p1 .. p1}, Lgl/t;->m0()Lf9/t0;

    move-result-object v7

    move-object/from16 v12, p1

    iget-object v5, v12, Lgl/t;->w0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    move-object v8, v5

    check-cast v8, Lg9/c;

    iget-object v9, v14, Ll9/b;->m:Lf9/f;

    iget-object v5, v12, Lgl/t;->z0:Ljavax/inject/Provider;

    invoke-interface {v5}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Lf9/r1;

    iget-object v11, v14, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    move-object v5, v2

    move-object v6, v13

    invoke-direct/range {v5 .. v11}, Lg9/u1;-><init>(Ljava/lang/String;Lf9/t0;Lg9/c;Lf9/f;Lf9/r1;Lcom/honeyspace/sdk/HoneySystemSource;)V

    invoke-direct {v0, v2}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ll9/a;

    new-instance v2, Lg9/x2;

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v6, v12, Lgl/t;->l0:Ljavax/inject/Provider;

    invoke-interface {v6}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lf9/y;

    invoke-virtual {v12}, Lgl/t;->m0()Lf9/t0;

    move-result-object v7

    invoke-direct {v2, v13, v5, v6, v7}, Lg9/x2;-><init>(Ljava/lang/String;Landroid/content/ContentResolver;Lf9/y;Lf9/t0;)V

    invoke-direct {v0, v2}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ll9/a;

    new-instance v2, Lg9/t2;

    invoke-virtual {v12}, Lgl/t;->m0()Lf9/t0;

    move-result-object v5

    iget-object v6, v14, Ll9/b;->h:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v2, v13, v5, v6}, Lg9/t2;-><init>(Ljava/lang/String;Lf9/t0;Lcom/honeyspace/sdk/HoneySystemSource;)V

    invoke-direct {v0, v2}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v14, Ll9/b;->n:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v5, v14, Ll9/b;->e:Lf9/p1;

    invoke-virtual {v5, v2}, Lf9/p1;->getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;

    move-result-object v6

    if-eqz v6, :cond_4

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    invoke-static {v8, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v15}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v9

    const-string v5, "context.packageManager"

    invoke-static {v9, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v14

    move-object v7, v13

    move-object v10, v4

    invoke-virtual/range {v5 .. v10}, Ll9/b;->b(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;Landroid/content/pm/PackageManager;Lg9/w;)Lg9/f0;

    move-result-object v5

    if-eqz v5, :cond_3

    new-instance v6, Ll9/a;

    invoke-direct {v6, v5}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-result v5

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    :goto_1
    if-nez v5, :cond_2

    :cond_4
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "getLightSearchWorkers: no engine for  "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v14, v2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    sget-boolean v0, Le9/c;->a:Z

    if-eqz v0, :cond_6

    new-instance v0, Ll9/a;

    new-instance v1, Lg9/i3;

    invoke-virtual {v12}, Lgl/t;->m0()Lf9/t0;

    move-result-object v2

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    invoke-direct {v1, v2, v4, v13}, Lg9/i3;-><init>(Lf9/t0;Landroid/content/ContentResolver;Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    new-instance v0, Ll9/a;

    new-instance v1, Lg9/k2;

    invoke-virtual {v15}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    iget-object v4, v12, Lgl/t;->x0:Ljavax/inject/Provider;

    invoke-interface {v4}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lf9/m0;

    invoke-direct {v1, v13, v2, v4}, Lg9/k2;-><init>(Ljava/lang/String;Landroid/content/ContentResolver;Lf9/m0;)V

    invoke-direct {v0, v1}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Ll9/a;

    new-instance v1, Lg9/e3;

    invoke-direct {v1, v13}, Lg9/e3;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ll9/a;-><init>(Lg9/f0;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v16

    iget-object v1, v0, Lo9/k0;->n:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll9/a;

    iget-object v4, v4, Ll9/a;->a:Lg9/f0;

    invoke-virtual {v4}, Lg9/f0;->e()Ljava/util/List;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_7
    invoke-static {v2}, Lcn/n;->v0(Ljava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    new-instance v2, Lo9/s;

    const/4 v4, 0x1

    invoke-direct {v2, v0, v4}, Lo9/s;-><init>(Lo9/k0;I)V

    invoke-static {v1, v2}, Lnm/m;->R0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lo9/k0;->o:Ljava/util/List;

    new-instance v1, Lg9/v;

    iget-object v2, v0, Lo9/k0;->k:Landroid/os/CancellationSignal;

    iget-object v4, v0, Lo9/k0;->l:Lkotlinx/coroutines/CoroutineScope;

    invoke-static {v4}, Lgi/k;->j(Ljava/lang/Object;)V

    iget-object v5, v0, Lo9/k0;->j:Lg9/a;

    invoke-direct {v1, v15, v2, v4, v5}, Lg9/v;-><init>(Landroid/content/Context;Landroid/os/CancellationSignal;Lkotlinx/coroutines/CoroutineScope;Lg9/a;)V

    iput-object v1, v0, Lo9/k0;->p:Lg9/v;

    invoke-interface/range {p0 .. p0}, Lkotlin/coroutines/Continuation;->getContext()Lkotlin/coroutines/CoroutineContext;

    move-result-object v1

    invoke-static {v1}, Lkotlinx/coroutines/JobKt;->isActive(Lkotlin/coroutines/CoroutineContext;)Z

    move-result v1

    if-eqz v1, :cond_8

    new-instance v1, Ll9/d;

    iget-object v2, v0, Lo9/k0;->n:Ljava/util/List;

    invoke-direct {v1, v2, v3}, Ll9/d;-><init>(Ljava/util/List;Ljava/util/ArrayList;)V

    const/4 v3, 0x1

    move-object/from16 v2, p0

    iput v3, v2, Lo9/c0;->e:I

    iget-object v0, v0, Lo9/k0;->s:Lo9/u;

    invoke-virtual {v1, v0, v2}, Ll9/d;->g(Lo9/u;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v1, v20

    if-ne v0, v1, :cond_8

    return-object v1

    :cond_8
    :goto_3
    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0
.end method
