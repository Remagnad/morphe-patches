.class public final Llj/h;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Llj/m;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/ComponentKey;


# direct methods
.method public constructor <init>(Llj/m;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llj/h;->h:Llj/m;

    iput-object p2, p0, Llj/h;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Llj/h;

    iget-object v0, p0, Llj/h;->h:Llj/m;

    iget-object p0, p0, Llj/h;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-direct {p1, v0, p0, p2}, Llj/h;-><init>(Llj/m;Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llj/h;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llj/h;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llj/h;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Llj/h;->e:I

    iget-object v3, v0, Llj/h;->i:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v4, v0, Llj/h;->h:Llj/m;

    const/4 v5, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v5, :cond_0

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    move v6, v5

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v4, Llj/m;->j:Lti/w;

    new-instance v15, Lui/i;

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v10

    const-string v6, "component.componentName.flattenToShortString()"

    invoke-static {v10, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUserId()I

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x3cb

    move-object v6, v15

    move-object v5, v15

    move-object/from16 v15, v16

    move/from16 v16, v17

    invoke-direct/range {v6 .. v16}, Lui/i;-><init>(IIILjava/lang/String;ILjava/lang/String;IILjava/lang/String;I)V

    iget-object v6, v4, Llj/m;->k:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;

    invoke-virtual {v6, v5}, Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/ItemFactory;->getItem(Lui/i;)Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;

    move-result-object v5

    const/4 v6, 0x1

    iput v6, v0, Llj/h;->e:I

    invoke-virtual {v2, v5, v0}, Lti/w;->e(Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v1, :cond_2

    return-object v1

    :cond_2
    :goto_0
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v4, v0, v6}, Llj/m;->c(Llj/m;Ljava/util/ArrayList;Z)V

    :cond_3
    iget-object v0, v4, Llj/m;->p:Ljava/util/List;

    return-object v0
.end method
