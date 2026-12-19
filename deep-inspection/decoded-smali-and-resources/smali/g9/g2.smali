.class public final Lg9/g2;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final synthetic k:I

.field public final l:Lf9/t0;

.field public m:I

.field public final n:Ljava/lang/String;

.field public final o:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lf9/v0;Lf9/t0;)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Lg9/g2;->k:I

    const-string v0, "sO360HotWordManager"

    .line 6
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "HOT_WORDS"

    const-string v1, ""

    .line 7
    invoke-direct {p0, v0, v1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    iput-object p1, p0, Lg9/g2;->o:Ljava/lang/Object;

    .line 9
    iput-object p2, p0, Lg9/g2;->l:Lf9/t0;

    const-string p1, "SearchEngineHotwords"

    .line 10
    iput-object p1, p0, Lg9/g2;->n:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lf9/y;Lf9/t0;)V
    .locals 2

    const/4 v0, 0x0

    iput v0, p0, Lg9/g2;->k:I

    const-string v0, "historyDataManager"

    .line 1
    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "preferenceManager"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "HISTORY_KEYWORD"

    const-string v1, ""

    .line 2
    invoke-direct {p0, v0, v1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    iput-object p1, p0, Lg9/g2;->o:Ljava/lang/Object;

    .line 4
    iput-object p2, p0, Lg9/g2;->l:Lf9/t0;

    const-string p1, "SearchEngineHistory"

    .line 5
    iput-object p1, p0, Lg9/g2;->n:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lg9/g2;->k:I

    iget-object v3, v0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    const/4 v4, 0x0

    packed-switch v2, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v5, v1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lg9/d2;

    invoke-direct {v8, v0, v4}, Lg9/d2;-><init>(Lg9/g2;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v11, v1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lg9/e2;

    invoke-direct {v14, v0, v4}, Lg9/e2;-><init>(Lg9/g2;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v3

    :goto_0
    iget-object v5, v1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lg9/i2;

    invoke-direct {v8, v0, v4}, Lg9/i2;-><init>(Lg9/g2;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object v11, v1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v12, 0x0

    const/4 v13, 0x0

    new-instance v14, Lg9/j2;

    invoke-direct {v14, v0, v4}, Lg9/j2;-><init>(Lg9/g2;Lkotlin/coroutines/Continuation;)V

    const/4 v15, 0x3

    const/16 v16, 0x0

    invoke-static/range {v11 .. v16}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-object v3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    iget v0, p0, Lg9/g2;->k:I

    const/16 v1, 0xa

    iget-object v2, p0, Lg9/g2;->o:Ljava/lang/Object;

    iget-object v3, p0, Lg9/g2;->l:Lf9/t0;

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_5

    :pswitch_0
    instance-of p1, p2, Lg9/f2;

    if-eqz p1, :cond_0

    move-object p1, p2

    check-cast p1, Lg9/f2;

    iget v0, p1, Lg9/f2;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v0, v5

    if-eqz v6, :cond_0

    sub-int/2addr v0, v5

    iput v0, p1, Lg9/f2;->k:I

    goto :goto_0

    :cond_0
    new-instance p1, Lg9/f2;

    invoke-direct {p1, p0, p2}, Lg9/f2;-><init>(Lg9/g2;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, p1, Lg9/f2;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v5, p1, Lg9/f2;->k:I

    if-eqz v5, :cond_2

    if-ne v5, v4, :cond_1

    iget-object p0, p1, Lg9/f2;->h:Lc9/w0;

    iget-object p1, p1, Lg9/f2;->e:Lc9/w0;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lf9/t0;->c()Z

    move-result p2

    const-string v3, "HISTORY_KEYWORD"

    if-nez p2, :cond_3

    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, v3, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_3
    new-instance p2, Lc9/w0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p2, v3, p0}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v2, Lf9/y;

    iput-object p2, p1, Lg9/f2;->e:Lc9/w0;

    iput-object p2, p1, Lg9/f2;->h:Lc9/w0;

    iput v4, p1, Lg9/f2;->k:I

    invoke-virtual {v2, p1}, Lf9/y;->c(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    goto :goto_4

    :cond_4
    move-object p1, p2

    move-object p2, p0

    move-object p0, p1

    :goto_1
    check-cast p2, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p2, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    new-instance v2, Lc9/m;

    invoke-direct {v2}, Lc9/m;-><init>()V

    invoke-virtual {v2, v1}, Lc9/i0;->i(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    invoke-static {v0}, Lnm/m;->W0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    iget-object p0, p0, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_3
    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    :goto_4
    return-object v0

    :goto_5
    iget-object p2, p1, Lg9/v;->a:Landroid/content/Context;

    const-string v0, "context"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {}, Lf9/o;->a()Z

    move-result v0

    const/4 v5, 0x0

    if-nez v0, :cond_6

    move p2, v5

    goto :goto_6

    :cond_6
    const-string v0, "pref_data_confirm"

    invoke-virtual {p2, v0, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "key_data_confirm_not_show_again"

    invoke-interface {p2, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    :goto_6
    if-nez p2, :cond_8

    const-string p2, "pref_default"

    iget-object v0, v3, Lf9/t0;->a:Landroid/content/Context;

    invoke-virtual {v0, p2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    const-string v0, "show_hot_words"

    invoke-interface {p2, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-virtual {p1}, Lg9/v;->d()Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {}, Lf9/o;->a()Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_7

    :cond_7
    move v4, v5

    :cond_8
    :goto_7
    const-string p1, "HOT_WORDS"

    if-eqz v4, :cond_9

    new-instance p2, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p2, p1, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_9
    new-instance p2, Lc9/w0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p2, p1, p0}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, p2, Lc9/w0;->e:Ljava/util/ArrayList;

    check-cast v2, Lf9/v0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "<set-?>"

    :try_start_0
    invoke-virtual {v2}, Lf9/c0;->a()Ljava/util/List;

    move-result-object v0

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v2, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lf9/z;

    new-instance v3, Lc9/d;

    invoke-direct {v3}, Lc9/d;-><init>()V

    iget-object v4, v1, Lf9/z;->a:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    iget-object v5, v1, Lf9/z;->b:Ljava/lang/String;

    :try_start_1
    invoke-static {v4, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Lf9/z;->a:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lc9/i0;->i(Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.VIEW"

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const v4, 0x10008000

    invoke-virtual {v1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    iput-object v1, v3, Lc9/i0;->i:Landroid/content/Intent;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_8

    :catch_0
    sget-object v2, Lnm/o;->e:Lnm/o;

    :cond_a
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :goto_9
    invoke-static {p2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
