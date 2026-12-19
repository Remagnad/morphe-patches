.class public final Ls9/v0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

.field public final synthetic i:Landroid/content/Context;

.field public final synthetic j:Lc9/w0;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;Lc9/w0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/v0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iput-object p2, p0, Ls9/v0;->i:Landroid/content/Context;

    iput-object p3, p0, Ls9/v0;->j:Lc9/w0;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Ls9/v0;

    iget-object v0, p0, Ls9/v0;->i:Landroid/content/Context;

    iget-object v1, p0, Ls9/v0;->j:Lc9/w0;

    iget-object p0, p0, Ls9/v0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-direct {p1, p0, v0, v1, p2}, Ls9/v0;-><init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Landroid/content/Context;Lc9/w0;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Ls9/v0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Ls9/v0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Ls9/v0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 59

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ls9/v0;->e:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    goto/16 :goto_14

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ls9/v0;->h:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    iget-object v4, v2, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->h:Ls9/i0;

    iget v2, v2, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->r:I

    iput v3, v0, Ls9/v0;->e:I

    iget-object v5, v4, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v6, "<set-?>"

    invoke-static {v2, v6}, Lcom/honeyspace/ui/common/parser/a;->u(ILjava/lang/String;)V

    iput v2, v5, Ls9/e;->s:I

    iget-object v2, v0, Ls9/v0;->j:Lc9/w0;

    iget-object v5, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-nez v5, :cond_2

    move v5, v3

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    const/4 v6, 0x0

    if-eqz v5, :cond_3

    goto/16 :goto_12

    :cond_3
    iget-object v5, v2, Lc9/w0;->a:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v7

    iget-object v8, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    const/4 v9, 0x3

    const/4 v10, 0x4

    const-string v11, " "

    const-string v12, ""

    iget-object v13, v4, Ls9/i0;->h:Ls9/g;

    iget-object v14, v4, Ls9/i0;->e:Landroid/content/Context;

    const/16 v15, 0xa

    sparse-switch v7, :sswitch_data_0

    goto/16 :goto_11

    :sswitch_0
    const-string v3, "BRANCH"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    goto/16 :goto_11

    :cond_4
    invoke-virtual {v4, v2, v0}, Ls9/i0;->f(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_5

    goto/16 :goto_13

    :cond_5
    move-object v6, v0

    check-cast v6, Lt9/a;

    goto/16 :goto_12

    :sswitch_1
    const-string v3, "SUGGESTED_TAG"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    goto/16 :goto_11

    :cond_6
    invoke-virtual {v4, v2, v0}, Ls9/i0;->h(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_7

    goto/16 :goto_13

    :cond_7
    move-object v6, v0

    check-cast v6, Lt9/a;

    goto/16 :goto_12

    :sswitch_2
    const-string v3, "SEARCH_MORE"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    goto/16 :goto_11

    :cond_8
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    :goto_1
    const v6, 0x7f13026a

    if-ge v5, v0, :cond_9

    new-instance v7, Lu9/c;

    move-object v15, v7

    const/16 v16, 0x0

    iget-object v8, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v17, v8

    const/16 v18, 0x0

    invoke-virtual {v14, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v19

    const-string v20, ""

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0xffffe0

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_9
    new-instance v0, Lt9/a;

    move-object v15, v0

    iget-object v5, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v16, v5

    iget-object v5, v2, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v17, v5

    invoke-virtual {v14, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v18, v5

    const-string v6, "context.getString(R.string.search_search_title)"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    new-instance v3, Ls9/r;

    move-object/from16 v25, v3

    invoke-direct {v3, v4, v2, v9}, Ls9/r;-><init>(Ls9/i0;Lc9/w0;I)V

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x3

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v34

    const v35, 0x3edf0

    invoke-direct/range {v15 .. v35}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    move-object v6, v0

    goto/16 :goto_12

    :sswitch_3
    const-string v7, "PREDICT_KEYWORD"

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    goto/16 :goto_11

    :cond_a
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v8, v15}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v7, 0x0

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v10, v7, 0x1

    if-ltz v7, :cond_b

    check-cast v8, Lc9/i0;

    new-instance v11, Landroid/net/Uri$Builder;

    invoke-direct {v11}, Landroid/net/Uri$Builder;-><init>()V

    const-string v12, "android.resource"

    invoke-virtual {v11, v12}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v11

    invoke-virtual {v14}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v11

    const v12, 0x7f080293

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v11

    invoke-virtual {v11}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v27

    iget-object v11, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v17, v11

    invoke-virtual {v8}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v19

    iget-object v11, v2, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v25, v11

    iget-object v11, v4, Ls9/i0;->s:Ls9/i;

    move-object/from16 v33, v11

    new-instance v11, Lu9/c;

    move-object v15, v11

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v26, 0x0

    move-object/from16 v24, v26

    const/16 v28, 0x0

    const/16 v29, 0xc

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    new-instance v12, Ls9/a0;

    move-object/from16 v36, v12

    invoke-direct {v12, v7, v4, v8, v3}, Ls9/a0;-><init>(ILs9/i0;Lc9/i0;I)V

    const v37, 0x6fb5f0

    const/16 v16, 0x9

    const/16 v20, 0x0

    move/from16 v18, v7

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v7, v10

    goto :goto_2

    :cond_b
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_c
    new-instance v6, Lt9/a;

    iget-object v4, v2, Lc9/w0;->a:Ljava/lang/String;

    iget-object v5, v2, Lc9/w0;->b:Ljava/lang/String;

    const/16 v41, 0x0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v42

    const/16 v43, 0x0

    invoke-virtual {v13}, Ls9/g;->b()I

    move-result v44

    iget v0, v13, Ls9/g;->g:I

    if-ne v0, v9, :cond_d

    goto :goto_3

    :cond_d
    const/4 v3, 0x0

    :goto_3
    if-eqz v3, :cond_e

    const/4 v0, -0x1

    goto :goto_4

    :cond_e
    const v0, 0x7f0b0022

    :goto_4
    move/from16 v45, v0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v57

    const v58, 0x3ff94

    move-object/from16 v38, v6

    move-object/from16 v39, v4

    move-object/from16 v40, v5

    invoke-direct/range {v38 .. v58}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    goto/16 :goto_12

    :sswitch_4
    const-string v3, "SUGGESTED_DIRECTORY"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_f

    goto/16 :goto_11

    :cond_f
    invoke-virtual {v4, v2, v0}, Ls9/i0;->g(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_10

    goto/16 :goto_13

    :cond_10
    move-object v6, v0

    check-cast v6, Lt9/a;

    goto/16 :goto_12

    :sswitch_5
    const-string v3, "AppTask"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_33

    goto/16 :goto_11

    :sswitch_6
    const-string v3, "com.netflix.mediaclient"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    goto/16 :goto_11

    :cond_11
    invoke-virtual {v4, v2, v0}, Ls9/i0;->d(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_12

    goto/16 :goto_13

    :cond_12
    move-object v6, v0

    check-cast v6, Lt9/a;

    goto/16 :goto_12

    :sswitch_7
    const-string v3, "com.samsung.android.app.galaxyfinder/moreoptions"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    goto/16 :goto_11

    :cond_13
    invoke-virtual {v4, v2, v0}, Ls9/i0;->g(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_14

    goto/16 :goto_13

    :cond_14
    move-object v6, v0

    check-cast v6, Lt9/a;

    goto/16 :goto_12

    :sswitch_8
    const-string v3, "WEB_SEARCH_SUGGESTION"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_15

    goto/16 :goto_11

    :cond_15
    invoke-virtual {v4, v2, v0}, Ls9/i0;->i(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_16

    goto/16 :goto_13

    :cond_16
    move-object v6, v0

    check-cast v6, Lt9/a;

    goto/16 :goto_12

    :sswitch_9
    const-string v3, "WEB_SEARCH"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17

    goto/16 :goto_11

    :cond_17
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v8, v15}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_18

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc9/i0;

    const-string v7, "null cannot be cast to non-null type com.honeyspace.search.data.Content.WebSearchContent"

    invoke-static {v5, v7}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lc9/f0;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_18
    new-instance v3, Ljava/util/ArrayList;

    invoke-static {v0, v15}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v5, 0x0

    move/from16 v18, v5

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v7, v18, 0x1

    if-ltz v18, :cond_19

    check-cast v5, Lc9/f0;

    new-instance v8, Lu9/c;

    move-object v15, v8

    const/16 v16, 0x11

    iget-object v9, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v17, v9

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    iget-object v5, v5, Lc9/f0;->m:Ljava/lang/String;

    move-object/from16 v25, v5

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0xfffdf8

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v18, v7

    goto :goto_6

    :cond_19
    invoke-static {}, Luh/a;->k0()V

    throw v6

    :cond_1a
    new-instance v6, Lt9/a;

    move-object/from16 v38, v6

    iget-object v0, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v39, v0

    iget-object v0, v2, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v40, v0

    const v0, 0x7f1303ff

    invoke-virtual {v14, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v41, v0

    const-string v5, "context.getString(R.string.web_search)"

    invoke-static {v0, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v42

    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f0801a1

    invoke-static {v0, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v43

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x0

    const/16 v48, 0x0

    const/16 v49, 0x0

    new-instance v0, Ls9/r;

    move-object/from16 v50, v0

    invoke-direct {v0, v4, v2, v10}, Ls9/r;-><init>(Ls9/i0;Lc9/w0;I)V

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x1

    const/16 v54, 0x0

    const/16 v55, 0x0

    const/16 v56, 0x0

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v57

    const v58, 0x3b7e0

    invoke-direct/range {v38 .. v58}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    goto/16 :goto_12

    :sswitch_a
    const-string v3, "com.sec.android.gallery3d"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b

    goto/16 :goto_11

    :cond_1b
    invoke-virtual {v4, v2, v0}, Ls9/i0;->d(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_1c

    goto/16 :goto_13

    :cond_1c
    move-object v6, v0

    check-cast v6, Lt9/a;

    goto/16 :goto_12

    :sswitch_b
    const-string v3, "PREDICT_CONTENTS"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1d

    goto/16 :goto_11

    :cond_1d
    new-instance v0, Lkotlin/jvm/internal/x;

    invoke-direct {v0}, Lkotlin/jvm/internal/x;-><init>()V

    const/4 v3, 0x0

    iput v3, v0, Lkotlin/jvm/internal/x;->e:I

    new-instance v3, Ls9/b0;

    invoke-direct {v3, v0, v2, v4, v6}, Ls9/b0;-><init>(Lkotlin/jvm/internal/x;Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v3}, Luh/a;->a(Ljava/util/ArrayList;Lum/f;)Ljava/util/List;

    move-result-object v3

    new-instance v6, Lt9/a;

    iget-object v14, v2, Lc9/w0;->a:Ljava/lang/String;

    iget-object v15, v2, Lc9/w0;->b:Ljava/lang/String;

    iget-object v4, v2, Lc9/w0;->h:Ljava/lang/String;

    if-nez v4, :cond_1e

    move-object/from16 v16, v12

    goto :goto_7

    :cond_1e
    move-object/from16 v16, v4

    :goto_7
    invoke-static {v3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v17

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    iget v0, v0, Lkotlin/jvm/internal/x;->e:I

    move/from16 v21, v0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v28

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v32

    const v33, 0x3bf70

    move-object v13, v6

    invoke-direct/range {v13 .. v33}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    goto/16 :goto_12

    :sswitch_c
    const-string v6, "SUGGESTED_TIPCARD"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1f

    goto/16 :goto_11

    :cond_1f
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v8, v15}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move/from16 v18, v6

    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_24

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v18, 0x1

    if-ltz v18, :cond_23

    check-cast v6, Lc9/i0;

    iget-object v8, v2, Lc9/w0;->a:Ljava/lang/String;

    instance-of v12, v6, Lc9/z;

    if-eqz v12, :cond_20

    new-instance v6, Lu9/c;

    move-object v15, v6

    const/16 v16, 0x4

    const v12, 0x7f130260

    invoke-virtual {v14, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const v13, 0x7f130261

    invoke-virtual {v14, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v11, v13}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const v12, 0x7f13025c

    invoke-virtual {v14, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v20

    const v12, 0x7f13025e

    invoke-virtual {v14, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    move-object/from16 v25, v26

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0xffffc0

    move-object/from16 v17, v8

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    iget-object v8, v6, Lu9/c;->z:Ljava/util/ArrayList;

    new-instance v12, Ls9/y;

    invoke-direct {v12, v4, v3}, Ls9/y;-><init>(Ls9/i0;I)V

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v12, Ls9/y;

    const/4 v13, 0x2

    invoke-direct {v12, v4, v13}, Ls9/y;-><init>(Ls9/i0;I)V

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_9

    :cond_20
    instance-of v12, v6, Lc9/c0;

    const v13, 0x7f13025b

    if-eqz v12, :cond_21

    new-instance v6, Lu9/c;

    move-object v15, v6

    const/16 v16, 0x4

    const v12, 0x7f130265

    invoke-virtual {v14, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v19

    const/16 v20, 0x0

    invoke-virtual {v14, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v26, 0x0

    move-object/from16 v25, v26

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0xffffd0

    move-object/from16 v17, v8

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    iget-object v8, v6, Lu9/c;->z:Ljava/util/ArrayList;

    new-instance v12, Ls9/y;

    invoke-direct {v12, v4, v9}, Ls9/y;-><init>(Ls9/i0;I)V

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v8, Ls9/l;

    invoke-direct {v8, v4, v3}, Ls9/l;-><init>(Ls9/i0;I)V

    iput-object v8, v6, Lu9/c;->A:Lum/a;

    goto/16 :goto_9

    :cond_21
    instance-of v6, v6, Lc9/f;

    if-eqz v6, :cond_22

    new-instance v6, Lu9/c;

    move-object v15, v6

    const/16 v16, 0x4

    const v12, 0x7f13025f

    invoke-virtual {v14, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v19

    const v12, 0x7f13025d

    invoke-virtual {v14, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v20

    invoke-virtual {v14, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v21

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0xffffc0

    move-object/from16 v17, v8

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    iget-object v8, v6, Lu9/c;->z:Ljava/util/ArrayList;

    new-instance v12, Ls9/y;

    invoke-direct {v12, v4, v10}, Ls9/y;-><init>(Ls9/i0;I)V

    invoke-virtual {v8, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v12, Ls9/y;

    const/4 v13, 0x6

    invoke-direct {v12, v4, v13}, Ls9/y;-><init>(Ls9/i0;I)V

    invoke-interface {v8, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_22
    new-instance v6, Lu9/c;

    move-object v15, v6

    const/16 v16, 0x4

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const v37, 0xfffff8

    move-object/from16 v17, v8

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    :goto_9
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v18, v7

    goto/16 :goto_8

    :cond_23
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_24
    new-instance v24, Lt9/a;

    move-object/from16 v3, v24

    iget-object v4, v2, Lc9/w0;->a:Ljava/lang/String;

    iget-object v5, v2, Lc9/w0;->b:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x2

    const/16 v17, 0x0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v18

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v22

    const v23, 0x3aff4

    invoke-direct/range {v3 .. v23}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    goto/16 :goto_d

    :sswitch_d
    const-string v3, "HISTORY_KEYWORD"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_25

    goto/16 :goto_11

    :cond_25
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v8, v15}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v5, 0x0

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_27

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v5, 0x1

    if-ltz v5, :cond_26

    check-cast v6, Lc9/i0;

    new-instance v8, Lu9/c;

    move-object v15, v8

    const/16 v16, 0x3

    iget-object v9, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v17, v9

    invoke-virtual {v6}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v19

    iget-object v9, v6, Lc9/i0;->b:Ljava/lang/String;

    move-object/from16 v20, v9

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    new-instance v9, Ls9/a0;

    move-object/from16 v36, v9

    const/4 v10, 0x0

    invoke-direct {v9, v5, v4, v6, v10}, Ls9/a0;-><init>(ILs9/i0;Lc9/i0;I)V

    const v37, 0x7fffe0

    const/16 v21, 0x0

    move/from16 v18, v5

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    new-instance v9, Ls9/z;

    invoke-direct {v9, v5, v6, v4}, Ls9/z;-><init>(ILc9/i0;Ls9/i0;)V

    iput-object v9, v8, Lu9/c;->w:Lum/a;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v5, v7

    goto :goto_a

    :cond_26
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_27
    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f13024b

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v3

    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const v6, 0x7f130248

    invoke-virtual {v5, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v24, v5

    iget-object v6, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v16, v6

    iget-object v6, v2, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v17, v6

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v19

    const/16 v23, 0x2

    invoke-static {v5, v11, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v30

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v34

    const/16 v29, 0x5

    new-instance v6, Lt9/a;

    move-object v15, v6

    const-string v0, "title"

    invoke-static {v3, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const-string v0, "headerActionTitle"

    invoke-static {v5, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ls9/y;

    move-object/from16 v25, v0

    const/4 v2, 0x0

    invoke-direct {v0, v4, v2}, Ls9/y;-><init>(Ls9/i0;I)V

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const v35, 0x39870

    invoke-direct/range {v15 .. v35}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    goto/16 :goto_12

    :sswitch_e
    const-string v6, "HOT_WORDS"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_28

    goto/16 :goto_11

    :cond_28
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v8, v15}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    move/from16 v18, v6

    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v7, v18, 0x1

    if-ltz v18, :cond_29

    check-cast v6, Lc9/i0;

    new-instance v8, Lu9/c;

    move-object v15, v8

    const/16 v16, 0xf

    iget-object v9, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v17, v9

    invoke-virtual {v6}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v19

    iget-object v9, v6, Lc9/i0;->b:Ljava/lang/String;

    move-object/from16 v20, v9

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    new-instance v9, Ls9/m;

    move-object/from16 v36, v9

    invoke-direct {v9, v3, v6, v4}, Ls9/m;-><init>(ILc9/i0;Ls9/i0;)V

    const v37, 0x7fffe0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    new-instance v9, Li1/a;

    const/16 v10, 0x8

    invoke-direct {v9, v10, v4, v6}, Li1/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v9, v8, Lu9/c;->w:Lum/a;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v18, v7

    goto :goto_b

    :cond_29
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_2a
    new-instance v6, Lt9/a;

    move-object v15, v6

    iget-object v3, v2, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v16, v3

    iget-object v3, v2, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v17, v3

    const v3, 0x7f130246

    invoke-virtual {v14, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v18, v3

    const-string v5, "context.getString(R.stri\u2026arch_card_hot_word_title)"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v19

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x4

    invoke-virtual {v14}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f130247

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v24, v3

    const-string v5, "context.resources.getStr\u2026word_update\n            )"

    invoke-static {v3, v5}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v25, Lj8/j0;->F:Lj8/j0;

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x5

    const/16 v29, 0x0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v30

    const/16 v31, 0x0

    const/16 v32, 0x0

    new-instance v0, Ls9/k;

    move-object/from16 v33, v0

    invoke-direct {v0, v2, v4}, Ls9/k;-><init>(Lc9/w0;Ls9/i0;)V

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v34

    const v35, 0x1ac70

    invoke-direct/range {v15 .. v35}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    goto/16 :goto_12

    :sswitch_f
    const-string v3, "SEARCH_PROGRESS"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2b

    goto/16 :goto_11

    :cond_2b
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v8, v15}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v4, 0x1

    if-ltz v4, :cond_2c

    check-cast v5, Lc9/i0;

    new-instance v4, Lu9/c;

    move-object v7, v4

    const/4 v8, 0x0

    iget-object v9, v2, Lc9/w0;->a:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const v29, 0xfffff8

    invoke-direct/range {v7 .. v29}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v4, v6

    goto :goto_c

    :cond_2c
    invoke-static {}, Luh/a;->k0()V

    const/4 v0, 0x0

    throw v0

    :cond_2d
    new-instance v24, Lt9/a;

    move-object/from16 v3, v24

    iget-object v4, v2, Lc9/w0;->a:Ljava/lang/String;

    iget-object v5, v2, Lc9/w0;->b:Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x4

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v22

    const v23, 0x3eff4

    invoke-direct/range {v3 .. v23}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    :goto_d
    move-object/from16 v6, v24

    goto/16 :goto_12

    :sswitch_10
    const-string v6, "PREDICT_APP_OPTIONS"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2e

    goto/16 :goto_11

    :cond_2e
    new-instance v0, Ls9/j;

    const/4 v5, 0x0

    invoke-direct {v0, v2, v4, v5}, Ls9/j;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v8, v0}, Luh/a;->a(Ljava/util/ArrayList;Lum/f;)Ljava/util/List;

    move-result-object v0

    iget-object v15, v2, Lc9/w0;->a:Ljava/lang/String;

    iget-object v5, v2, Lc9/w0;->b:Ljava/lang/String;

    iget-object v6, v2, Lc9/w0;->h:Ljava/lang/String;

    if-nez v6, :cond_2f

    move-object/from16 v17, v12

    goto :goto_e

    :cond_2f
    move-object/from16 v17, v6

    :goto_e
    invoke-virtual {v13}, Ls9/g;->b()I

    move-result v20

    iget v6, v13, Ls9/g;->g:I

    if-ne v6, v9, :cond_30

    goto :goto_f

    :cond_30
    const/4 v3, 0x0

    :goto_f
    if-eqz v3, :cond_31

    const/4 v3, -0x1

    goto :goto_10

    :cond_31
    const v3, 0x7f0b0022

    :goto_10
    move/from16 v21, v3

    const v3, 0x7f0b0039

    invoke-virtual {v4, v3}, Ls9/i0;->k(I)I

    move-result v29

    iget-object v6, v4, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v6}, Ls9/e;->d()Z

    move-result v6

    if-eqz v6, :cond_32

    iget v3, v4, Ls9/i0;->q:I

    :cond_32
    move/from16 v30, v3

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v18

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v33

    new-instance v6, Lt9/a;

    move-object v14, v6

    const/16 v19, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const v34, 0x33f90

    move-object/from16 v16, v5

    invoke-direct/range {v14 .. v34}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    goto :goto_12

    :sswitch_11
    const-string v3, "SUGGESTED_APPS"

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_33

    goto :goto_11

    :cond_33
    new-instance v0, Ls9/o;

    const/4 v3, 0x0

    const/4 v5, 0x0

    invoke-direct {v0, v2, v4, v3, v5}, Ls9/o;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;I)V

    invoke-static {v8, v0}, Luh/a;->a(Ljava/util/ArrayList;Lum/f;)Ljava/util/List;

    move-result-object v0

    new-instance v6, Lt9/a;

    move-object v14, v6

    iget-object v15, v2, Lc9/w0;->a:Ljava/lang/String;

    iget-object v3, v2, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v16, v3

    const/16 v17, 0x0

    invoke-static {v0}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v18

    const/16 v19, 0x0

    iget-object v0, v13, Ls9/g;->c:Lf9/f;

    iget v0, v0, Lf9/f;->q:I

    move/from16 v29, v0

    move/from16 v20, v0

    const/16 v21, 0x0

    const/16 v22, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v30, 0x0

    new-instance v0, Ls9/k;

    move-object/from16 v31, v0

    invoke-direct {v0, v2, v4}, Ls9/k;-><init>(Lc9/w0;Ls9/i0;)V

    const/16 v32, 0x0

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v33

    const v34, 0x2bf54

    invoke-direct/range {v14 .. v34}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    new-instance v0, Ls9/l;

    const/4 v2, 0x0

    invoke-direct {v0, v4, v2}, Ls9/l;-><init>(Ls9/i0;I)V

    iput-object v0, v6, Lt9/a;->v:Lum/a;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    goto :goto_12

    :goto_11
    iget-object v3, v0, Ls9/v0;->i:Landroid/content/Context;

    invoke-virtual {v4, v3, v2, v0}, Ls9/i0;->e(Landroid/content/Context;Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v2

    if-ne v0, v2, :cond_34

    goto :goto_13

    :cond_34
    move-object v6, v0

    check-cast v6, Lt9/a;

    :goto_12
    move-object v0, v6

    :goto_13
    if-ne v0, v1, :cond_35

    return-object v1

    :cond_35
    :goto_14
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6a94d5d2 -> :sswitch_11
        -0x59ae8846 -> :sswitch_10
        -0x5207191c -> :sswitch_f
        -0x3bacf809 -> :sswitch_e
        -0x3291f302 -> :sswitch_d
        -0x1d004f31 -> :sswitch_c
        -0x1ab70420 -> :sswitch_b
        -0x1310b466 -> :sswitch_a
        -0x98dbaed -> :sswitch_9
        0x73becb0 -> :sswitch_8
        0x8bbf75d -> :sswitch_7
        0x1dd9a466 -> :sswitch_6
        0x33e5c326 -> :sswitch_5
        0x4ae33c11 -> :sswitch_4
        0x53d0c843 -> :sswitch_3
        0x61ef5b8c -> :sswitch_2
        0x67eaf43e -> :sswitch_1
        0x754219a2 -> :sswitch_0
    .end sparse-switch
.end method
