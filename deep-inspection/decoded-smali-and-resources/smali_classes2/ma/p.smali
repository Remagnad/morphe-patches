.class public final Lma/p;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public h:I

.field public final synthetic i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final synthetic j:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lma/p;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput p2, p0, Lma/p;->j:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lma/p;

    iget-object v0, p0, Lma/p;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget p0, p0, Lma/p;->j:I

    invoke-direct {p1, v0, p0, p2}, Lma/p;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lma/p;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lma/p;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lma/p;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lma/p;->h:I

    iget-object v9, p0, Lma/p;->i:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v10, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v10, :cond_0

    iget-object p0, p0, Lma/p;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_8

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lma/p;->j:I

    invoke-virtual {v9, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D(I)Lha/e;

    move-result-object v1

    if-eqz v1, :cond_12

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l0:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v11, 0x0

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/sdk/source/entity/BaseItem;

    iget-object v6, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->q0:Landroidx/databinding/ObservableArrayList;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lha/e;

    invoke-virtual {v8}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v12

    if-ne v8, v12, :cond_4

    move v8, v10

    goto :goto_1

    :cond_4
    move v8, v11

    :goto_1
    if-eqz v8, :cond_3

    move-object v5, v7

    :cond_5
    check-cast v5, Lha/e;

    if-eqz v5, :cond_2

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_6
    iget-object v3, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v3

    invoke-virtual {v1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v4

    invoke-virtual {v9, v11, v11, v3, v4}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T(IIILcom/honeyspace/sdk/source/entity/BaseItem;)Lha/d;

    move-result-object v12

    iget-boolean v4, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m0:Z

    iget-object v13, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    if-eqz v4, :cond_7

    invoke-static {v2, v13}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v4

    goto :goto_2

    :cond_7
    move-object v4, v13

    :goto_2
    const/4 v6, 0x3

    invoke-static {v9, v4, v11, v5, v6}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->w(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;ZLjava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lha/e;

    invoke-virtual {v7}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    if-ne v7, p1, :cond_9

    move v7, v10

    goto :goto_3

    :cond_9
    move v7, v11

    :goto_3
    if-eqz v7, :cond_8

    goto :goto_4

    :cond_a
    move-object v6, v5

    :goto_4
    check-cast v6, Lha/e;

    if-eqz v6, :cond_b

    invoke-virtual {v6}, Lha/e;->d()I

    move-result p1

    iput p1, v12, Lha/d;->h:I

    invoke-virtual {v6}, Lha/e;->e()I

    move-result p1

    iput p1, v12, Lha/d;->i:I

    :cond_b
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v4, "createFolderByDrop target: "

    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v9, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v9, v12, v1, v2, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->G0(Lha/d;Lha/e;Ljava/util/ArrayList;I)V

    invoke-virtual {v13, v1}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_c
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lha/e;

    invoke-interface {v13}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_d
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lha/e;

    invoke-virtual {v7}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v7

    invoke-interface {v7}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v7

    invoke-virtual {v3}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v8

    invoke-interface {v8}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v8

    if-ne v7, v8, :cond_e

    move v7, v10

    goto :goto_6

    :cond_e
    move v7, v11

    :goto_6
    if-eqz v7, :cond_d

    goto :goto_7

    :cond_f
    move-object v6, v5

    :goto_7
    check-cast v6, Lha/e;

    if-eqz v6, :cond_c

    invoke-virtual {v13, v6}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_10
    invoke-static {v9}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->i(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    invoke-static {v1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-static {p1, v2}, Lnm/m;->P0(Ljava/lang/Iterable;Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v3

    sget-object v4, Lnm/o;->e:Lnm/o;

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x70

    move-object v2, v9

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Ljava/util/List;ZZZI)V

    invoke-virtual {v13, v12}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    iput v11, v12, Lha/d;->h:I

    iput v11, v12, Lha/d;->i:I

    invoke-virtual {v9, v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0(Z)V

    iput-object v9, p0, Lma/p;->e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput v10, p0, Lma/p;->h:I

    iget-object p1, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p1, v12, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_11

    return-object v0

    :cond_11
    move-object p0, v9

    :goto_8
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->S()V

    :cond_12
    iget-object p0, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->s0:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    iget-object p0, v9, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l0:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
