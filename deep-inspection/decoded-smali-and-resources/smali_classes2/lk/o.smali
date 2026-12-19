.class public final Llk/o;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Ljava/util/concurrent/CopyOnWriteArrayList;

.field public h:Llk/t;

.field public i:Ljava/util/Iterator;

.field public j:Ljava/util/Iterator;

.field public k:I

.field public final synthetic l:Ljava/util/List;

.field public final synthetic m:Llk/t;


# direct methods
.method public constructor <init>(Llk/t;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p2, p0, Llk/o;->l:Ljava/util/List;

    iput-object p1, p0, Llk/o;->m:Llk/t;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Llk/o;

    iget-object v0, p0, Llk/o;->l:Ljava/util/List;

    iget-object p0, p0, Llk/o;->m:Llk/t;

    invoke-direct {p1, p0, v0, p2}, Llk/o;-><init>(Llk/t;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Llk/o;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Llk/o;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Llk/o;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Llk/o;->k:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Llk/o;->j:Ljava/util/Iterator;

    iget-object v3, p0, Llk/o;->i:Ljava/util/Iterator;

    iget-object v4, p0, Llk/o;->h:Llk/t;

    iget-object v5, p0, Llk/o;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_2

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iget-object v1, p0, Llk/o;->l:Ljava/util/List;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    iget-object v3, p0, Llk/o;->m:Llk/t;

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/honeyspace/ui/common/util/GroupTask;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/util/GroupTask;->getTasks()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v7, v3

    move-object v3, v1

    move-object v1, v4

    move-object v4, v7

    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v6, v5, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget-boolean v6, v6, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->originallySupportedSplitScreen:Z

    if-eqz v6, :cond_2

    iput-object p1, p0, Llk/o;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    iput-object v4, p0, Llk/o;->h:Llk/t;

    iput-object v3, p0, Llk/o;->i:Ljava/util/Iterator;

    iput-object v1, p0, Llk/o;->j:Ljava/util/Iterator;

    iput v2, p0, Llk/o;->k:I

    invoke-static {v4, v5, p0}, Llk/t;->e(Llk/t;Lcom/android/systemui/shared/recents/model/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v5

    if-ne v5, v0, :cond_3

    return-object v0

    :cond_3
    move-object v7, v5

    move-object v5, p1

    move-object p1, v7

    :goto_2
    check-cast p1, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;

    if-eqz p1, :cond_4

    invoke-virtual {p1}, Lcom/samsung/app/honeyspace/edge/fromrecent/entity/FromRecentItem;->isValid()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v5, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    move-object p1, v5

    goto :goto_1

    :cond_5
    move-object v1, v3

    move-object v3, v4

    goto :goto_0

    :cond_6
    return-object p1
.end method
