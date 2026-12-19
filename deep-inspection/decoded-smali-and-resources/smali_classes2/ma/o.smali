.class public final Lma/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final synthetic i:Ljava/util/List;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lma/o;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object p2, p0, Lma/o;->i:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lma/o;

    iget-object v0, p0, Lma/o;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object p0, p0, Lma/o;->i:Ljava/util/List;

    invoke-direct {p1, v0, p0, p2}, Lma/o;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lma/o;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lma/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lma/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lma/o;->e:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_4

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lma/o;->i:Ljava/util/List;

    invoke-static {p1}, Lnm/m;->N0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v1}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v1

    iget-object v10, p0, Lma/o;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-virtual {v10, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D(I)Lha/e;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-object v3, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-interface {v3}, Lcom/honeyspace/sdk/database/HoneyDataSource;->getNewHoneyId()I

    move-result v3

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result v4

    const/4 v11, 0x0

    if-eqz v4, :cond_2

    invoke-virtual {v1}, Lha/e;->d()I

    move-result v4

    goto :goto_0

    :cond_2
    move v4, v11

    :goto_0
    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v1}, Lha/e;->e()I

    move-result v5

    goto :goto_1

    :cond_3
    move v5, v11

    :goto_1
    invoke-virtual {v1}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v1

    invoke-virtual {v10, v4, v5, v3, v1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T(IIILcom/honeyspace/sdk/source/entity/BaseItem;)Lha/d;

    move-result-object v1

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    iget-object v12, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    if-eqz v5, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/honeyspace/sdk/source/entity/BaseItem;

    invoke-interface {v5}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result v5

    invoke-virtual {v10, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D(I)Lha/e;

    move-result-object v5

    if-eqz v5, :cond_4

    sget-object v6, Lcom/honeyspace/sdk/database/field/ContainerType;->FOLDER:Lcom/honeyspace/sdk/database/field/ContainerType;

    iget-object v7, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    check-cast v7, Lfa/q;

    invoke-virtual {v7, v5, v3, v6}, Lfa/q;->u(Lha/e;ILcom/honeyspace/sdk/database/field/ContainerType;)V

    invoke-virtual {v12, v5}, Landroidx/databinding/ObservableArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_5
    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B()Z

    move-result p1

    sget-object v13, Lnm/o;->e:Lnm/o;

    if-eqz p1, :cond_6

    invoke-static {v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->i(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;)V

    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x70

    move-object v3, v10

    move-object v5, v13

    invoke-static/range {v3 .. v9}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Ljava/util/List;ZZZI)V

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n0()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1, v12}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v3, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    const/4 v4, 0x0

    const/4 v5, 0x3

    invoke-static {v10, p1, v11, v4, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->w(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;ZLjava/lang/String;I)Ljava/util/ArrayList;

    move-result-object p1

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    invoke-interface {v3, p1}, Lma/c;->m(Ljava/util/List;)V

    iget-object p1, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    invoke-interface {p1}, Lma/c;->e()V

    invoke-virtual {v12, v1}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v9, 0x70

    move-object v3, v10

    move-object v5, v13

    invoke-static/range {v3 .. v9}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Ljava/util/List;ZZZI)V

    invoke-virtual {v12, v1}, Landroidx/databinding/ObservableArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v10}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->n0()V

    iget-object v5, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    const/4 v6, 0x0

    move-object v4, v13

    invoke-static/range {v3 .. v9}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->d0(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Ljava/util/List;ZZZI)V

    :goto_3
    iput v2, p0, Lma/o;->e:I

    iget-object p1, v10, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E0:Lkotlinx/coroutines/flow/MutableSharedFlow;

    invoke-interface {p1, v1, p0}, Lkotlinx/coroutines/flow/MutableSharedFlow;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_7

    return-object v0

    :cond_7
    :goto_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
