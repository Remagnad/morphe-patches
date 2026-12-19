.class public final Lue/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Ljava/util/List;

.field public final synthetic h:Lue/i;

.field public final synthetic i:Z


# direct methods
.method public constructor <init>(Ljava/util/List;Lue/i;ZLkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/e;->e:Ljava/util/List;

    iput-object p2, p0, Lue/e;->h:Lue/i;

    iput-boolean p3, p0, Lue/e;->i:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    new-instance p1, Lue/e;

    iget-object v0, p0, Lue/e;->h:Lue/i;

    iget-boolean v1, p0, Lue/e;->i:Z

    iget-object p0, p0, Lue/e;->e:Ljava/util/List;

    invoke-direct {p1, p0, v0, v1, p2}, Lue/e;-><init>(Ljava/util/List;Lue/i;ZLkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Lue/e;->e:Ljava/util/List;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    iget-object v2, p0, Lue/e;->h:Lue/i;

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/android/systemui/shared/recents/model/Task;

    invoke-virtual {v2, v3}, Lue/i;->l(Lcom/android/systemui/shared/recents/model/Task;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p1, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const-string v1, "context"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/systemui/shared/recents/model/Task;

    iget-object v5, v0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v5, v5, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "deleteLockTask, id = "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v5, v2, Lue/i;->l:Lcom/android/systemui/shared/system/ActivityManagerWrapper;

    iget-object v6, v0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    iget v6, v6, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->id:I

    invoke-virtual {v5, v6}, Lcom/android/systemui/shared/system/ActivityManagerWrapper;->clearLongLiveTask(I)Z

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    iget-object v0, v0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {v0}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const-string v6, "it.key.packageName"

    invoke-static {v0, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object v0, v5, v3

    iget-boolean v0, p0, Lue/e;->i:Z

    if-eqz v0, :cond_2

    const-string v0, "Icon"

    goto :goto_2

    :cond_2
    const-string v0, "Options"

    :goto_2
    aput-object v0, v5, v4

    iget-object v0, v2, Lue/i;->j:Landroid/content/Context;

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "Stop keeping open"

    new-instance v3, Ltf/d;

    invoke-direct {v3, v0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance v0, Ltf/a;

    invoke-direct {v0}, Ltf/a;-><init>()V

    iput-object v1, v0, Ltf/a;->a:Ljava/lang/String;

    iput-object v5, v0, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v3, v0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    goto :goto_1

    :cond_3
    iget-object p0, v2, Lue/i;->j:Landroid/content/Context;

    new-array p1, v4, [Ljava/lang/Object;

    invoke-virtual {v2}, Lue/i;->k()I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, p1, v3

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ltf/d;

    invoke-direct {v0, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v1, "# Keep opened"

    iput-object v1, p0, Ltf/a;->a:Ljava/lang/String;

    iput-object p1, p0, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {v0, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
