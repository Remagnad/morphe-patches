.class public final Lue/l;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lue/o;

.field public final synthetic i:Lcom/android/systemui/shared/recents/model/Task;


# direct methods
.method public constructor <init>(Lue/o;Lcom/android/systemui/shared/recents/model/Task;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lue/l;->h:Lue/o;

    iput-object p2, p0, Lue/l;->i:Lcom/android/systemui/shared/recents/model/Task;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance p1, Lue/l;

    iget-object v0, p0, Lue/l;->h:Lue/o;

    iget-object p0, p0, Lue/l;->i:Lcom/android/systemui/shared/recents/model/Task;

    invoke-direct {p1, v0, p0, p2}, Lue/l;-><init>(Lue/o;Lcom/android/systemui/shared/recents/model/Task;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lue/l;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lue/l;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lue/l;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lue/l;->e:I

    sget-object v2, Lmm/n;->a:Lmm/n;

    const/4 v3, 0x0

    iget-object v4, p0, Lue/l;->i:Lcom/android/systemui/shared/recents/model/Task;

    iget-object v5, p0, Lue/l;->h:Lue/o;

    const/4 v6, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v6, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v5, Lue/o;->i:Lfe/b;

    new-instance v1, Lee/c;

    invoke-static {v4}, Lue/o;->j(Lcom/android/systemui/shared/recents/model/Task;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7}, Lee/c;-><init>(Ljava/lang/String;)V

    iput v6, p0, Lue/l;->e:I

    check-cast p1, Lce/b;

    iget-object p1, p1, Lce/b;->a:Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;

    invoke-virtual {p1}, Lcom/honeyspace/ui/honeypots/tasklist/data/db/TaskLockDB;->r()Lfe/g;

    move-result-object p1

    iget-object v7, p1, Lfe/g;->h:Ljava/lang/Object;

    check-cast v7, Lf3/d0;

    new-instance v8, Lfe/f;

    invoke-direct {v8, p1, v1, v3}, Lfe/f;-><init>(Lfe/g;Lee/c;I)V

    invoke-static {v7, v8, p0}, Lgi/k;->w(Lf3/d0;Ljava/util/concurrent/Callable;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p1

    if-ne p0, p1, :cond_2

    goto :goto_0

    :cond_2
    move-object p0, v2

    :goto_0
    if-ne p0, v0, :cond_3

    return-object v0

    :cond_3
    :goto_1
    iget-object p0, v5, Lue/o;->j:Landroid/content/Context;

    const/4 p1, 0x2

    new-array v0, p1, [Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v0, v3

    iget-object p1, v4, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {p1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "it.key.packageName"

    invoke-static {p1, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    aput-object p1, v0, v6

    const-string p1, "context"

    invoke-static {p0, p1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p1, Ltf/d;

    invoke-direct {p1, p0}, Ltf/d;-><init>(Landroid/content/Context;)V

    new-instance p0, Ltf/a;

    invoke-direct {p0}, Ltf/a;-><init>()V

    const-string v1, "Options Lock app"

    iput-object v1, p0, Ltf/a;->a:Ljava/lang/String;

    iput-object v0, p0, Ltf/a;->b:[Ljava/lang/Object;

    invoke-static {p1, p0}, Ltf/d;->a(Ltf/d;Ltf/a;)V

    return-object v2
.end method
