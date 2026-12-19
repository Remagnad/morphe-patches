.class final Lkotlin/coroutines/jvm/internal/RunSuspend;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlin/coroutines/Continuation;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/coroutines/Continuation<",
        "Lmm/n;",
        ">;"
    }
.end annotation


# instance fields
.field private result:Lmm/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lmm/h;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final await()V
    .locals 1

    monitor-enter p0

    :goto_0
    :try_start_0
    iget-object v0, p0, Lkotlin/coroutines/jvm/internal/RunSuspend;->result:Lmm/h;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/Object;->wait()V

    goto :goto_0

    :cond_0
    iget-object v0, v0, Lmm/h;->e:Ljava/lang/Object;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public getContext()Lkotlin/coroutines/CoroutineContext;
    .locals 0

    sget-object p0, Lkotlin/coroutines/EmptyCoroutineContext;->INSTANCE:Lkotlin/coroutines/EmptyCoroutineContext;

    return-object p0
.end method

.method public final getResult-xLWZpok()Lmm/h;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lmm/h;"
        }
    .end annotation

    iget-object p0, p0, Lkotlin/coroutines/jvm/internal/RunSuspend;->result:Lmm/h;

    return-object p0
.end method

.method public resumeWith(Ljava/lang/Object;)V
    .locals 1

    monitor-enter p0

    :try_start_0
    new-instance v0, Lmm/h;

    invoke-direct {v0, p1}, Lmm/h;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lkotlin/coroutines/jvm/internal/RunSuspend;->result:Lmm/h;

    invoke-virtual {p0}, Ljava/lang/Object;->notifyAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final setResult(Lmm/h;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lmm/h;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lkotlin/coroutines/jvm/internal/RunSuspend;->result:Lmm/h;

    return-void
.end method
