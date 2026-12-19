.class public final Lg9/l1;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final k:Landroid/content/ContentResolver;

.field public final l:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final m:Lf9/t0;

.field public final n:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public final o:Lf9/f;

.field public final p:Lf9/r1;

.field public final q:Ljava/lang/String;

.field public r:I

.field public final s:J


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/ContentResolver;Lcom/honeyspace/sdk/HoneySystemSource;Lf9/t0;Lcom/honeyspace/sdk/database/HoneyDataSource;Lf9/f;Lf9/r1;)V
    .locals 1

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySystemSource"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeyDataSource"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appGridManager"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchedApplicationManager"

    invoke-static {p7, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "AppTask"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/l1;->k:Landroid/content/ContentResolver;

    iput-object p3, p0, Lg9/l1;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    iput-object p4, p0, Lg9/l1;->m:Lf9/t0;

    iput-object p5, p0, Lg9/l1;->n:Lcom/honeyspace/sdk/database/HoneyDataSource;

    iput-object p6, p0, Lg9/l1;->o:Lf9/f;

    iput-object p7, p0, Lg9/l1;->p:Lf9/r1;

    const-string p1, "SearchEngineApplication"

    iput-object p1, p0, Lg9/l1;->q:Ljava/lang/String;

    const-wide/16 p1, 0x64

    iput-wide p1, p0, Lg9/l1;->s:J

    return-void
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 13

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lg9/g1;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lg9/g1;-><init>(Lg9/l1;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v7, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lg9/i1;

    invoke-direct {v10, p0, v6}, Lg9/i1;-><init>(Lg9/l1;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lg9/j1;

    invoke-direct {v3, p0, v6}, Lg9/j1;-><init>(Lg9/l1;Lkotlin/coroutines/Continuation;)V

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final e()Ljava/util/List;
    .locals 0

    const-string p0, "AppTask"

    invoke-static {p0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 13

    instance-of v0, p2, Lg9/k1;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Lg9/k1;

    iget v1, v0, Lg9/k1;->n:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lg9/k1;->n:I

    goto :goto_0

    :cond_0
    new-instance v0, Lg9/k1;

    invoke-direct {v0, p0, p2}, Lg9/k1;-><init>(Lg9/l1;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Lg9/k1;->l:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lg9/k1;->n:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v4, :cond_1

    iget-object p0, v0, Lg9/k1;->k:Lkotlin/jvm/internal/z;

    iget-object p1, v0, Lg9/k1;->j:Lc9/w0;

    iget-object v1, v0, Lg9/k1;->i:Lc9/w0;

    iget-object v2, v0, Lg9/k1;->h:Lg9/v;

    iget-object v0, v0, Lg9/k1;->e:Lg9/l1;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, p2

    move-object p2, p1

    move-object p1, v2

    move-object v2, v1

    move-object v1, v12

    goto/16 :goto_4

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p2, Lc9/w0;

    iget-object v2, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string v5, "AppTask"

    invoke-direct {p2, v5, v2}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v5, Lnm/o;->e:Lnm/o;

    iput-object v5, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v5, p0, Lg9/l1;->m:Lf9/t0;

    iget-object v5, v5, Lf9/t0;->a:Landroid/content/Context;

    const-string v6, "pref_default"

    invoke-virtual {v5, v6, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "show_hidden_apps"

    invoke-interface {v5, v6, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    iget-wide v6, p0, Lg9/l1;->s:J

    if-nez v5, :cond_6

    iget-object v5, p0, Lg9/l1;->n:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v5}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHiddenAppList()Ljava/util/List;

    move-result-object v5

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_3
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    move-object v10, v9

    check-cast v10, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v10}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v10

    sget-object v11, Lg9/d1;->a:[I

    invoke-virtual {v10}, Ljava/lang/Enum;->ordinal()I

    move-result v10

    aget v10, v11, v10

    if-eq v10, v4, :cond_4

    const/4 v11, 0x2

    if-eq v10, v11, :cond_4

    move v10, v3

    goto :goto_2

    :cond_4
    move v10, v4

    :goto_2
    if-eqz v10, :cond_3

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    iput-object v8, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v5

    int-to-long v8, v5

    add-long/2addr v6, v8

    :cond_6
    iget-object v5, p0, Lg9/f0;->h:Ljava/lang/String;

    iput-object p0, v0, Lg9/k1;->e:Lg9/l1;

    iput-object p1, v0, Lg9/k1;->h:Lg9/v;

    iput-object p2, v0, Lg9/k1;->i:Lc9/w0;

    iput-object p2, v0, Lg9/k1;->j:Lc9/w0;

    iput-object v2, v0, Lg9/k1;->k:Lkotlin/jvm/internal/z;

    iput v4, v0, Lg9/k1;->n:I

    iget-object v8, p1, Lg9/v;->j:Lmm/j;

    invoke-virtual {v8}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_7

    new-instance v0, Lf9/m;

    iget-object v8, p1, Lg9/v;->g:Lmm/j;

    invoke-virtual {v8}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v8

    const-string v9, "<get-locale>(...)"

    invoke-static {v8, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Ljava/util/Locale;

    iget-object v9, p0, Lg9/l1;->k:Landroid/content/ContentResolver;

    iget-object v10, p1, Lg9/v;->b:Landroid/os/CancellationSignal;

    invoke-direct {v0, v9, v8, v10}, Lf9/m;-><init>(Landroid/content/ContentResolver;Ljava/util/Locale;Landroid/os/CancellationSignal;)V

    invoke-virtual {v0, v5, v6, v7, v4}, Lf9/m;->a(Ljava/lang/String;JZ)Ljava/util/List;

    move-result-object v0

    goto :goto_3

    :cond_7
    new-instance v8, Lf9/l;

    iget-object v9, p0, Lg9/l1;->l:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-direct {v8, v9}, Lf9/l;-><init>(Lcom/honeyspace/sdk/HoneySystemSource;)V

    invoke-virtual {v8, v5, v6, v7, v0}, Lf9/l;->a(Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    :goto_3
    if-ne v0, v1, :cond_8

    return-object v1

    :cond_8
    move-object v1, v0

    move-object v0, p0

    move-object p0, v2

    move-object v2, p2

    :goto_4
    check-cast v1, Ljava/util/List;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_9
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lc9/b;

    iget-object v8, p0, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v8, Ljava/util/List;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v9, v8, Ljava/util/Collection;

    if-eqz v9, :cond_a

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_a

    goto :goto_8

    :cond_a
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_b
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getComponent()Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_d

    invoke-virtual {v9}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v9

    iget v11, v7, Lc9/b;->o:I

    if-ne v9, v11, :cond_d

    invoke-static {v10}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v9

    if-eqz v9, :cond_c

    iget-object v10, v7, Lc9/b;->m:Ljava/lang/String;

    iget-object v11, v7, Lc9/b;->n:Ljava/lang/String;

    invoke-static {v10, v11}, Landroid/content/ComponentName;->createRelative(Ljava/lang/String;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_6

    :cond_c
    move v9, v3

    :goto_6
    if-eqz v9, :cond_d

    move v9, v4

    goto :goto_7

    :cond_d
    move v9, v3

    :goto_7
    if-eqz v9, :cond_b

    move v7, v4

    goto :goto_9

    :cond_e
    :goto_8
    move v7, v3

    :goto_9
    if-nez v7, :cond_9

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_f
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lc9/b;

    new-instance v5, Landroid/content/ComponentName;

    iget-object v6, v4, Lc9/b;->m:Ljava/lang/String;

    iget-object v7, v4, Lc9/b;->n:Ljava/lang/String;

    invoke-direct {v5, v6, v7}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget v4, v4, Lc9/b;->o:I

    invoke-virtual {v0, p1, v5, v4}, Lg9/f0;->c(Lg9/v;Landroid/content/ComponentName;I)Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a

    :cond_11
    iget-object p1, p2, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p0, v0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {p2, p0}, Lc9/w0;->o(Ljava/lang/String;)V

    invoke-static {v2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    iget-object p1, v0, Lg9/f0;->h:Ljava/lang/String;

    iget-object p2, v0, Lg9/l1;->p:Lf9/r1;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lmm/f;

    invoke-direct {v0, p1, p0}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p1, p2, Lf9/r1;->a:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-interface {p1, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-object p0
.end method
