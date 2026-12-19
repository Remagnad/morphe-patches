.class public final Lh8/x2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;

.field public n:I

.field public o:I

.field public final synthetic p:Lh8/y2;

.field public final synthetic q:I

.field public final synthetic r:Landroid/content/Context;

.field public final synthetic s:Landroid/view/Window;

.field public final synthetic t:Landroid/os/Bundle;


# direct methods
.method public constructor <init>(Lh8/y2;ILandroid/content/Context;Landroid/view/Window;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lh8/x2;->p:Lh8/y2;

    iput p2, p0, Lh8/x2;->q:I

    iput-object p3, p0, Lh8/x2;->r:Landroid/content/Context;

    iput-object p4, p0, Lh8/x2;->s:Landroid/view/Window;

    iput-object p5, p0, Lh8/x2;->t:Landroid/os/Bundle;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Lh8/x2;

    iget-object v1, p0, Lh8/x2;->p:Lh8/y2;

    iget v2, p0, Lh8/x2;->q:I

    iget-object v3, p0, Lh8/x2;->r:Landroid/content/Context;

    iget-object v4, p0, Lh8/x2;->s:Landroid/view/Window;

    iget-object v5, p0, Lh8/x2;->t:Landroid/os/Bundle;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Lh8/x2;-><init>(Lh8/y2;ILandroid/content/Context;Landroid/view/Window;Landroid/os/Bundle;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lh8/x2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lh8/x2;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lh8/x2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lh8/x2;->o:I

    const/4 v3, 0x1

    const-string v4, "null cannot be cast to non-null type android.view.ViewGroup"

    const/4 v5, 0x0

    iget v6, v0, Lh8/x2;->q:I

    iget-object v7, v0, Lh8/x2;->p:Lh8/y2;

    packed-switch v2, :pswitch_data_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    iget v1, v0, Lh8/x2;->n:I

    iget-object v2, v0, Lh8/x2;->k:Ljava/lang/Object;

    iget-object v3, v0, Lh8/x2;->j:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    iget-object v4, v0, Lh8/x2;->i:Ljava/lang/Object;

    check-cast v4, Ljava/util/Map;

    iget-object v5, v0, Lh8/x2;->h:Ljava/lang/Object;

    check-cast v5, Lh8/y2;

    iget-object v0, v0, Lh8/x2;->e:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_5

    :pswitch_1
    iget v2, v0, Lh8/x2;->n:I

    iget-object v3, v0, Lh8/x2;->m:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    iget-object v6, v0, Lh8/x2;->l:Ljava/lang/Object;

    check-cast v6, Ljava/util/Map;

    iget-object v7, v0, Lh8/x2;->k:Ljava/lang/Object;

    check-cast v7, Landroid/os/Bundle;

    iget-object v8, v0, Lh8/x2;->j:Ljava/lang/Object;

    check-cast v8, Lh8/y2;

    iget-object v9, v0, Lh8/x2;->i:Ljava/lang/Object;

    check-cast v9, Landroid/view/Window;

    iget-object v10, v0, Lh8/x2;->h:Ljava/lang/Object;

    check-cast v10, Landroid/content/Context;

    iget-object v11, v0, Lh8/x2;->e:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/z;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v7

    move-object v7, v8

    move-object v8, v3

    move-object/from16 v3, p1

    goto/16 :goto_4

    :pswitch_2
    iget v6, v0, Lh8/x2;->n:I

    iget-object v2, v0, Lh8/x2;->m:Ljava/lang/Object;

    check-cast v2, Lcom/honeyspace/sdk/HoneySpace;

    iget-object v3, v0, Lh8/x2;->l:Ljava/lang/Object;

    check-cast v3, Lcom/honeyspace/sdk/HoneySpaceManager;

    iget-object v7, v0, Lh8/x2;->k:Ljava/lang/Object;

    check-cast v7, Landroid/os/Bundle;

    iget-object v8, v0, Lh8/x2;->j:Ljava/lang/Object;

    check-cast v8, Lh8/y2;

    iget-object v9, v0, Lh8/x2;->i:Ljava/lang/Object;

    check-cast v9, Landroid/view/Window;

    iget-object v10, v0, Lh8/x2;->h:Ljava/lang/Object;

    check-cast v10, Landroid/content/Context;

    iget-object v11, v0, Lh8/x2;->e:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/z;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v12, v7

    move-object v7, v8

    goto/16 :goto_3

    :pswitch_3
    iget-object v2, v0, Lh8/x2;->e:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/z;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :pswitch_4
    iget-object v2, v0, Lh8/x2;->h:Ljava/lang/Object;

    check-cast v2, Lkotlin/jvm/internal/z;

    iget-object v8, v0, Lh8/x2;->e:Ljava/lang/Object;

    check-cast v8, Lkotlin/jvm/internal/z;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, v8

    move-object/from16 v8, p1

    goto :goto_1

    :pswitch_5
    iget v2, v0, Lh8/x2;->n:I

    iget-object v8, v0, Lh8/x2;->h:Ljava/lang/Object;

    check-cast v8, Lh8/y2;

    iget-object v9, v0, Lh8/x2;->e:Ljava/lang/Object;

    check-cast v9, Lkotlin/jvm/internal/z;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v8

    move v8, v2

    move-object v2, v9

    move-object v9, v15

    goto :goto_0

    :pswitch_6
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    iget-object v8, v7, Lh8/y2;->B:Ljava/util/HashMap;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lkotlinx/coroutines/Job;

    if-eqz v8, :cond_2

    invoke-interface {v8}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result v9

    if-eqz v9, :cond_2

    iput-object v2, v0, Lh8/x2;->e:Ljava/lang/Object;

    iput-object v7, v0, Lh8/x2;->h:Ljava/lang/Object;

    iput v6, v0, Lh8/x2;->n:I

    iput v3, v0, Lh8/x2;->o:I

    invoke-static {v8, v0}, Lkotlinx/coroutines/JobKt;->cancelAndJoin(Lkotlinx/coroutines/Job;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_0

    return-object v1

    :cond_0
    move v8, v6

    move-object v9, v7

    :goto_0
    iput-object v2, v0, Lh8/x2;->e:Ljava/lang/Object;

    iput-object v2, v0, Lh8/x2;->h:Ljava/lang/Object;

    const/4 v10, 0x2

    iput v10, v0, Lh8/x2;->o:I

    invoke-static {v9, v8, v0}, Lh8/y2;->a(Lh8/y2;ILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_1

    return-object v1

    :cond_1
    move-object v9, v2

    :goto_1
    iput-object v8, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    move-object v2, v9

    :cond_2
    iget-object v8, v7, Lh8/y2;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v8}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v8

    invoke-interface {v8, v3}, Lcom/honeyspace/sdk/source/IconSource;->needToClearIconCache(Z)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v7, Lh8/y2;->e:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v3

    iput-object v2, v0, Lh8/x2;->e:Ljava/lang/Object;

    iput-object v5, v0, Lh8/x2;->h:Ljava/lang/Object;

    const/4 v8, 0x3

    iput v8, v0, Lh8/x2;->o:I

    const-string v8, "clear condition in setUIInfo"

    invoke-interface {v3, v8, v0}, Lcom/honeyspace/sdk/source/IconSource;->clearIconCacheAndDB(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_3

    return-object v1

    :cond_3
    :goto_2
    iget-object v3, v7, Lh8/y2;->s:Ljava/util/HashMap;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Context;

    if-nez v3, :cond_5

    :cond_4
    iget-object v3, v0, Lh8/x2;->r:Landroid/content/Context;

    :cond_5
    move-object v10, v3

    const-string v3, "uiContextMap[displayId]?.get() ?: uiContext"

    invoke-static {v10, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v3, v7, Lh8/y2;->r:Ljava/util/HashMap;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    iget-object v8, v0, Lh8/x2;->s:Landroid/view/Window;

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/Window;

    if-nez v3, :cond_7

    :cond_6
    move-object v3, v8

    :cond_7
    const-string v9, "windowMap[displayId]?.get() ?: window"

    invoke-static {v3, v9}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Lh8/y2;->getHoneySpaceManager(I)Lcom/honeyspace/sdk/HoneySpaceManager;

    move-result-object v9

    invoke-interface {v9, v10}, Lcom/honeyspace/sdk/HoneySpaceManager;->setHomeContext(Landroid/content/Context;)V

    iget-object v11, v7, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/honeyspace/sdk/HoneySpace;

    iget-object v12, v0, Lh8/x2;->t:Landroid/os/Bundle;

    if-eqz v11, :cond_9

    invoke-virtual {v8}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v8

    invoke-static {v8, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v8, Landroid/view/ViewGroup;

    iget-object v13, v2, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v13, [B

    iput-object v2, v0, Lh8/x2;->e:Ljava/lang/Object;

    iput-object v10, v0, Lh8/x2;->h:Ljava/lang/Object;

    iput-object v3, v0, Lh8/x2;->i:Ljava/lang/Object;

    iput-object v7, v0, Lh8/x2;->j:Ljava/lang/Object;

    iput-object v12, v0, Lh8/x2;->k:Ljava/lang/Object;

    iput-object v9, v0, Lh8/x2;->l:Ljava/lang/Object;

    iput-object v11, v0, Lh8/x2;->m:Ljava/lang/Object;

    iput v6, v0, Lh8/x2;->n:I

    const/4 v14, 0x4

    iput v14, v0, Lh8/x2;->o:I

    invoke-interface {v11, v8, v13, v12, v0}, Lcom/honeyspace/sdk/HoneySpace;->compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_8

    return-object v1

    :cond_8
    move-object v15, v11

    move-object v11, v2

    move-object v2, v15

    move-object/from16 v16, v9

    move-object v9, v3

    move-object/from16 v3, v16

    goto :goto_3

    :cond_9
    move-object v11, v2

    move-object v2, v5

    move-object v15, v9

    move-object v9, v3

    move-object v3, v15

    :goto_3
    if-nez v2, :cond_c

    iget-object v2, v7, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v8

    iput-object v11, v0, Lh8/x2;->e:Ljava/lang/Object;

    iput-object v10, v0, Lh8/x2;->h:Ljava/lang/Object;

    iput-object v9, v0, Lh8/x2;->i:Ljava/lang/Object;

    iput-object v7, v0, Lh8/x2;->j:Ljava/lang/Object;

    iput-object v12, v0, Lh8/x2;->k:Ljava/lang/Object;

    iput-object v2, v0, Lh8/x2;->l:Ljava/lang/Object;

    iput-object v8, v0, Lh8/x2;->m:Ljava/lang/Object;

    iput v6, v0, Lh8/x2;->n:I

    const/4 v13, 0x5

    iput v13, v0, Lh8/x2;->o:I

    invoke-interface {v3, v0}, Lcom/honeyspace/sdk/HoneySpaceManager;->createSpace(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v3

    if-ne v3, v1, :cond_a

    return-object v1

    :cond_a
    move v15, v6

    move-object v6, v2

    move v2, v15

    :goto_4
    move-object v13, v3

    check-cast v13, Lcom/honeyspace/sdk/HoneySpace;

    invoke-virtual {v9}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v9

    invoke-static {v9, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v9, Landroid/view/ViewGroup;

    iget-object v4, v11, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v4, [B

    iput-object v10, v0, Lh8/x2;->e:Ljava/lang/Object;

    iput-object v7, v0, Lh8/x2;->h:Ljava/lang/Object;

    iput-object v6, v0, Lh8/x2;->i:Ljava/lang/Object;

    iput-object v8, v0, Lh8/x2;->j:Ljava/lang/Object;

    iput-object v3, v0, Lh8/x2;->k:Ljava/lang/Object;

    iput-object v5, v0, Lh8/x2;->l:Ljava/lang/Object;

    iput-object v5, v0, Lh8/x2;->m:Ljava/lang/Object;

    iput v2, v0, Lh8/x2;->n:I

    const/4 v5, 0x6

    iput v5, v0, Lh8/x2;->o:I

    invoke-interface {v13, v9, v4, v12, v0}, Lcom/honeyspace/sdk/HoneySpace;->compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_b

    return-object v1

    :cond_b
    move v1, v2

    move-object v2, v3

    move-object v4, v6

    move-object v5, v7

    move-object v3, v8

    move-object v0, v10

    :goto_5
    invoke-interface {v4, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v10, v0

    move v6, v1

    move-object v7, v5

    :cond_c
    iget-object v0, v7, Lh8/y2;->z:Ljava/util/HashMap;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "setUiInfo honeyspace="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " uiContext="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object v0, Lmm/n;->a:Lmm/n;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
