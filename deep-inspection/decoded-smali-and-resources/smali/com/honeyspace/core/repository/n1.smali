.class public final Lcom/honeyspace/core/repository/n1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/core/repository/q1;

.field public h:Landroid/os/UserHandle;

.field public i:Ljava/util/List;

.field public j:[Ljava/lang/String;

.field public k:I

.field public l:I

.field public m:I

.field public synthetic n:Ljava/lang/Object;

.field public final synthetic o:Lcom/honeyspace/core/repository/q1;


# direct methods
.method public constructor <init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/core/repository/n1;->o:Lcom/honeyspace/core/repository/q1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lcom/honeyspace/core/repository/n1;

    iget-object p0, p0, Lcom/honeyspace/core/repository/n1;->o:Lcom/honeyspace/core/repository/q1;

    invoke-direct {v0, p0, p2}, Lcom/honeyspace/core/repository/n1;-><init>(Lcom/honeyspace/core/repository/q1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/honeyspace/core/repository/n1;->n:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/core/repository/n1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/core/repository/n1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lcom/honeyspace/core/repository/n1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lcom/honeyspace/core/repository/n1;->m:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    iget-object v5, p0, Lcom/honeyspace/core/repository/n1;->o:Lcom/honeyspace/core/repository/q1;

    if-eqz v1, :cond_3

    if-eq v1, v4, :cond_2

    if-eq v1, v3, :cond_1

    if-ne v1, v2, :cond_0

    iget v1, p0, Lcom/honeyspace/core/repository/n1;->l:I

    iget v3, p0, Lcom/honeyspace/core/repository/n1;->k:I

    iget-object v5, p0, Lcom/honeyspace/core/repository/n1;->j:[Ljava/lang/String;

    iget-object v6, p0, Lcom/honeyspace/core/repository/n1;->i:Ljava/util/List;

    iget-object v7, p0, Lcom/honeyspace/core/repository/n1;->h:Landroid/os/UserHandle;

    iget-object v8, p0, Lcom/honeyspace/core/repository/n1;->e:Lcom/honeyspace/core/repository/q1;

    iget-object v9, p0, Lcom/honeyspace/core/repository/n1;->n:Ljava/lang/Object;

    check-cast v9, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object p1, v8

    goto/16 :goto_5

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_b

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/core/repository/n1;->n:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_3
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lcom/honeyspace/core/repository/n1;->n:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation;

    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    const-string v6, "launcherApps.getActivity\u2026(it.packageName, it.user)"

    if-eqz v1, :cond_5

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;

    iget-object p0, v5, Lcom/honeyspace/core/repository/q1;->p:Landroid/content/pm/LauncherApps;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->setInfoList(Ljava/util/List;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getInfoList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    invoke-static {v5, v0, v1}, Lcom/honeyspace/core/repository/q1;->a(Lcom/honeyspace/core/repository/q1;Landroid/content/pm/LauncherActivityInfo;Landroid/os/UserHandle;)V

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Added;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-virtual {v5, p0, p1}, Lcom/honeyspace/core/repository/q1;->e(Ljava/lang/String;Landroid/os/UserHandle;)V

    goto/16 :goto_b

    :cond_5
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    if-eqz v1, :cond_8

    move-object v1, p1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    iget-object v2, v5, Lcom/honeyspace/core/repository/q1;->p:Landroid/content/pm/LauncherApps;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getUser()Landroid/os/UserHandle;

    move-result-object v7

    invoke-virtual {v2, v3, v7}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->setInfoList(Ljava/util/List;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lcom/honeyspace/core/repository/q1;->b(Lcom/honeyspace/core/repository/q1;Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-static {v5, v2, v3}, Lcom/honeyspace/core/repository/q1;->d(Lcom/honeyspace/core/repository/q1;Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getInfoList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/LauncherActivityInfo;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getUser()Landroid/os/UserHandle;

    move-result-object v6

    invoke-static {v5, v3, v6}, Lcom/honeyspace/core/repository/q1;->a(Lcom/honeyspace/core/repository/q1;Landroid/content/pm/LauncherActivityInfo;Landroid/os/UserHandle;)V

    goto :goto_1

    :cond_6
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getUser()Landroid/os/UserHandle;

    move-result-object v3

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getInfoList()Ljava/util/List;

    move-result-object v1

    iput-object p1, p0, Lcom/honeyspace/core/repository/n1;->n:Ljava/lang/Object;

    iput v4, p0, Lcom/honeyspace/core/repository/n1;->m:I

    iget-object v4, v5, Lcom/honeyspace/core/repository/q1;->i:Lv8/i0;

    invoke-virtual {v4, v2, v3, v1, p0}, Lv8/i0;->C(Ljava/lang/String;Landroid/os/UserHandle;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_7

    return-object v0

    :cond_7
    move-object p0, p1

    :goto_2
    check-cast p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getUser()Landroid/os/UserHandle;

    move-result-object v0

    invoke-virtual {v5, p1, v0}, Lcom/honeyspace/core/repository/q1;->e(Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {p0}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Changed;->getInfoList()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "package changed info list size : "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_b

    :cond_8
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    if-eqz v1, :cond_9

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-static {v5, v1, v2}, Lcom/honeyspace/core/repository/q1;->b(Lcom/honeyspace/core/repository/q1;Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-static {v5, v1, v2}, Lcom/honeyspace/core/repository/q1;->d(Lcom/honeyspace/core/repository/q1;Ljava/lang/String;Landroid/os/UserHandle;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Removed;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    iput v3, p0, Lcom/honeyspace/core/repository/n1;->m:I

    iget-object v2, v5, Lcom/honeyspace/core/repository/q1;->i:Lv8/i0;

    invoke-virtual {v2, v1, p1, p0}, Lv8/i0;->z(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_16

    return-object v0

    :cond_9
    instance-of v1, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    const/4 v3, 0x0

    if-eqz v1, :cond_e

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation;->getUser()Landroid/os/UserHandle;

    move-result-object v1

    if-eqz v1, :cond_16

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move-object v7, p1

    check-cast v7, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->getPackageNames()[Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_d

    array-length v8, v7

    move-object v9, p1

    move-object p1, v5

    move-object v5, v7

    move-object v7, v1

    move v1, v8

    :goto_3
    if-ge v3, v1, :cond_c

    aget-object v8, v5, v3

    iget-object v10, p1, Lcom/honeyspace/core/repository/q1;->p:Landroid/content/pm/LauncherApps;

    invoke-virtual {v10, v8, v7}, Landroid/content/pm/LauncherApps;->getActivityList(Ljava/lang/String;Landroid/os/UserHandle;)Ljava/util/List;

    move-result-object v10

    const-string v11, "launcherApps.getActivityList(packageName, user)"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/LauncherActivityInfo;

    const-string v12, "info"

    invoke-static {v11, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p1, v11, v7}, Lcom/honeyspace/core/repository/q1;->a(Lcom/honeyspace/core/repository/q1;Landroid/content/pm/LauncherActivityInfo;Landroid/os/UserHandle;)V

    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_a
    iput-object v9, p0, Lcom/honeyspace/core/repository/n1;->n:Ljava/lang/Object;

    iput-object p1, p0, Lcom/honeyspace/core/repository/n1;->e:Lcom/honeyspace/core/repository/q1;

    iput-object v7, p0, Lcom/honeyspace/core/repository/n1;->h:Landroid/os/UserHandle;

    iput-object v6, p0, Lcom/honeyspace/core/repository/n1;->i:Ljava/util/List;

    iput-object v5, p0, Lcom/honeyspace/core/repository/n1;->j:[Ljava/lang/String;

    iput v3, p0, Lcom/honeyspace/core/repository/n1;->k:I

    iput v1, p0, Lcom/honeyspace/core/repository/n1;->l:I

    iput v2, p0, Lcom/honeyspace/core/repository/n1;->m:I

    iget-object v10, p1, Lcom/honeyspace/core/repository/q1;->i:Lv8/i0;

    invoke-virtual {v10, v8, v7, p0}, Lv8/i0;->z(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v8

    if-ne v8, v0, :cond_b

    return-object v0

    :cond_b
    :goto_5
    add-int/2addr v3, v4

    goto :goto_3

    :cond_c
    move-object p1, v9

    :cond_d
    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;

    invoke-virtual {p1, v6}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->setInfoList(Ljava/util/List;)V

    goto/16 :goto_b

    :cond_e
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    if-eqz p0, :cond_f

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation;->getUser()Landroid/os/UserHandle;

    move-result-object p0

    if-eqz p0, :cond_16

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->getPackageNames()[Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_16

    array-length v0, p1

    :goto_6
    if-ge v3, v0, :cond_16

    aget-object v1, p1, v3

    invoke-static {v5, v1, p0}, Lcom/honeyspace/core/repository/q1;->b(Lcom/honeyspace/core/repository/q1;Ljava/lang/String;Landroid/os/UserHandle;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_f
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    if-eqz p0, :cond_15

    iget-object p0, v5, Lcom/honeyspace/core/repository/q1;->r:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_10
    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_14

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object v5, p1

    check-cast v5, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->getPackageNames()[Ljava/lang/String;

    move-result-object v6

    array-length v6, v6

    if-nez v6, :cond_11

    move v6, v4

    goto :goto_8

    :cond_11
    move v6, v3

    :goto_8
    if-nez v6, :cond_12

    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->getPackageNames()[Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v6}, Lnm/j;->b1(Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    :cond_12
    invoke-virtual {v5}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->getUser()Landroid/os/UserHandle;

    move-result-object v5

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    invoke-static {v5, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    move v2, v4

    goto :goto_9

    :cond_13
    move v2, v3

    :goto_9
    if-eqz v2, :cond_10

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_14
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-object v1, p1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->isSuspend()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->setSuspended(Z)V

    goto :goto_a

    :cond_15
    instance-of p0, p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;

    if-eqz p0, :cond_16

    iget-object p0, v5, Lcom/honeyspace/core/repository/q1;->j:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    check-cast p1, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/PackageOperation$ShortcutChanged;->getUser()Landroid/os/UserHandle;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Lcom/honeyspace/sdk/source/ShortcutDataSource;->updateShortcutList(Ljava/lang/String;Landroid/os/UserHandle;)V

    :cond_16
    :goto_b
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
