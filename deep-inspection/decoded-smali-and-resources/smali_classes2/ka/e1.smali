.class public final Lka/e1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lka/y1;


# direct methods
.method public constructor <init>(Lka/y1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lka/e1;->h:Lka/y1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lka/e1;

    iget-object p0, p0, Lka/e1;->h:Lka/y1;

    invoke-direct {v0, p0, p2}, Lka/e1;-><init>(Lka/y1;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lka/e1;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lka/e1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lka/e1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lka/e1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v1, v0, Lka/e1;->e:Ljava/lang/Object;

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    instance-of v2, v1, Lcom/honeyspace/sdk/source/entity/FolderItem;

    sget-object v3, Lmm/n;->a:Lmm/n;

    if-nez v2, :cond_0

    return-object v3

    :cond_0
    iget-object v0, v0, Lka/e1;->h:Lka/y1;

    invoke-virtual {v0}, Lka/y1;->h()Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    move-result-object v2

    move-object v6, v1

    check-cast v6, Lcom/honeyspace/sdk/source/entity/FolderItem;

    new-instance v8, Lka/d1;

    const/4 v1, 0x0

    invoke-direct {v8, v0, v1}, Lka/d1;-><init>(Lka/y1;I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "folderItem"

    invoke-static {v6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B()Z

    move-result v0

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v7, 0x1

    iget-object v9, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    if-eqz v0, :cond_7

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lha/e;

    invoke-virtual {v11}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v12

    if-ne v11, v12, :cond_2

    move v11, v7

    goto :goto_0

    :cond_2
    move v11, v1

    :goto_0
    if-eqz v11, :cond_1

    move-object v5, v10

    :cond_3
    check-cast v5, Lha/e;

    if-eqz v5, :cond_4

    invoke-static {v5}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    new-instance v1, La2/c;

    const/16 v5, 0x11

    invoke-direct {v1, v5, v2, v6}, La2/c;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const/4 v5, 0x2

    invoke-static {v2, v0, v1, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->s0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Lum/c;I)V

    :cond_4
    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getChildren()Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v5

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    new-instance v6, Lha/c;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    const-string v10, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v5, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-direct {v6, v5, v4, v4}, Lha/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;II)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lha/c;

    invoke-virtual {v2, v9, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m(Ljava/util/ArrayList;Lha/e;)V

    goto :goto_2

    :cond_6
    invoke-virtual {v2, v7}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0(Z)V

    invoke-virtual {v8}, Lka/d1;->invoke()Ljava/lang/Object;

    goto/16 :goto_b

    :cond_7
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    move-object v11, v10

    check-cast v11, Lha/e;

    invoke-virtual {v11}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v11

    invoke-interface {v11}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v11

    invoke-virtual {v6}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getId()I

    move-result v12

    if-ne v11, v12, :cond_9

    move v11, v7

    goto :goto_3

    :cond_9
    move v11, v1

    :goto_3
    if-eqz v11, :cond_8

    move-object v5, v10

    :cond_a
    move-object v0, v5

    check-cast v0, Lha/e;

    if-nez v0, :cond_b

    goto/16 :goto_b

    :cond_b
    invoke-virtual {v9, v0}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v5, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    check-cast v5, Lfa/q;

    const-string v10, "removed from quick option"

    invoke-virtual {v5, v0, v10}, Lfa/q;->e(Lha/e;Ljava/lang/String;)V

    iget-object v10, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->o:Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;

    invoke-virtual {v10, v6}, Lcom/honeyspace/common/postposition/ApplistPostPositionOperator;->writeRemoveFolderIdToPostPositionPref(Lcom/honeyspace/sdk/source/entity/FolderItem;)V

    invoke-virtual {v0}, Lha/e;->d()I

    move-result v10

    invoke-virtual {v0}, Lha/e;->e()I

    move-result v11

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_c
    :goto_4
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_e

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    move-object v15, v14

    check-cast v15, Lha/e;

    invoke-virtual {v15}, Lha/e;->d()I

    move-result v15

    if-ne v15, v10, :cond_d

    move v15, v7

    goto :goto_5

    :cond_d
    move v15, v1

    :goto_5
    if-eqz v15, :cond_c

    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_e
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v12}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_f
    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_11

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    move-object v14, v13

    check-cast v14, Lha/e;

    invoke-virtual {v14}, Lha/e;->e()I

    move-result v14

    if-le v14, v11, :cond_10

    move v14, v7

    goto :goto_7

    :cond_10
    move v14, v1

    :goto_7
    if-eqz v14, :cond_f

    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_11
    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_8
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_12

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lha/e;

    invoke-virtual {v11}, Lha/e;->e()I

    move-result v12

    add-int/2addr v12, v4

    invoke-virtual {v11, v12}, Lha/e;->h(I)V

    invoke-virtual {v5, v11}, Lfa/q;->t(Lha/e;)V

    goto :goto_8

    :cond_12
    invoke-static {v0}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_13
    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_15

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v9, v5

    check-cast v9, Lha/e;

    invoke-virtual {v9}, Lha/e;->d()I

    move-result v9

    invoke-virtual {v0}, Lha/e;->d()I

    move-result v10

    if-ne v9, v10, :cond_14

    move v9, v7

    goto :goto_a

    :cond_14
    move v9, v1

    :goto_a
    if-eqz v9, :cond_13

    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_15
    const/16 v16, 0x1

    const/16 v17, 0x1

    const/16 v19, 0x0

    const/16 v18, 0x1

    new-instance v20, Lr9/p;

    const/4 v9, 0x5

    move-object/from16 v4, v20

    move-object v5, v2

    move-object v7, v0

    invoke-direct/range {v4 .. v9}, Lr9/p;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-object v13, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    sget-object v21, Lg1/r;->j:Lg1/r;

    invoke-interface/range {v13 .. v21}, Lma/c;->j(Ljava/util/List;Ljava/util/List;ZZZZLum/a;Lg1/r;)V

    :goto_b
    return-object v3
.end method
