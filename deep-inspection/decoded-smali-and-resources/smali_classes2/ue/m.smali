.class public final Lue/m;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lue/o;

.field public final synthetic i:Ljava/lang/String;

.field public final synthetic j:Z

.field public final synthetic k:Lcom/android/systemui/shared/recents/model/Task;


# direct methods
.method public constructor <init>(Lue/o;Ljava/lang/String;ZLcom/android/systemui/shared/recents/model/Task;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/m;->h:Lue/o;

    iput-object p2, p0, Lue/m;->i:Ljava/lang/String;

    iput-boolean p3, p0, Lue/m;->j:Z

    iput-object p4, p0, Lue/m;->k:Lcom/android/systemui/shared/recents/model/Task;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lue/m;

    iget-object v1, p0, Lue/m;->h:Lue/o;

    iget-object v2, p0, Lue/m;->i:Ljava/lang/String;

    iget-boolean v3, p0, Lue/m;->j:Z

    iget-object v4, p0, Lue/m;->k:Lcom/android/systemui/shared/recents/model/Task;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lue/m;-><init>(Lue/o;Ljava/lang/String;ZLcom/android/systemui/shared/recents/model/Task;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/m;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/m;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/m;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lue/m;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    iget-object v3, p0, Lue/m;->h:Lue/o;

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

    iget-object p1, v3, Lue/o;->i:Lfe/b;

    new-instance v1, Lee/c;

    iget-object v5, p0, Lue/m;->i:Ljava/lang/String;

    invoke-direct {v1, v5}, Lee/c;-><init>(Ljava/lang/String;)V

    iput v4, p0, Lue/m;->e:I

    check-cast p1, Lce/b;

    iget-object p1, p1, Lce/b;->a:Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;->r()Lfe/g;

    move-result-object p1

    iget-object v5, p1, Lfe/g;->h:Ljava/lang/Object;

    check-cast v5, Lf3/d0;

    new-instance v6, Lfe/f;

    invoke-direct {v6, p1, v1, v4}, Lfe/f;-><init>(Lfe/g;Lee/c;I)V

    invoke-static {v5, v6, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    if-ne p1, v1, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, v2

    :goto_0
    if-ne p1, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    iget-object p1, v3, Lue/o;->j:Landroid/content/Context;

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v5, p0, Lue/m;->j:Z

    invoke-static {v5, v3, v0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->getFirst(ZLjava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x0

    aput-object v0, v1, v3

    iget-object p0, p0, Lue/m;->k:Lcom/android/systemui/shared/recents/model/Task;

    iget-object p0, p0, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {p0}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "task.key.packageName"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object p0, v1, v4

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Ltf/d;

    invoke-direct {p0, p1}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p1, Ltf/a;

    invoke-direct {p1}, Ltf/a;-><init>()V

    const-string v0, "Unlock app"

    iput-object v0, p1, Ltf/a;->a:Ljava/lang/String;

    iput-object v1, p1, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {p0, p1}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    return-object v2
.end method
