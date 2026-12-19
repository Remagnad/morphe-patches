.class public final Lma/r0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final synthetic i:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lma/r0;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object p2, p0, Lma/r0;->i:Ljava/lang/String;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance v0, Lma/r0;

    iget-object v1, p0, Lma/r0;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iget-object p0, p0, Lma/r0;->i:Ljava/lang/String;

    invoke-direct {v0, v1, p0, p2}, Lma/r0;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lma/r0;->e:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lcom/honeyspace/ui/common/Outcome;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lma/r0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lma/r0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lma/r0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lma/r0;->e:Ljava/lang/Object;

    check-cast p1, Lcom/honeyspace/ui/common/Outcome;

    instance-of v0, p1, Lcom/honeyspace/ui/common/Outcome$Start;

    sget-object v1, Lmm/n;->a:Lmm/n;

    const/4 v2, 0x0

    iget-object v3, p0, Lma/r0;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    if-eqz v0, :cond_0

    iput v2, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L:I

    iput v2, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->M:I

    iget-object p0, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-virtual {p0}, Landroidx/databinding/ObservableArrayList;->clear()V

    const-string p0, "loadSearchResultItems, clear items"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_0
    instance-of v0, p1, Lcom/honeyspace/ui/common/Outcome$Success;

    if-eqz v0, :cond_9

    check-cast p1, Lcom/honeyspace/ui/common/Outcome$Success;

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/Outcome$Success;->getData()Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.applist.domain.model.OverlayAppsSearchResult"

    invoke-static {p1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lha/x;

    iget-object v0, p1, Lha/x;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const-string v5, "loadSearchResultItems complete "

    const-string v6, " "

    invoke-static {v5, v4, v6}, Landroidx/appcompat/widget/b3;->f(Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-boolean p1, p1, Lha/x;->b:Z

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_1

    iget-boolean v6, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r1:Z

    if-nez v6, :cond_1

    invoke-virtual {v3, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A0(Z)V

    move v4, v5

    goto :goto_1

    :cond_1
    if-lez v4, :cond_2

    iget-boolean v4, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->r1:Z

    if-eqz v4, :cond_3

    invoke-virtual {v3, v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->A0(Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_3
    :goto_0
    move v4, v2

    :goto_1
    if-eqz v4, :cond_4

    return-object v1

    :cond_4
    iget-object v4, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    iget-object p0, p0, Lma/r0;->i:Ljava/lang/String;

    if-eqz p1, :cond_5

    invoke-static {v3, v0, v2, p0, v5}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->w(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;ZLjava/lang/String;I)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_3

    :cond_5
    iget p1, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->j0:I

    iget v5, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->k0:I

    mul-int/2addr p1, v5

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v6, v2

    move v7, v6

    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v9, v6, 0x1

    if-ltz v6, :cond_7

    check-cast v8, Lha/e;

    invoke-virtual {v8}, Lha/e;->c()Lcom/honeyspace/sdk/source/entity/IconItem;

    move-result-object v10

    invoke-interface {v10}, Lcom/honeyspace/sdk/source/entity/IconItem;->getContrastWord()Landroidx/lifecycle/MutableLiveData;

    move-result-object v10

    invoke-virtual {v10, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    div-int v10, v6, p1

    invoke-virtual {v8, v10}, Lha/e;->g(I)V

    rem-int/2addr v6, p1

    invoke-virtual {v8, v6}, Lha/e;->h(I)V

    invoke-virtual {v8}, Lha/e;->d()I

    move-result v6

    if-eq v6, v7, :cond_6

    add-int/lit8 v7, v7, 0x1

    :cond_6
    move v6, v9

    goto :goto_2

    :cond_7
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_8
    :goto_3
    invoke-virtual {v4, v0}, Landroidx/databinding/ObservableArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object p0, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    iget-object p1, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->L(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p0, p1}, Lma/c;->m(Ljava/util/List;)V

    iget-object p0, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h0:Lma/c;

    invoke-interface {p0}, Lma/c;->e()V

    iget-object p0, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    goto :goto_4

    :cond_9
    instance-of p0, p1, Lcom/honeyspace/ui/common/Outcome$Failure;

    if-eqz p0, :cond_a

    iget-object p0, v3, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->F:Lkotlinx/coroutines/flow/MutableStateFlow;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {p0, p1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    const-string p0, "load search items failed"

    invoke-static {v3, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_a
    :goto_4
    return-object v1
.end method
