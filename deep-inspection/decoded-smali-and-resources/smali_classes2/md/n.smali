.class public final Lmd/n;
.super Lmd/l;
.source "SourceFile"


# instance fields
.field public final k:Ljava/lang/String;

.field public l:Ljava/util/List;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lmd/v;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "itemMaker"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1, p2}, Lmd/l;-><init>(Landroid/content/Context;Lmd/v;)V

    const-string p1, "SuggestedAppsProvider[LatestItems]"

    iput-object p1, p0, Lmd/n;->k:Ljava/lang/String;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lmd/n;->l:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/Set;Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    instance-of v0, p4, Lmd/m;

    if-eqz v0, :cond_0

    move-object v0, p4

    check-cast v0, Lmd/m;

    iget v1, v0, Lmd/m;->o:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lmd/m;->o:I

    goto :goto_0

    :cond_0
    new-instance v0, Lmd/m;

    invoke-direct {v0, p0, p4}, Lmd/m;-><init>(Lmd/n;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p4, v0, Lmd/m;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lmd/m;->o:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lmd/m;->l:Ljava/util/Set;

    iget-object p1, v0, Lmd/m;->k:Ljava/util/Iterator;

    iget-object p2, v0, Lmd/m;->j:Ljava/util/Set;

    iget-object p3, v0, Lmd/m;->i:Ljava/util/Set;

    iget-object v2, v0, Lmd/m;->h:Ljava/util/Set;

    iget-object v4, v0, Lmd/m;->e:Lmd/n;

    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v6, p2

    move-object p2, p0

    move-object p0, v4

    move-object v4, v1

    move-object v1, v0

    move-object v0, v6

    goto :goto_2

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p4}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p4, Ljava/util/ArrayList;

    iget-object v2, p0, Lmd/n;->l:Ljava/util/List;

    invoke-direct {p4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    move-object v6, p2

    move-object p2, p1

    move-object p1, p4

    move-object p4, p3

    move-object p3, v6

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lod/a;

    const-string v4, "info"

    invoke-static {v2, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v4, p0, Lmd/l;->h:Lmd/v;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v2, Lod/a;->a:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v2

    invoke-static {v2, p3, p4}, Lmd/l;->c(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/Set;Ljava/util/Set;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getUser()Landroid/os/UserHandle;

    move-result-object v2

    iput-object p0, v0, Lmd/m;->e:Lmd/n;

    iput-object p2, v0, Lmd/m;->h:Ljava/util/Set;

    iput-object p3, v0, Lmd/m;->i:Ljava/util/Set;

    iput-object p4, v0, Lmd/m;->j:Ljava/util/Set;

    iput-object p1, v0, Lmd/m;->k:Ljava/util/Iterator;

    iput-object p2, v0, Lmd/m;->l:Ljava/util/Set;

    iput v3, v0, Lmd/m;->o:I

    iget-object v5, p0, Lmd/l;->h:Lmd/v;

    invoke-virtual {v5, v4, v2, v0}, Lmd/v;->b(Ljava/lang/String;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    return-object v1

    :cond_4
    move-object v4, v1

    move-object v1, v0

    move-object v0, p4

    move-object p4, v2

    move-object v2, p2

    :goto_2
    check-cast p4, Lod/a;

    iget v5, p0, Lmd/l;->i:I

    invoke-static {p2, p4, v5}, Luh/a;->b(Ljava/util/Set;Lod/a;I)V

    move-object p4, v0

    move-object v0, v1

    move-object p2, v2

    move-object v1, v4

    goto :goto_1

    :cond_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lmd/n;->k:Ljava/lang/String;

    return-object p0
.end method
