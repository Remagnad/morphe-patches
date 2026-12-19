.class public final Lmd/r;
.super Lmd/l;
.source "SourceFile"


# instance fields
.field public final k:Lmd/p;

.field public final l:Ljava/util/ArrayList;

.field public m:Z

.field public final n:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lmd/v;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemMaker"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmd/l;-><init>(Landroid/content/Context;Lmd/v;)V

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lmd/r;->l:Ljava/util/ArrayList;

    const-string p2, "SuggestedAppsProvider[PresetItems]"

    iput-object p2, p0, Lmd/r;->n:Ljava/lang/String;

    new-instance p2, Lmd/p;

    new-instance v0, Ln8/b;

    const/4 v1, 0x6

    invoke-direct {v0, v1, p0}, Ln8/b;-><init>(ILjava/lang/Object;)V

    invoke-direct {p2, p1, v0}, Lmd/p;-><init>(Landroid/content/Context;Ln8/b;)V

    iput-object p2, p0, Lmd/r;->k:Lmd/p;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 11

    instance-of v0, p4, Lmd/q;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lmd/q;

    iget v1, v0, Lmd/q;->p:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lmd/q;->p:I

    goto :goto_0

    :cond_0
    new-instance v0, Lmd/q;

    invoke-direct {v0, p0, p4}, Lmd/q;-><init>(Lmd/r;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lmd/q;->n:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lmd/q;->p:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lmd/q;->m:Ljava/util/Set;

    iget-object p1, v0, Lmd/q;->l:Ljava/util/Iterator;

    iget-object p2, v0, Lmd/q;->k:Ljava/util/List;

    iget-object p3, v0, Lmd/q;->j:Ljava/util/Set;

    iget-object v2, v0, Lmd/q;->i:Ljava/util/Set;

    iget-object v5, v0, Lmd/q;->h:Ljava/util/Set;

    iget-object v6, v0, Lmd/q;->e:Lmd/r;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v9, p2

    move-object p2, p0

    move-object p0, v6

    move-object v6, v9

    move-object v10, v0

    move-object v0, p3

    move-object p3, v2

    move-object v2, v1

    move-object v1, v10

    goto/16 :goto_8

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-boolean p4, p0, Lmd/r;->m:Z

    iget-object v2, p0, Lmd/r;->l:Ljava/util/ArrayList;

    if-nez p4, :cond_5

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    iget-object p4, p0, Lmd/r;->k:Lmd/p;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :try_start_0
    const-string v5, "Got exception parsing favorites, "
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    iget-object v6, p4, Lmd/p;->e:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f16000a

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v6
    :try_end_1
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {p4, v6}, Lmd/p;->b(Landroid/content/res/XmlResourceParser;)I
    :try_end_2
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v6, :cond_4

    goto :goto_2

    :catchall_0
    move-exception v5

    goto :goto_3

    :catch_0
    move-exception v7

    goto :goto_1

    :catchall_1
    move-exception v5

    move-object v6, v4

    goto :goto_3

    :catch_1
    move-exception v6

    move-object v7, v6

    move-object v6, v4

    :goto_1
    :try_start_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v6, :cond_4

    :goto_2
    :try_start_4
    invoke-interface {v6}, Landroid/content/res/XmlResourceParser;->close()V

    goto :goto_4

    :goto_3
    if-eqz v6, :cond_3

    invoke-interface {v6}, Landroid/content/res/XmlResourceParser;->close()V

    :cond_3
    throw v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    :catch_2
    move-exception v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "Got exception parsing preset. "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p4, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_4
    :goto_4
    iput-boolean v3, p0, Lmd/r;->m:Z

    :cond_5
    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v2, p0, Lmd/l;->j:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v2

    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {v2, v6}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    move-object v9, p2

    move-object p2, p1

    move-object p1, p4

    move-object p4, p3

    move-object p3, v9

    :cond_7
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ComponentName;

    iget-object v6, p0, Lmd/l;->h:Lmd/v;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v2, :cond_8

    move-object v6, v4

    goto :goto_7

    :cond_8
    new-instance v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {}, Landroid/os/Process;->myUserHandle()Landroid/os/UserHandle;

    move-result-object v7

    const-string v8, "myUserHandle()"

    invoke-static {v7, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v6, v2, v7}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    :goto_7
    if-nez v6, :cond_9

    goto :goto_6

    :cond_9
    invoke-static {v6, p3, p4}, Lmd/l;->c(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/Set;Ljava/util/Set;)Z

    move-result v7

    if-nez v7, :cond_a

    goto :goto_6

    :cond_a
    new-instance v7, Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v7, v8, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v5, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v6

    iput-object p0, v0, Lmd/q;->e:Lmd/r;

    iput-object p2, v0, Lmd/q;->h:Ljava/util/Set;

    iput-object p3, v0, Lmd/q;->i:Ljava/util/Set;

    iput-object p4, v0, Lmd/q;->j:Ljava/util/Set;

    iput-object v5, v0, Lmd/q;->k:Ljava/util/List;

    iput-object p1, v0, Lmd/q;->l:Ljava/util/Iterator;

    iput-object p2, v0, Lmd/q;->m:Ljava/util/Set;

    iput v3, v0, Lmd/q;->p:I

    iget-object v7, p0, Lmd/l;->h:Lmd/v;

    invoke-virtual {v7, v2, v6, v0}, Lmd/v;->b(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_b

    return-object v1

    :cond_b
    move-object v6, v5

    move-object v5, p2

    move-object v9, v0

    move-object v0, p4

    move-object p4, v2

    move-object v2, v1

    move-object v1, v9

    :goto_8
    check-cast p4, Lod/a;

    iget v7, p0, Lmd/l;->i:I

    invoke-static {p2, p4, v7}, Luh/a;->b(Ljava/util/Set;Lod/a;I)V

    move-object p4, v0

    move-object v0, v1

    move-object v1, v2

    move-object p2, v5

    move-object v5, v6

    goto :goto_6

    :cond_c
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmd/r;->n:Ljava/lang/String;

    return-object p0
.end method
