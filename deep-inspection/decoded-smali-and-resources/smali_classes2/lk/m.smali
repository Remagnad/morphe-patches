.class public final Llk/m;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public h:Llk/t;

.field public i:Ljava/util/Iterator;

.field public j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public k:I

.field public final synthetic l:Llk/t;


# direct methods
.method public constructor <init>(Llk/t;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llk/m;->l:Llk/t;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Llk/m;

    iget-object p0, p0, Llk/m;->l:Llk/t;

    invoke-direct {p1, p0, p2}, Llk/m;-><init>(Llk/t;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llk/m;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llk/m;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llk/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Llk/m;->k:I

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    if-ne v2, v3, :cond_0

    iget-object v2, v0, Llk/m;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v4, v0, Llk/m;->i:Ljava/util/Iterator;

    iget-object v5, v0, Llk/m;->h:Llk/t;

    iget-object v6, v0, Llk/m;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, v2

    move-object v2, v6

    move-object/from16 v6, p1

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iget-object v4, v0, Llk/m;->l:Llk/t;

    invoke-static {v4}, Llk/t;->b(Llk/t;)Lmk/a;

    move-result-object v5

    check-cast v5, Lmk/b;

    invoke-virtual {v5}, Lmk/b;->a()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move-object/from16 v19, v5

    move-object v5, v4

    move-object/from16 v4, v19

    :cond_2
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lmk/c;

    new-instance v15, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v5}, Llk/t;->c(Llk/t;)Landroid/content/Context;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const-string v8, "context.packageManager"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v6}, Lmk/c;->a()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Ltm/a;->z(Landroid/content/pm/PackageManager;Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v7

    if-eqz v7, :cond_3

    invoke-virtual {v7}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    const-string v7, ""

    :goto_1
    invoke-virtual {v6}, Lmk/c;->b()I

    move-result v6

    invoke-static {v6}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v6

    const-string v8, "semOf(it.userId)"

    invoke-static {v6, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v15, v7, v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-static {v5}, Llk/t;->a(Llk/t;)Lcom/honeyspace/ui/common/model/AppItemCreator;

    move-result-object v6

    const/4 v7, -0x1

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v13, 0x18

    const/4 v14, 0x0

    iput-object v2, v0, Llk/m;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object v5, v0, Llk/m;->h:Llk/t;

    iput-object v4, v0, Llk/m;->i:Ljava/util/Iterator;

    iput-object v15, v0, Llk/m;->j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iput v3, v0, Llk/m;->k:I

    move-object v9, v15

    move-object v12, v0

    invoke-static/range {v6 .. v14}, Lcom/honeyspace/ui/common/model/AppItemCreator;->create$default(Lcom/honeyspace/ui/common/model/AppItemCreator;ILcom/honeyspace/sdk/database/entity/ItemData;Lcom/honeyspace/sdk/source/entity/ComponentKey;ZZLkotlin/coroutines/Continuation;ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v1, :cond_4

    return-object v1

    :cond_4
    move-object v9, v15

    :goto_2
    move-object v8, v6

    check-cast v8, Lcom/honeyspace/sdk/source/entity/IconItem;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x1fc

    const/16 v18, 0x0

    new-instance v6, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object v7, v6

    invoke-direct/range {v7 .. v18}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;-><init>(Lcom/honeyspace/sdk/source/entity/IconItem;Lcom/honeyspace/sdk/source/entity/ComponentKey;ILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;IZZILkotlin/jvm/internal/f;)V

    invoke-virtual {v6}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isValid()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v2, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_5
    return-object v2
.end method
