.class public final Lhj/s;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lhj/z;


# direct methods
.method public constructor <init>(Lhj/z;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhj/s;->h:Lhj/z;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lhj/s;

    iget-object p0, p0, Lhj/s;->h:Lhj/z;

    invoke-direct {p1, p0, p2}, Lhj/s;-><init>(Lhj/z;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lhj/s;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhj/s;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhj/s;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lhj/s;->e:I

    const/4 v2, 0x0

    iget-object v3, p0, Lhj/s;->h:Lhj/z;

    const/4 v4, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v4, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v3, Lhj/z;->u:Lhj/m0;

    const/4 v1, 0x0

    if-eqz p1, :cond_5

    const-string v5, "removeDummyItem"

    invoke-static {p1, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v5, p1, Landroidx/recyclerview/widget/w0;->e:Landroidx/recyclerview/widget/g;

    iget-object v5, v5, Landroidx/recyclerview/widget/g;->f:Ljava/util/List;

    const-string v6, "currentList"

    invoke-static {v5, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v5

    sget-object v6, Lof/f1;->B:Lof/f1;

    new-instance v7, Lbf/c;

    const/4 v8, 0x4

    invoke-direct {v7, v8, v6}, Lbf/c;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v7, v2

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v9, v7, 0x1

    if-ltz v7, :cond_2

    check-cast v8, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;

    invoke-virtual {v8, v7}, Lcom/samsung/app/honeyspace/edge/appsedge/common/entity/AppsEdgeItem;->setPosition(I)V

    move v7, v9

    goto :goto_0

    :cond_2
    invoke-static {}, Luh/a;->k0()V

    throw v1

    :cond_3
    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/w0;->b(Ljava/util/List;)V

    iput v4, p0, Lhj/s;->e:I

    const-wide/16 v4, 0x12c

    invoke-static {v4, v5, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v0, :cond_4

    return-object v0

    :cond_4
    :goto_1
    invoke-static {v3, v2}, Lhj/z;->e(Lhj/z;Z)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0

    :cond_5
    const-string p0, "favoriteAdapter"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method
