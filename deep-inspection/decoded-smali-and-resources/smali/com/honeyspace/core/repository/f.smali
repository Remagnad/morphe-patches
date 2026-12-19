.class public final Lcom/honeyspace/core/repository/f;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/LinkedHashMap;

.field public h:I

.field public i:I

.field public final synthetic j:Landroid/os/UserHandle;

.field public final synthetic k:Lcom/honeyspace/core/repository/j;


# direct methods
.method public constructor <init>(Landroid/os/UserHandle;Lcom/honeyspace/core/repository/j;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/f;->j:Landroid/os/UserHandle;

    iput-object p2, p0, Lcom/honeyspace/core/repository/f;->k:Lcom/honeyspace/core/repository/j;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lcom/honeyspace/core/repository/f;

    iget-object v0, p0, Lcom/honeyspace/core/repository/f;->j:Landroid/os/UserHandle;

    iget-object p0, p0, Lcom/honeyspace/core/repository/f;->k:Lcom/honeyspace/core/repository/j;

    invoke-direct {p1, v0, p0, p2}, Lcom/honeyspace/core/repository/f;-><init>(Landroid/os/UserHandle;Lcom/honeyspace/core/repository/j;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/f;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/f;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/f;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/f;->i:I

    iget-object v2, p0, Lcom/honeyspace/core/repository/f;->j:Landroid/os/UserHandle;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/honeyspace/core/repository/f;->k:Lcom/honeyspace/core/repository/j;

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    iget v0, p0, Lcom/honeyspace/core/repository/f;->h:I

    iget-object p0, p0, Lcom/honeyspace/core/repository/f;->e:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Landroid/os/UserHandle;->semGetIdentifier()I

    move-result v1

    invoke-static {v4}, Lcom/honeyspace/core/repository/j;->e(Lcom/honeyspace/core/repository/j;)Lcom/honeyspace/data/db/SpaceListDB;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/data/db/SpaceListDB;->r()Lw8/h0;

    move-result-object v5

    iput-object p1, p0, Lcom/honeyspace/core/repository/f;->e:Ljava/util/LinkedHashMap;

    iput v1, p0, Lcom/honeyspace/core/repository/f;->h:I

    iput v3, p0, Lcom/honeyspace/core/repository/f;->i:I

    invoke-virtual {v5, p0}, Lw8/h0;->q(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_2

    return-object v0

    :cond_2
    move v0, v1

    move-object v7, p1

    move-object p1, p0

    move-object p0, v7

    :goto_0
    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/database/entity/SpaceData;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Lcom/honeyspace/core/repository/j;->d(Lcom/honeyspace/core/repository/j;)Lcom/honeyspace/common/di/HoneySpaceInfo;

    move-result-object v5

    invoke-virtual {v5}, Lcom/honeyspace/common/di/HoneySpaceInfo;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-static {v4}, Lcom/honeyspace/core/repository/j;->a(Lcom/honeyspace/core/repository/j;)Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object v1

    sget-object v3, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-interface {v1, v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getHoneyData(Lcom/honeyspace/sdk/database/field/ItemType;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_4
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v5

    if-ne v5, v0, :cond_4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-static {v3, p0}, Lcom/honeyspace/core/repository/j;->f(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Lcom/honeyspace/sdk/database/entity/SpaceData;->getDbName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lcom/honeyspace/core/repository/j;->c(Lcom/honeyspace/core/repository/j;Ljava/lang/String;)Lcom/honeyspace/data/db/SpaceDB;

    move-result-object v1

    invoke-virtual {v1}, Lcom/honeyspace/data/db/SpaceDB;->s()Lw8/c0;

    move-result-object v3

    sget-object v5, Lcom/honeyspace/sdk/database/field/ItemType;->DEEP_SHORTCUT:Lcom/honeyspace/sdk/database/field/ItemType;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/field/ItemType;->getValue()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Lw8/c0;->a(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/database/entity/ItemData;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getProfileId()I

    move-result v6

    if-ne v6, v0, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_6

    invoke-virtual {v5}, Lcom/honeyspace/sdk/database/entity/ItemData;->getIntent()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_6

    invoke-static {v5, p0}, Lcom/honeyspace/core/repository/j;->f(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_3

    :cond_7
    invoke-virtual {v1}, Lf3/d0;->d()V

    goto/16 :goto_1

    :cond_8
    invoke-static {v4}, Lcom/honeyspace/core/repository/j;->b(Lcom/honeyspace/core/repository/j;)Lcom/honeyspace/sdk/source/ShortcutDataSource;

    move-result-object p1

    invoke-interface {p1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->getPendingShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object p1

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getUserHandle()Landroid/os/UserHandle;

    move-result-object v1

    invoke-static {v1, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-eqz v1, :cond_9

    invoke-static {v1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    goto :goto_4

    :cond_9
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_4
    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "it.id"

    invoke-static {v2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object p1

    const-string v2, "it.`package`"

    invoke-static {p1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v1}, Lnm/m;->E0(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v4}, Lcom/honeyspace/core/repository/j;->b(Lcom/honeyspace/core/repository/j;)Lcom/honeyspace/sdk/source/ShortcutDataSource;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->setPendingShortcutInfo(Landroid/content/pm/ShortcutInfo;)V

    :cond_a
    invoke-static {v4, v0, p0}, Lcom/honeyspace/core/repository/j;->g(Lcom/honeyspace/core/repository/j;ILjava/util/Map;)V

    return-object p0
.end method
