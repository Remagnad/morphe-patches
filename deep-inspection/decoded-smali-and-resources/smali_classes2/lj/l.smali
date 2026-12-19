.class public final Llj/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/List;

.field public h:Ljava/util/List;

.field public i:Llj/m;

.field public j:Ljava/lang/String;

.field public k:Ljava/util/Iterator;

.field public l:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public m:Ljava/util/List;

.field public n:I

.field public final synthetic o:Llj/m;

.field public final synthetic p:Ljava/util/List;

.field public final synthetic q:Ljava/lang/String;


# direct methods
.method public constructor <init>(Llj/m;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llj/l;->o:Llj/m;

    iput-object p2, p0, Llj/l;->p:Ljava/util/List;

    iput-object p3, p0, Llj/l;->q:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Llj/l;

    iget-object v0, p0, Llj/l;->p:Ljava/util/List;

    iget-object v1, p0, Llj/l;->q:Ljava/lang/String;

    iget-object p0, p0, Llj/l;->o:Llj/m;

    invoke-direct {p1, p0, v0, v1, p2}, Llj/l;-><init>(Llj/m;Ljava/util/List;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llj/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llj/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llj/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Llj/l;->n:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, v0, Llj/l;->o:Llj/m;

    if-eqz v2, :cond_2

    if-eq v2, v4, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Llj/l;->m:Ljava/util/List;

    iget-object v4, v0, Llj/l;->l:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v5, v0, Llj/l;->k:Ljava/util/Iterator;

    iget-object v6, v0, Llj/l;->j:Ljava/lang/String;

    iget-object v7, v0, Llj/l;->i:Llj/m;

    iget-object v8, v0, Llj/l;->h:Ljava/util/List;

    iget-object v9, v0, Llj/l;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v15, v8

    move-object/from16 v8, p1

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v2, v0, Llj/l;->e:Ljava/util/List;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v4, p1

    goto :goto_0

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v5, Llj/m;->j:Lti/w;

    iput-object v2, v0, Llj/l;->e:Ljava/util/List;

    iput v4, v0, Llj/l;->n:I

    invoke-virtual {v6, v0}, Lti/w;->l(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_3

    return-object v1

    :cond_3
    :goto_0
    check-cast v4, Ljava/lang/Iterable;

    new-instance v6, Ljava/util/ArrayList;

    const/16 v7, 0xa

    invoke-static {v4, v7}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    invoke-virtual {v7}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;->getComponentKey()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_4
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "loadAllAppsList favoriteItems = "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v4, v0, Llj/l;->p:Ljava/util/List;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    iget-object v7, v0, Llj/l;->q:Ljava/lang/String;

    move-object/from16 v19, v5

    move-object v5, v4

    move-object/from16 v4, v19

    move-object/from16 v20, v7

    move-object v7, v6

    move-object/from16 v6, v20

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v15, v8

    check-cast v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v8, v4, Llj/m;->h:Lcom/honeyspace/ui/common/model/AppItemCreator;

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v16, 0x18

    const/16 v17, 0x0

    iput-object v2, v0, Llj/l;->e:Ljava/util/List;

    iput-object v7, v0, Llj/l;->h:Ljava/util/List;

    iput-object v4, v0, Llj/l;->i:Llj/m;

    iput-object v6, v0, Llj/l;->j:Ljava/lang/String;

    iput-object v5, v0, Llj/l;->k:Ljava/util/Iterator;

    iput-object v15, v0, Llj/l;->l:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput-object v2, v0, Llj/l;->m:Ljava/util/List;

    iput v3, v0, Llj/l;->n:I

    move-object v11, v15

    move-object v14, v0

    move-object/from16 v18, v15

    move/from16 v15, v16

    move-object/from16 v16, v17

    invoke-static/range {v8 .. v16}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v1, :cond_5

    return-object v1

    :cond_5
    move-object v9, v2

    move-object v15, v7

    move-object v7, v4

    move-object/from16 v4, v18

    :goto_3
    move-object v11, v8

    check-cast v11, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v12, -0x1

    invoke-interface {v15, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v13

    new-instance v4, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;

    const/4 v14, 0x0

    move-object v10, v4

    move-object v8, v15

    move-object v15, v6

    invoke-direct/range {v10 .. v15}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem$App;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;IZZLjava/lang/String;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v4, v7

    move-object v7, v8

    move-object v2, v9

    goto :goto_2

    :cond_6
    sget-object v0, Lpi/b;->a:Lpi/a;

    invoke-static {v2, v0}, Lnm/k;->w0(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v2
.end method
