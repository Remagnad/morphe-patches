.class public final Lcom/honeyspace/common/di/HoneySpaceCoroutineModule;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/Module;
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final provideDBDispatcher()Lkotlinx/coroutines/ExecutorCoroutineDispatcher;
    .locals 0
    .annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
    .end annotation

    .annotation runtime Ldagger/Provides;
    .end annotation

    const-string p0, "DBDispatcher"

    invoke-static {p0}, Lkotlinx/coroutines/ThreadPoolDispatcherKt;->newSingleThreadContext(Ljava/lang/String;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p0

    return-object p0
.end method

.method public final provideHoneySpaceScope(Lkotlinx/coroutines/CoroutineDispatcher;)Lkotlinx/coroutines/CoroutineScope;
    .locals 1
    .annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
    .end annotation

    .annotation runtime Ldagger/Provides;
    .end annotation

    const-string p0, "dispatcher"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x0

    const/4 v0, 0x1

    invoke-static {p0, v0, p0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object p0

    invoke-interface {p0, p1}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    return-object p0
.end method

.method public final provideHoneySpaceSingleDispatcher()Lkotlinx/coroutines/ExecutorCoroutineDispatcher;
    .locals 0
    .annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
    .end annotation

    .annotation runtime Ldagger/Provides;
    .end annotation

    const-string p0, "HoneySpaceSingleDispatcher"

    invoke-static {p0}, Lkotlinx/coroutines/ThreadPoolDispatcherKt;->newSingleThreadContext(Ljava/lang/String;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p0

    return-object p0
.end method

.method public final provideInflateDispatcher()Lkotlinx/coroutines/ExecutorCoroutineDispatcher;
    .locals 0
    .annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
    .end annotation

    .annotation runtime Ldagger/Provides;
    .end annotation

    const-string p0, "InflateDispatcher"

    invoke-static {p0}, Lkotlinx/coroutines/ThreadPoolDispatcherKt;->newSingleThreadContext(Ljava/lang/String;)Lkotlinx/coroutines/ExecutorCoroutineDispatcher;

    move-result-object p0

    return-object p0
.end method
