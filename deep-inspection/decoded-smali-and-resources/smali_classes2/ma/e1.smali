.class public final Lma/e1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public final synthetic i:Ljava/util/List;

.field public final synthetic j:Lcom/honeyspace/sdk/database/field/HiddenType;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Lcom/honeyspace/sdk/database/field/HiddenType;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lma/e1;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    iput-object p2, p0, Lma/e1;->i:Ljava/util/List;

    iput-object p3, p0, Lma/e1;->j:Lcom/honeyspace/sdk/database/field/HiddenType;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lma/e1;

    iget-object v0, p0, Lma/e1;->i:Ljava/util/List;

    iget-object v1, p0, Lma/e1;->j:Lcom/honeyspace/sdk/database/field/HiddenType;

    iget-object p0, p0, Lma/e1;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-direct {p1, p0, v0, v1, p2}, Lma/e1;-><init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Ljava/util/List;Lcom/honeyspace/sdk/database/field/HiddenType;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lma/e1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lma/e1;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lma/e1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lma/e1;->e:I

    iget-object v2, p0, Lma/e1;->h:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v3, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v3, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Lma/e1;->i:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "showApps showItems size : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object p1, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->h:Lia/a;

    iget-object v5, p0, Lma/e1;->j:Lcom/honeyspace/sdk/database/field/HiddenType;

    iget-object v6, p0, Lma/e1;->i:Ljava/util/List;

    iput v3, p0, Lma/e1;->e:I

    check-cast p1, Lfa/q;

    iget-object v4, p1, Lfa/q;->o:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    iget v7, p1, Lfa/q;->y:I

    new-instance v8, Lfa/p;

    invoke-direct {v8, p1}, Lfa/p;-><init>(Lfa/q;)V

    new-instance v9, Lfa/c;

    invoke-direct {v9, p1, v3}, Lfa/c;-><init>(Lfa/q;I)V

    move-object v10, p0

    invoke-virtual/range {v4 .. v10}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;->handleUnHidden(Lcom/honeyspace/sdk/database/field/HiddenType;Ljava/util/List;ILum/a;Lum/c;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    goto/16 :goto_5

    :cond_3
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "showApps : "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lha/c;

    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->w:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {v4}, Lcom/honeyspace/sdk/HoneySystemSource;->getPackageSource()Lcom/honeyspace/sdk/source/PackageSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/PackageSource;->getActivityList()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    iget-object v7, v1, Lha/c;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string v8, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    invoke-static {v7, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v7}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v7

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_2

    :cond_6
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_7

    move v1, v3

    goto :goto_3

    :cond_7
    const/4 v1, 0x0

    :goto_3
    if-eqz v1, :cond_4

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_8
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lha/c;

    iget-object v0, p1, Lha/c;->e:Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-static {v0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->X(Lcom/honeyspace/sdk/source/entity/BaseItem;)Z

    move-result v0

    iget-object v1, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->C:Landroidx/databinding/ObservableArrayList;

    if-eqz v0, :cond_9

    iget-boolean v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    if-nez v4, :cond_9

    invoke-virtual {v2, v1, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m(Ljava/util/ArrayList;Lha/e;)V

    goto :goto_4

    :cond_9
    iget-object v4, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->E:Ljava/util/ArrayList;

    if-eqz v0, :cond_a

    invoke-virtual {v2, v4, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m(Ljava/util/ArrayList;Lha/e;)V

    goto :goto_4

    :cond_a
    iget-boolean v0, v2, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->T0:Z

    if-eqz v0, :cond_b

    invoke-virtual {v2, v1, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m(Ljava/util/ArrayList;Lha/e;)V

    goto :goto_4

    :cond_b
    invoke-virtual {v2, v4, p1}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->m(Ljava/util/ArrayList;Lha/e;)V

    goto :goto_4

    :cond_c
    invoke-virtual {v2}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->B()Z

    move-result p0

    if-eqz p0, :cond_d

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->D0(Z)V

    :cond_d
    :goto_5
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
